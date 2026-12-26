"""A two-file transport for an already verified, indexed artifact directory.

The unchanged index is the semantic manifest. The independent ZIP pin fixes a
canonical representation, including the duplicate index, and all original bytes.
Unpacking never imports code, deserializes a model or runs a member.
"""

import argparse
import gzip
import hashlib
import io
import json
import os
import re
import stat
import zipfile
from pathlib import Path

MIB = 1 << 20
MAX_INDEX = 2 * MIB
MAX_MEMBER = 64 * MIB
MAX_TOTAL = 128 * MIB
MAX_PAYLOAD = 132 * MIB
MAX_FILES = 4096
INDEX = "index.json"
BODY = "payload.zip"
GUIDE = "USAGE.md"
VERIFY = "verify.py.txt"
FIELDS = {"path", "bytes", "sha256", "stored_bytes", "stored_sha256"}


def check(condition, reason):
    if not condition:
        raise ValueError(reason)


def sha(payload):
    return hashlib.sha256(payload).hexdigest()


def _fields(entries):
    obj = dict(entries)
    check(len(entries) == len(obj), "duplicate key")
    return obj


def _finite(text):
    raise ValueError("invalid JSON number")


def _name(k):
    check(
        type(k) is str
        and 1 <= len(k) <= 255
        and ".." not in k
        and all(re.fullmatch("[A-Za-z0-9][A-Za-z0-9._-]*", x) for x in k.split("/")),
        "member path",
    )


def _layout(index):
    check(type(index) is bytes and 1 <= len(index) <= MAX_INDEX, "index size")
    try:
        doc = json.loads(index.decode("utf-8"), object_pairs_hook=_fields, parse_constant=_finite)
        json.dumps(doc, allow_nan=False, ensure_ascii=False).encode("utf-8")
    except (RecursionError, ValueError, UnicodeError, OverflowError) as ex:
        raise ValueError("invalid index") from ex
    check(
        type(doc) is dict
        and type(doc.get("files")) is dict
        and GUIDE not in doc["files"]
        and INDEX not in doc["files"]
        and VERIFY in doc["files"]
        and "documentation" in doc,
        "index role",
    )
    records = doc["files"] | {GUIDE: doc["documentation"]}
    check(len(records) + 1 <= MAX_FILES, "file count")
    stored = plain = len(index)
    for k, r in records.items():
        _name(k)
        check(type(r) is dict and set(r) == FIELDS and r["path"] == k, "descriptor")
        for fld in ("bytes", "stored_bytes"):
            check(type(r[fld]) is int and 0 <= r[fld] <= MAX_MEMBER, "member size")
        for fld in ("sha256", "stored_sha256"):
            check(type(r[fld]) is str and re.fullmatch("[a-f0-9]{64}", r[fld]), "member digest")
        stored += r["stored_bytes"]
        plain += r["bytes"]
    check(stored <= MAX_TOTAL and plain <= MAX_TOTAL, "total size")
    seen = set()
    for k in sorted((*records, INDEX), key=str.casefold):
        name = k.casefold()
        check(name not in seen, "conflicting name")
        seen.add(name)
        check(not any(name[:i] in seen for i, x in enumerate(name) if x == "/"), "prefix collision")
    return records


def _content(index, files):
    records = _layout(index)
    check(
        type(files) is dict and set(files) == set(records) | {INDEX} and files[INDEX] == index,
        "inventory",
    )
    for key, r in records.items():
        b = files[key]
        check(
            type(b) is bytes and len(b) == r["stored_bytes"] and sha(b) == r["stored_sha256"],
            "stored bytes " + key,
        )
        if key.endswith(".gz"):
            import zlib

            try:
                with gzip.GzipFile(fileobj=io.BytesIO(b)) as src:
                    b = src.read(r["bytes"] + 1)
            except (OSError, EOFError, zlib.error) as ex:
                raise ValueError("compressed member " + key) from ex
        check(len(b) == r["bytes"] and sha(b) == r["sha256"], "member content " + key)


def pack(files):
    """Return a deterministic, non-recursively compressed, ordinary ZIP."""
    check(type(files) is dict and INDEX in files, "input members")
    _content(files[INDEX], files)
    buffer = io.BytesIO()
    with zipfile.ZipFile(buffer, "w", compression=zipfile.ZIP_STORED, allowZip64=False) as z:
        for name in sorted(files):
            info = zipfile.ZipInfo(name, (1980, 1, 1, 0, 0, 0))
            info.create_system = 3
            info.external_attr = (stat.S_IFREG | 0o600) << 16
            z.writestr(info, files[name])
    data = buffer.getvalue()
    check(len(data) <= MAX_PAYLOAD, "ZIP size")
    return data


def unpack(index_bytes, zip_bytes, *, index_sha256, payload_sha256):
    """Return all original stored files after independent physical and logical checks."""
    check(
        type(index_bytes) is bytes
        and len(index_bytes) <= MAX_INDEX
        and type(index_sha256) is str
        and sha(index_bytes) == index_sha256,
        "index identity",
    )
    check(
        type(zip_bytes) is bytes
        and len(zip_bytes) <= MAX_PAYLOAD
        and type(payload_sha256) is str
        and sha(zip_bytes) == payload_sha256,
        "archive identity",
    )
    records = _layout(index_bytes)
    sizes = {k: r["stored_bytes"] for k, r in records.items()} | {INDEX: len(index_bytes)}
    # The writer emits only the short records used below, without comments,
    # extras, data descriptors or ZIP64. Check shape before opening the ZIP.
    import struct

    expected = sum(size + 76 + 2 * len(k) for k, size in sizes.items()) + 22
    check(len(zip_bytes) == expected, "ZIP framing")
    count = len(sizes)
    directory = sum(46 + len(k) for k in sizes)
    end = struct.pack(
        "<4s4H2IH", b"PK\x05\x06", 0, 0, count, count, directory, expected - directory - 22, 0
    )
    check(zip_bytes.endswith(end), "directory framing")
    files = {}
    try:
        with zipfile.ZipFile(io.BytesIO(zip_bytes), "r", allowZip64=False) as z:
            check(z.namelist() == sorted(sizes), "member order")
            for info in z.infolist():
                k = info.filename
                check(
                    info.orig_filename == k
                    and not info.is_dir()
                    and info.file_size == info.compress_size == sizes[k]
                    and info.compress_type == zipfile.ZIP_STORED
                    and info.flag_bits == 0
                    and info.external_attr == (stat.S_IFREG | 0o600) << 16
                    and info.extra == info.comment == b"",
                    "unexpected member",
                )
                with z.open(info) as stream:
                    files[k] = stream.read(sizes[k] + 1)
                check(len(files[k]) == sizes[k], "member size mismatch")
    except (OSError, EOFError, zipfile.BadZipFile, RuntimeError, struct.error, UnicodeError) as ex:
        raise ValueError("invalid archive") from ex
    check(files[INDEX] == index_bytes, "index copy")
    check(pack(files) == zip_bytes, "noncanonical ZIP")
    return files


def _raw(path, limit):
    check(path.is_file() and path.resolve(strict=True) == path, "regular input required")
    with path.open("rb") as source:
        before = os.fstat(source.fileno())
        check(before.st_size <= limit, "file bound")
        b = source.read(limit + 1)
        after = os.fstat(source.fileno())

    def facts(s):
        return (s.st_dev, s.st_ino, s.st_size, s.st_mtime_ns, s.st_ctime_ns)

    check(
        facts(before) == facts(after) == facts(path.lstat()) and len(b) == before.st_size,
        "changed input",
    )
    return b


def read_pair(folder, index_sha256, payload_sha256):
    folder = Path(folder).expanduser().absolute()
    check(folder.resolve(strict=True) == folder and folder.is_dir(), "redirected input directory")
    check({p.name for p in folder.iterdir()} == {INDEX, BODY}, "pair inventory")
    return unpack(
        _raw(folder / INDEX, MAX_INDEX),
        _raw(folder / BODY, MAX_PAYLOAD),
        index_sha256=index_sha256,
        payload_sha256=payload_sha256,
    )


def write_new(folder, files):
    """Create only a new, private directory. Refuse existing destinations."""
    _content(files.get(INDEX), files)
    path = Path(folder).absolute()
    check(
        path.parent.resolve(strict=True) == path.parent and path.name not in ("", ".", ".."),
        "destination parent",
    )
    path.mkdir(mode=0o700, exist_ok=False)
    for name in sorted(files):
        f = path / name
        f.parent.mkdir(mode=0o700, exist_ok=True, parents=True)
        check(f.parent.resolve(strict=True) == f.parent, "output path")
        with open(f, "xb", opener=lambda p, flags: os.open(p, flags, 0o600)) as dst:
            dst.write(files[name])
            dst.flush()
            os.fsync(dst.fileno())
        check(_raw(f, MAX_MEMBER) == files[name], "readback")
    return path


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("folder", type=Path, help="contains index.json and payload.zip")
    parser.add_argument("index_sha256")
    parser.add_argument("payload_sha256")
    parser.add_argument(
        "--restore", type=Path, help="a new directory under an existing private parent"
    )
    args = parser.parse_args()
    files = read_pair(args.folder, args.index_sha256, args.payload_sha256)
    if args.restore is not None:
        write_new(args.restore, files)
    print(
        json.dumps(
            dict(
                files=len(files),
                stored_bytes=sum(map(len, files.values())),
                index_sha256=sha(files[INDEX]),
                verifier_sha256=sha(files[VERIFY]),
                executed=False,
            ),
            sort_keys=True,
        )
    )


if __name__ == "__main__":
    main()
