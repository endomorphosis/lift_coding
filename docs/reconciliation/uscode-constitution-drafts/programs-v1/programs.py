"""Recover or compare U.S. Code and Constitution draft programs offline with Python 3.10+.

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
INDEX_BYTES = 184404
INDEX_SHA = "84e53112617e2e3a65f5f60045c6374f382346165ee2db84d4a19fe735033186"
PLAIN_BYTES = 1075282
PLAIN_SHA = "d573aa57fc076bb42f08dd009a9d4504f2707e5fc2ff221632658787fa59c9f7"
REVISION = "65adb29617f5356c71706c0bdf8af684a41d7383"
DIGEST = re.compile("[0-9a-f]{64}")
MAXIMUM = 96 * 1024**2
USLM = "hub/releases/uslm-119-102-files-v1/"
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
    require(0 < plain_size <= 16 * 1024**2, "Unreasonable expanded length")
    raw = read_file(path, size)
    require(sha(raw) == digest, f"Wrong archive digest at {path}")
    decoder = lzma.LZMADecompressor(format=lzma.FORMAT_XZ, memlimit=96 * 1024**2)
    data = decoder.decompress(raw, max_length=plain_size + 1)
    require(decoder.eof and not decoder.unused_data and len(data) == plain_size
            and sha(data) == plain_digest, f"Changed compressed stream at {path}")
    return data


def load():
    data = unpack(ROOT / "index.json.xz", INDEX_BYTES, INDEX_SHA, PLAIN_BYTES, PLAIN_SHA)
    index = json.loads(data, object_pairs_hook=unique)
    require(index["format"] == "us-law-draft-programs-v1"
            and index["dataset"] == "Publicus/autoformalization-artifacts"
            and index["revision"] == REVISION, "Unexpected program inventory")
    paths = index["paths"]
    require(set(paths.values()) == set(index["objects"]) and set(paths) == set(index["origins"]),
            "Incomplete source inventory")
    require(all(safe_path(k) for k in paths), "Unsafe source name")
    expected = []
    for digest, row in index["objects"].items():
        require(DIGEST.fullmatch(digest) and 1 <= len(row["segments"]) <= 12
                and 0 <= row["bytes"] <= MAXIMUM
                and row["bytes"] == sum(s["bytes"] for s in row["segments"]),
                "Bad content record")
        expected.extend(f"{digest}-{i:03d}" for i in range(len(row["segments"])))
    members, parts = [], set()
    lookup = defaultdict(list)
    for part in index["parts"]:
        name = part["name"]
        require(DIGEST.fullmatch(part["sha256"]) and name not in parts
                and name == "terms-" + part["sha256"][:18] + ".tar.xz",
                "Wrong part name")
        parts.add(name)
        for member in part["members"]:
            h = member.split("-", 1)[0]
            if not lookup[h] or lookup[h][-1] != name:
                lookup[h].append(name)
            members.append(member)
    require(sorted(members) == sorted(expected), "Missing, unexpected or repeated segment")
    require(len(index["term_files"]) == 464 and len(index["lean_modules"]) == 1089,
            "Incomplete term or module inventory")
    for path in index["term_files"]:
        require(path in paths and path.startswith(USLM), "Missing term file")
    for path, digest in index["lean_modules"].items():
        require(safe_path(path) and DIGEST.fullmatch(digest), "Invalid module reference")
    return index, lookup


def check(data, digest, record):
    require(len(data) == record["bytes"] and sha(data) == digest, "Changed source " + digest)
    blob = hashlib.sha1(f"blob {len(data)}\0".encode() + data, usedforsecurity=False)
    require(blob.hexdigest() == record["git_blob_sha1"], "Wrong Git blob " + digest)


def sources(index, wanted):
    """Read only the required parts. The output filenames always come from the index."""
    done = set()
    pending = None
    buf = bytearray()
    segment = 0
    for part in index["parts"]:
        if not any(m[:64] in wanted for m in part["members"]):
            continue
        path = ROOT / part["name"]
        raw = unpack(path, part["bytes"], part["sha256"], part["raw_bytes"], part["tar_sha256"])
        with tarfile.open(fileobj=io.BytesIO(raw), mode="r:") as archive:
            members = archive.getmembers()
            require([m.name for m in members] == part["members"], "Unexpected member list")
            for member in members:
                h = member.name[:64]
                idx = int(member.name[-3:])
                record = index["objects"][h]
                chunk = record["segments"][idx]
                require(member.isreg() and not member.issparse() and not member.linkname
                        and member.size == chunk["bytes"] and not member.pax_headers,
                        "Invalid member " + member.name)
                if h not in wanted:
                    continue
                require(h not in done and pending in (None, h) and idx == segment,
                        "Wrong segment order")
                pending = h
                with archive.extractfile(member) as stream:
                    b = stream.read(member.size + 1)
                require(sha(b) == chunk["sha256"] and len(b) == member.size, "Damaged segment")
                buf.extend(b)
                segment += 1
                if segment == len(record["segments"]):
                    data = bytes(buf)
                    check(data, h, record)
                    done.add(h)
                    buf.clear()
                    pending = None
                    segment = 0
                    yield h, data
    require(done == wanted and pending is None, "Missing requested data")


def select(index, scope):
    if scope == "all":
        return index["paths"]
    if scope == "terms":
        return {k[len(USLM):]: index["paths"][k] for k in index["term_files"]}
    if scope == "uslm":
        return select(index, USLM.rstrip("/"))
    if scope == "constitution":
        return select(index, "members/releases/20261226-ipfslogic-constitution-proposal-cycles-ab2f51f1/payload.zip")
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


def record_source(path, row):
    """Locate an emitted declaration using the retained format for this profile."""
    if path.startswith(USLM + "attribution/v1/passages/terms/"):
        return "attribution/v1/proofs/" + row["module"] + ".lean"
    if path.startswith(USLM + "definitions/v1/context/passages/terms/"):
        return "definitions/v1/context/lean/" + row["module"] + ".lean"
    return row["path"]


def passage_records(index, paths):
    selected = defaultdict(list)
    for path in paths:
        selected[index["paths"][path]].append(path)
    for digest, data in sources(index, set(selected)):
        for path in selected[digest]:
            count = 0
            for count, line in enumerate(io.BytesIO(data), 1):
                row = json.loads(line.decode("utf-8"), object_pairs_hook=unique)
                require(type(row) is dict and type(row["id"]) is str, "Invalid record")
                yield path, count, row
            require(index["term_files"][path]["rows"] == count, "Unexpected row count")


def lookup_id(index, identifier):
    """Keep all occurrences. Neither source IDs alone nor a repeated passage pick a reading."""
    title, colon, _ = identifier.partition(":")
    require(colon and re.fullmatch(r"usc[0-9][0-9][aA]?\.xml", title),
            "Please supply an exact ID from a title term file")
    paths = [k for k in index["term_files"] if k.endswith("/" + title + ".jsonl")]
    require(paths, "Title has no archived term files")
    found = 0
    for path, n, row in passage_records(index, paths):
        if row["id"] == identifier:
            print(json.dumps({"path": path, "row": n, "record": row}, ensure_ascii=True))
            found += 1
    return 0 if found else 1


def audit(index, directory):
    """Check record bytes and supplied Lean documents. Never compile or execute them."""
    from collections import Counter
    from functools import lru_cache

    root = directory.absolute()
    require(root.resolve(strict=True) == root and root.is_dir(),
            "Use a private directory without symlinks")
    visited = set()

    @lru_cache(36)
    def lines(name):
        require(name in index["lean_modules"], "Undeclared module")
        path = root / name
        require(path.resolve(strict=True) == path, "Module path contains a link")
        data = read_file(path)
        require(sha(data) == index["lean_modules"][name], "Changed Lean module " + name)
        visited.add(name)
        return data.split(b"\n")

    sites = set()
    counts = Counter()
    for path, n, row in passage_records(index, sorted(index["term_files"])):
        if path.startswith(USLM + "definitions/v1/uses/terms/"):
            require("lean" not in row and {"head", "part", "chain"} <= row.keys(),
                    "Unknown definition-use form")
            counts["definition_use_records"] += 1
            continue
        term = row["lean"].encode("utf-8")
        require(term and sha(term) == row["term_sha256"]
                and sha(row["text"].encode("utf-8")) == row["text_sha256"],
                f"Wrong expression or text hash in {path} record {n}")
        module = record_source(path, row)
        text = lines(module)
        line_no = row["line"]
        require(type(line_no) is int and 0 < line_no <= len(text)
                and (module, line_no) not in sites, "Invalid or repeated declaration location")
        sites.add((module, line_no))
        if "module_sha256" in row:
            require(index["lean_modules"][module] == row["module_sha256"], "Wrong module binding")
            counts["original_module_digest"] += 1
        else:
            counts["resolved_module_name"] += 1
        line = text[line_no - 1]
        head, split, rhs = line.partition(b" := ")
        require(split and re.fullmatch(rb"def emitted : (?:Branch|Ordered|Located|Packet)", head),
                "Unexpected emitted declaration")
        if rhs == term:
            counts["exact"] += 1
        else:
            # This is a comparison of two recorded spellings only. Do not unescape arbitrary text.
            comparison = re.sub(rb"(?<!\\)\\x(61|75)", lambda m: bytes([int(m[1], 16)]), rhs)
            require(comparison == term, f"Unmatched expression in {module} line {line_no}")
            counts["escaped_spelling"] += 1
    require(visited == set(index["lean_modules"]), "Unreferenced module")
    require(counts == {"definition_use_records": 38183, "original_module_digest": 335344,
                       "resolved_module_name": 26721, "exact": 361715, "escaped_spelling": 350},
            "Source comparison differs from the archived inventory")
    print(json.dumps(dict(counts, modules=len(visited), declaration_sites=len(sites)),
                     sort_keys=True))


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
    cmd = commands.add_parser("lookup", help="Display all matching program rows by original identifier")
    cmd.add_argument("identifier")
    cmd = commands.add_parser("audit", help="Match the term tables with the previous archive's USLM sources")
    cmd.add_argument("directory", type=Path)
    args = parser.parse_args()
    index, lookup = load()
    if args.operation == "lookup":
        return lookup_id(index, args.identifier)
    if args.operation == "audit":
        audit(index, args.directory)
    elif args.operation == "list":
        for name, row in sorted(index["releases"].items()):
            print(name, row.get("hub", 0), row.get("members", 0), row["bytes"], sep="\t")


    elif args.operation == "compare":
        return compare(index, args.source, args.scope)
    else:
        names = select(index, args.scope)
        if args.operation == "files":
            for name, h in sorted(names.items()):
                print(h, index["objects"][h]["bytes"], ",".join(lookup[h]), name, sep="\t")
        else:
            recover(index, names, getattr(args, "dest", None))
    return 0


if __name__ == "__main__":
    try:
        raise SystemExit(main())
    except BrokenPipeError:
        sys.stdout.close()
    except (OSError, ValueError, TypeError, EOFError, KeyError, tarfile.TarError, lzma.LZMAError) as exc:
        print("Could not complete verification", exc, file=sys.stderr)
        raise SystemExit(2)
