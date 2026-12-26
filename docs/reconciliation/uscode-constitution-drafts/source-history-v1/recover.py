"""Verify, restore or compare archived research sources offline with Python 3.10+.

The catalog and source parts are pinned. This reader never imports or executes
the recovered material. Identity does not establish proof or legal validity.
"""
from __future__ import annotations

import argparse
from collections import defaultdict
import hashlib
import io
import json
import lzma
import os
from pathlib import Path
import re
import stat
import sys
import tarfile

ROOT = Path(__file__).resolve().parent
INDEX_BYTES = 2162960
INDEX_SHA = "c45eebf2be5fdd5f32f26b63ea8aad657dc82bf98f1774bf1774dcb02fed8f89"
PLAIN_BYTES = 15528316
PLAIN_SHA = "2829542fa356c9b801e6a4b25eb75a72a6c7aedfc8f50597037ba1c8aad42e68"
REVISION = "65adb29617f5356c71706c0bdf8af684a41d7383"
DIGEST = re.compile("[0-9a-f]{64}")
MAXIMUM = 44 * 1024**2
MARKER = ".restore-incomplete"


def require(ok, message):
    if not ok:
        raise ValueError(message)


def sha(data):
    return hashlib.sha256(data).hexdigest()


def unique(pairs):
    fields = dict(pairs)
    require(len(fields) == len(pairs), "Duplicate JSON field")
    return fields


def safe_path(name):
    return (isinstance(name, str) and 1 <= len(name) <= 750
            and all(re.fullmatch(r"[a-zA-Z0-9_@.+-]{1,240}", part)
                    and not part.endswith(".")
                    and part.lower() not in (".git", ".hg", ".svn")
                    for part in name.split("/")))


def stamp(info):
    return (info.st_dev, info.st_ino, info.st_mode, info.st_size,
            info.st_mtime_ns, info.st_ctime_ns)


def read_file(path, size=None):
    info = path.lstat()
    require(stat.S_ISREG(info.st_mode) and info.st_size <= MAXIMUM, f"Invalid file at {path}")
    if size is not None:
        require(info.st_size == size, f"Wrong size at {path}")
    flags = os.O_RDONLY | getattr(os, "O_NOFOLLOW", 0) | getattr(os, "O_NONBLOCK", 0)
    flags |= getattr(os, "O_BINARY", 0)
    with os.fdopen(os.open(path, flags), "rb") as src:
        before = stamp(info)
        require(before == stamp(os.fstat(src.fileno())), f"Changed input at {path}")
        data = src.read(info.st_size + 1)
        require(before == stamp(os.fstat(src.fileno())) == stamp(path.lstat()),
                f"Changed input at {path}")
    require(len(data) == info.st_size, f"Short or growing input at {path}")
    return data


def unpack(path, size, digest, plain_size, plain_digest):
    require(0 < plain_size <= MAXIMUM, "Unreasonable expanded length")
    raw = read_file(path, size)
    require(sha(raw) == digest, f"Wrong archive digest at {path}")
    decoder = lzma.LZMADecompressor(format=lzma.FORMAT_XZ, memlimit=96 * 1024**2)
    data = decoder.decompress(raw, max_length=plain_size + 1)
    require(decoder.eof and not decoder.unused_data and len(data) == plain_size
            and sha(data) == plain_digest, f"Changed compressed stream at {path}")
    return data


def load():
    raw = unpack(ROOT / "index.json.xz", INDEX_BYTES, INDEX_SHA, PLAIN_BYTES, PLAIN_SHA)
    index = json.loads(raw, object_pairs_hook=unique)
    require(index["format"] == "us-law-draft-source-history-v1"
            and index["dataset"] == "Publicus/autoformalization-artifacts"
            and index["revision"] == REVISION, "Unexpected source history")
    lookup = {}
    files = set()
    for row in index["parts"]:
        name = row["name"]
        require(name == "source-" + row["sha256"][:18] + ".tar.xz"
                and DIGEST.fullmatch(row["sha256"]) and name not in files, "Wrong part name")
        files.add(name)
        for digest in row["members"]:
            require(DIGEST.fullmatch(digest) and digest not in lookup, "Bad source key")
            lookup[digest] = name
    paths = index["paths"]
    require(set(lookup) == set(index["objects"]) == set(paths.values()), "Incomplete archive")
    require(all(safe_path(k) for k in paths), "Unsafe source path")
    book = index["books"]
    require(set(book["locations"]) == set(book["paths"]) and len(book["paths"]) == 121,
            "Incomplete books project")
    for path, digest in book["paths"].items():
        require(safe_path(path) and paths["hub/" + book["locations"][path]] == digest,
                "Inconsistent project reference")
    return index, lookup


def check(data, digest, record):
    require(len(data) == record["bytes"] and sha(data) == digest, "Changed source " + digest)
    blob = hashlib.sha1(f"blob {len(data)}\0".encode() + data, usedforsecurity=False)
    require(blob.hexdigest() == record["git_blob_sha1"], "Wrong Git blob " + digest)


def sources(index, wanted):
    """Check one part at a time. Never call extract or use a tar name as an output path."""
    done = set()
    for part in index["parts"]:
        selected = wanted.intersection(part["members"])
        if not selected:
            continue
        path = ROOT / part["name"]
        raw = unpack(path, part["bytes"], part["sha256"], part["raw_bytes"], part["tar_sha256"])
        with tarfile.open(fileobj=io.BytesIO(raw), mode="r:") as archive:
            members = archive.getmembers()
            require([m.name for m in members] == part["members"], "Unexpected member list")
            for member in members:
                h = member.name
                record = index["objects"][h]
                require(member.isreg() and not member.issparse() and member.size == record["bytes"]
                        and not member.linkname and not member.pax_headers, "Bad member " + h)
                if h in selected:
                    with archive.extractfile(member) as stream:
                        data = stream.read(member.size + 1)
                    check(data, h, record)
                    done.add(h)
                    yield h, data
    require(done == wanted, "Missing source objects")


def select(index, scope):
    if scope == "all":
        return index["paths"]
    if scope == "books":
        return index["books"]["paths"]
    if scope == "cache":
        return {h: h for h in index["objects"]}
    require(safe_path(scope), "Select a relative archive path")
    if scope in index["paths"]:
        return {Path(scope).name: index["paths"][scope]}
    prefix = scope + "/"
    names = {k[len(prefix):]: h for k, h in index["paths"].items() if k.startswith(prefix)}
    require(names, "Unknown or empty source directory")
    return names


def sync_folder(directory):
    if os.name == "posix":
        flags = os.O_RDONLY | getattr(os, "O_DIRECTORY", 0) | getattr(os, "O_NOFOLLOW", 0)
        fd = os.open(directory, flags)
        try:
            require(stat.S_ISDIR(os.fstat(fd).st_mode), "Expected a real directory")
            os.fsync(fd)
        finally:
            os.close(fd)


def write_new(path, data):
    flags = os.O_WRONLY | os.O_EXCL | os.O_CREAT | getattr(os, "O_BINARY", 0)
    with os.fdopen(os.open(path, flags, 0o600), "wb") as stream:
        stream.write(data)
        stream.flush()
        os.fsync(stream.fileno())


def verify_tree(dest, names):
    # Read actual directory entries to catch case folding and spelling changes.
    seen = set()
    folders = [dest]
    for folder in folders:
        for path in folder.iterdir():
            if path == dest / MARKER:
                continue
            rel = path.relative_to(dest).as_posix()
            require(not path.is_symlink(), "Unexpected link during restore")
            if path.is_dir():
                folders.append(path)
                continue
            require(rel in names and rel not in seen and path.is_file(),
                    "Unexpected restored file " + rel)
            require(sha(read_file(path)) == names[rel], "Restore mismatch for " + rel)
            seen.add(rel)
    require(seen == set(names), "Directory spelling or inventory mismatch")
    expected_dirs = {dest / d for name in names for d in Path(name).parents}
    require({p.relative_to(dest).as_posix() for p in folders}
            == {p.relative_to(dest).as_posix() for p in expected_dirs},
            "Unexpected restored directories")
    for folder in reversed(folders):
        sync_folder(folder)


def recover(index, names, dest):
    targets = defaultdict(list)
    for path, digest in names.items():
        require(safe_path(path) and path.split("/", 1)[0].lower() != MARKER,
                "Unsafe or reserved output path")
        targets[digest].append(path)
    if dest is not None:
        require(not dest.exists() and not dest.is_symlink(), "Use a new destination")
        require(dest.parent.resolve(strict=True) == dest.parent.absolute(),
                "Use a parent directory without symlink or parent traversal")
        dest = dest.absolute()
        dest.mkdir(mode=0o700)
        marker = dest / MARKER
        warning = b"Recovery incomplete. Use a fresh destination.\n"
        write_new(marker, warning)
        sync_folder(dest)
        sync_folder(dest.parent)
    total = 0
    for digest, data in sources(index, set(targets)):
        total += len(data) * len(targets[digest])
        if dest is None:
            continue
        for name in targets[digest]:
            out = dest / name
            out.parent.mkdir(parents=True, mode=0o700, exist_ok=True)
            require(out.parent.resolve() == out.parent, "Changed destination")
            write_new(out, data)
    if dest is not None:
        verify_tree(dest, names)
        require(read_file(marker, len(warning)) == warning, "Changed restore marker")
        marker.unlink()
        sync_folder(dest)
    print(f"Verified {len(names)} paths, {len(targets)} distinct objects, {total} bytes.")


def compare(index, source, scope):
    """Check a proposed file or directory. Return 1 for a missing or changed draft."""
    require(not source.is_symlink() and source.resolve(strict=True) == source.absolute(),
            "Choose a local file or directory without symlinks")
    require(source.is_dir() or source.is_file(), "Expected a file or directory")
    if scope is not None:
        expected = select(index, scope)
        require(source.is_dir(), "Pass a directory for exact path comparison")
    else:
        expected = None
    inventory = {}
    if source.is_file():
        inventory[source.name] = sha(read_file(source))
    else:
        stack = [source]
        while stack:
            folder = stack.pop()
            for entry in folder.iterdir():
                require(not entry.is_symlink(), f"Unsupported link at {entry}")
                if entry.is_dir():
                    require(entry.name not in (".git", ".lake"),
                            "Compare a source-only directory")
                    stack.append(entry)
                else:
                    name = entry.relative_to(source).as_posix()
                    require(safe_path(name), f"Unsupported file name at {entry}")
                    inventory[name] = sha(read_file(entry))
    require(inventory, "Empty source selection")
    verified = set(inventory.values()) & set(index["objects"])
    for _ in sources(index, verified):
        pass
    unmatched = {k: h for k, h in inventory.items() if h not in verified
                 or (expected is not None and expected.get(k) != h)}
    absent = [] if expected is None else sorted(set(expected) - set(inventory))
    print(json.dumps({"checks": "content" if expected is None else "exact-paths-and-content",
                      "scope": scope, "files": len(inventory), "distinct_verified": len(verified),
                      "unmatched": unmatched, "absent": absent},
                     sort_keys=True, ensure_ascii=True))
    return int(bool(unmatched or absent))


def main():
    parser = argparse.ArgumentParser(description=__doc__, allow_abbrev=False)
    commands = parser.add_subparsers(dest="operation", required=True)
    commands.add_parser("list", help="List archived public release prefixes")
    for op in ("files", "verify", "restore"):
        cmd = commands.add_parser(op)
        if op == "restore":
            cmd.add_argument("scope")
            cmd.add_argument("dest", type=Path)
        else:
            cmd.add_argument("scope", nargs="?", default="all")
    cmd = commands.add_parser("compare", help="Check a local source-only file or tree")
    cmd.add_argument("source", type=Path)
    cmd.add_argument("--scope", help="Require an exact path map under this archive directory")
    args = parser.parse_args()
    index, lookup = load()
    if args.operation == "list":
        for name, row in sorted(index["releases"].items()):
            print(name, row.get("hub", 0), row.get("members", 0), row.get("expanded", 0),
                  row.get("lean", 0), row["bytes"], sep="\t")
    elif args.operation == "compare":
        return compare(index, args.source, args.scope)
    else:
        names = select(index, args.scope)
        if args.operation == "files":
            for name, h in sorted(names.items()):
                print(h, index["objects"][h]["bytes"], lookup[h], name, sep="\t")
        else:
            recover(index, names, getattr(args, "dest", None))
    return 0


if __name__ == "__main__":
    try:
        raise SystemExit(main())
    except BrokenPipeError:
        sys.stdout.close()
    except (OSError, ValueError, EOFError, KeyError, tarfile.TarError, lzma.LZMAError) as exc:
        print("Could not complete verification", exc, file=sys.stderr)
        raise SystemExit(2)
