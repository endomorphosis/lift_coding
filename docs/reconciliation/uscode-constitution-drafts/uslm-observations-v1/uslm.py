"""Recover USLM draft files offline from their pinned archive parts.

Inputs are treated as data. Use 'parts trace/USCodeFiniteCases' to discover
which archives a trace uses. No external project or network access is needed.
"""

from __future__ import annotations

import argparse
from collections import Counter, defaultdict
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
INDEX_BYTES = 809472
INDEX_SHA = "a95910759aa65ae1b5c29c70b0cba2a431db4bf30acd1be3f84311e9c20fc2b6"
PLAIN_BYTES = 6292165
PLAIN_SHA = "6c6d6dba2047fc81c7720c27f85bc06b9daf57b80e0a6a8daaa9f8cd533776f0"
COUNT = 9708
TOTAL = 7106010274
TRIAL = False
REVISION = "65adb29617f5356c71706c0bdf8af684a41d7383"
DIGEST = re.compile("[0-9a-f]{64}")
MAXIMUM = 96 * 1024**2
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
    require(0 < plain_size <= 48 * 1024**2, "Unreasonable expanded length")
    raw = read_file(path, size)
    require(sha(raw) == digest, f"Wrong archive digest at {path}")
    decoder = lzma.LZMADecompressor(format=lzma.FORMAT_XZ, memlimit=96 * 1024**2)
    data = decoder.decompress(raw, max_length=plain_size + 1)
    require(decoder.eof and not decoder.unused_data and len(data) == plain_size
            and sha(data) == plain_digest, f"Changed compressed stream at {path}")
    return data


COLLECTIONS = {
    "history": "source",
    "programs": "terms",
    "readings": "readings",
    "observations": "observations",
    "companion": "companion",
}
PARENTS = {"history": "source-history-v1", "programs": "programs-v1", "readings": "readings-v1"}
LOCAL = {"observations", "companion"}
ORIGIN = "origin"


def corroborate(index):
    """Recompute layout bindings. Do not choose among byte-identical path aliases."""
    paths = index["paths"]
    direct = defaultdict(list)
    for path, h in paths.items():
        if "/observed/USCode" in path and path.endswith(".tsv") and "/strategies/" not in path:
            direct[Path(path).stem, h].append(path)
    triples = set()
    expected = {p for paths_here in direct.values() for p in paths_here}
    expected.update(p for p in paths if p.startswith("evidence/group-project/")
                    and p.endswith(".tsv") and Path(p).stem.startswith("USCode"))
    require(set(index["joins"]) == expected and len(expected) == 1519, "Missing observation")
    for path, row in index["joins"].items():
        h, stem = paths[path], Path(path).stem
        require(h == row["observation_sha256"], "Observation bytes changed")
        expected_pairs = []
        if path.startswith("evidence/group-project/"):
            alternatives = sorted(direct[stem, h])
            require(alternatives == row["equal_table_names"], "Missing table alias")
            if not alternatives:
                family = re.fullmatch(r"USCodeUSLM(Enumeration|List|Tree|Collection|Reading|Recovery)[0-9]+", stem)
                require(family and row["relation"] == "group-layout", "Unknown module group")
                root = "lean/grouped/" + family[1].lower()
                expected_pairs.append([f"{root}/{stem}.lean", f"{root}/readers/{stem}.lean"])
            else:
                require(row["relation"] == "same-table", "Mismatched duplicate")
        else:
            require(row["relation"] == "local-layout" and not row["equal_table_names"], "Bad local link")
            alternatives = [path]
        for occurrence in alternatives:
            root = occurrence.rsplit("/observed/", 1)[0]
            options = [p for p in (f"{root}/{stem}.lean", f"{root}/lean/{stem}.lean") if p in paths]
            require(len(options) == 1, "Ambiguous source in one version")
            expected_pairs.append([options[0], f"{root}/readers/{stem}.lean"])
        require(sorted(expected_pairs) == sorted(row["paired_paths"]), "Bad reader path")
        for mod, reader in expected_pairs:
            require(paths[mod] == row["module_sha256"] and paths[reader] == row["reader_sha256"],
                    "Changed module or reader")
            triples.add((h, paths[mod], paths[reader]))
    require(len(triples) == 908, "Wrong distinct observation count")


def load():
    data = unpack(ROOT / "index.json.xz", INDEX_BYTES, INDEX_SHA, PLAIN_BYTES, PLAIN_SHA)
    index = json.loads(data, object_pairs_hook=unique)
    require(index["format"] == "uslm-snapshot-recovery-v1"
            and index["dataset"] == "Publicus/autoformalization-artifacts"
            and index["revision"] == REVISION
            and index["prefix"] == "releases/uslm-119-102-files-v1/"
            and index["trial"] is TRIAL, "Unexpected source inventory")
    paths = index["paths"]
    objects = index["objects"]
    require(len(paths) == COUNT and set(paths.values()) == set(objects)
            and set(paths) == set(index["origins"]), "Incomplete inventory")
    require(all(safe_path(k) and k.split("/", 1)[0].lower() != MARKER for k in paths),
            "Unsafe path")
    require(len({k.lower() for k in paths}) == len(paths), "Path collision")
    require(sum(objects[h]["bytes"] for h in paths.values()) == TOTAL, "Total length mismatch")
    for key, row in index["origins"].items():
        obj = objects[paths[key]]
        require(re.fullmatch("[0-9a-f]{40}", row["oid"])
                and (row["lfs"] is True or row["oid"] == obj["git_blob_sha1"]),
                "Wrong historical Git identity")
    require({k: v["directory"] for k, v in index["parents"].items()} == PARENTS, "Changed parent sources")
    expected = set()
    for h, row in objects.items():
        kind = row["collection"]
        require(DIGEST.fullmatch(h) and 0 <= row["bytes"] <= MAXIMUM, "Invalid content identity")
        if kind == ORIGIN:
            continue
        require(kind in COLLECTIONS and 1 <= len(row["segments"]) <= 12
                and row["bytes"] == sum(s["bytes"] for s in row["segments"]), "Bad segment metadata")
        for i, item in enumerate(row["segments"]):
            require(0 <= item["bytes"] <= MAXIMUM and DIGEST.fullmatch(item["sha256"]), "Bad segment")
            expected.add((kind, h if kind == "history" else f"{h}-{i:03d}"))
    parts = set()
    for part in index["parts"]:
        name, kind = part["name"], part["collection"]
        require(kind in COLLECTIONS and name not in parts and DIGEST.fullmatch(part["sha256"])
                and name == COLLECTIONS[kind] + "-" + part["sha256"][:18] + ".tar.xz",
                "Invalid source part name")
        parts.add(name)
        for member in part["members"]:
            require(re.fullmatch("[0-9a-f]{64}" + ("" if kind == "history" else "-[0-9]{3}"), member),
                    "Unsafe member name")
            if objects.get(member[:64], {}).get("collection") == kind:
                require((kind, member) in expected, "Unknown or repeated segment")
                expected.remove((kind, member))
    require(not expected, "Missing segments")
    corroborate(index)
    return index


def check(data, digest, record):
    require(len(data) == record["bytes"] and sha(data) == digest, "Changed file " + digest)
    blob = hashlib.sha1(f"blob {len(data)}\0".encode() + data, usedforsecurity=False)
    require(blob.hexdigest() == record["git_blob_sha1"], "Wrong Git blob " + digest)


def declaration_rows(index):
    """Line numbers in the exact generated files. Multiple paths can declare a name."""
    meta = index["declarations"]
    info = meta["stats"]
    raw = unpack(ROOT / "DECLARATIONS.tsv.xz", info["bytes"], info["sha256"],
                 info["table_bytes"], info["table_sha256"])
    stream = io.BytesIO(raw)
    require(stream.readline() == b"module\tline\tdeclaration\n", "Invalid declaration header")
    lookup = {v["module"]: p for p, v in meta["tables"].items()}
    require(len(lookup) == len(meta["tables"]) == info["files"], "Module identity collision")
    counts = Counter()
    for row in stream:
        module, number, name = row.decode("ascii").removesuffix("\n").split("\t")
        require(module in lookup and re.fullmatch("[1-9][0-9]{0,7}", number), "Invalid declaration")
        counts[module] += 1
        yield module, lookup[module], int(number), name
    require(sum(counts.values()) == info["placements"], "Incomplete declaration table")
    for table, v in meta["tables"].items():
        require(counts[v["module"]] == v["count"], "Missing declarations in " + table)


def locate(index, name):
    """Find all declaration sites for an exact fully qualified spelling."""
    matches = {}
    for module, table, number, decl in declaration_rows(index):
        if decl == name:
            require(module not in matches, "Repeated entry in one module")
            matches[module] = dict(line=number, names_file=table, declaration=decl,
                                   module_sha256=index["paths"][module],
                                   names_sha256=index["paths"][table])
    require(matches, "No archived declaration for this name")
    return matches


def source_lines(data):
    """Scan simple generated namespace/theorem lines in these pinned modules only."""
    stack = []
    lines = {}
    for n, line in enumerate(data.decode("utf-8").splitlines(), 1):
        line = line.strip()
        if line.startswith("namespace "):
            stack.extend(line.split()[1].split("."))
        elif line.startswith("end "):
            parts = line.split()[1].split(".")
            require(stack[-len(parts):] == parts, "Unexpected namespace boundary")
            del stack[-len(parts):]
        else:
            m = re.match(r"^(?:@\[[^]]+\]\s*)?(?:theorem|lemma)\s+([\w.']+)", line)
            if m:
                name = ".".join(stack + [m[1]])
                require(name not in lines, "Repeated declaration in one module")
                lines[name] = n
    require(not stack, "Namespace still open at end of file")
    return lines


def check_declarations(index, roots):
    """Recompute each name against both its archived map and its source line."""
    manifests = {}
    modules = defaultdict(dict)
    for module, table, line_no, name in declaration_rows(index):
        require(name not in modules[module], "Duplicate record for module")
        modules[module][name] = line_no
        manifests[table] = module
    names = {k: index["paths"][k] for k in set(manifests) | set(modules)}
    require(len(names) == 2 * len(modules), "Overlapping input roles")
    sites = defaultdict(list)
    for p, h in names.items():
        sites[h].append(p)
    verified = set()
    for digest, data in sources(index, names, roots):
        for path in sites[digest]:
            if path in manifests:
                owner = manifests[path]
                claims = json.loads(data, object_pairs_hook=unique)
                require(claims == dict.fromkeys(modules[owner], Path(owner).name), "Name map mismatch")
            else:
                require(source_lines(data) == modules[path], "Declaration line mismatch")
            verified.add(path)
    require(verified == set(names), "Missing declaration input")
    unique_names = Counter(name for v in modules.values() for name in v)
    count = index["declarations"]["stats"]
    require(len(unique_names) == count["identifiers"]
            and sum(v > 1 for v in unique_names.values()) == count["multiple_paths"],
            "Name count mismatch")
    print(f"Matched {sum(unique_names.values())} entries to {len(modules)} generated source files."
          " This checks archived spellings and lines only.")


def match_trace(index, target):
    """Keep all matching modules and readers, including ambiguous observations."""
    matches = {}
    for path, row in index["joins"].items():
        if (target == Path(path).stem or target == path or target in row["equal_table_names"]
                or any(target in pair for pair in row["paired_paths"])):
            matches[path] = row
    require(matches, "Expected a module name or an exact module, reader or observation path")
    return matches


def selection(index, scope):
    paths = index["paths"]
    if scope == "all":
        return paths
    if scope in ("local", "portable", "originals"):
        allowed = {"local": LOCAL, "portable": set(COLLECTIONS), "originals": {ORIGIN}}[scope]
        return {p: h for p, h in paths.items() if index["objects"][h]["collection"] in allowed}
    if scope == "declarations":
        tables = index["declarations"]["tables"]
        names = set(tables) | {v["module"] for v in tables.values()}
        return {p: paths[p] for p in sorted(names)}
    if scope.startswith("name/"):
        matches = locate(index, scope[5:])
        names = set(matches) | {v["names_file"] for v in matches.values()}
        return {p: paths[p] for p in sorted(names)}
    if scope.startswith("trace/"):
        matches = match_trace(index, scope[6:])
        names = set(matches)
        for row in matches.values():
            names.update(row["equal_table_names"])
            for pair in row["paired_paths"]:
                names.update(pair)
        return {p: paths[p] for p in sorted(names)}
    require(safe_path(scope), "Select a safe path relative to the release root")
    names = {p: h for p, h in paths.items() if p == scope or p.startswith(scope + "/")}
    require(names, "Unknown file or folder")
    return names


def plan(index, names):
    by_object = defaultdict(list)
    for path, h in names.items():
        by_object[h].append(path)
    compressed = []
    for part in index["parts"]:
        kind = part["collection"]
        if any(m[:64] in by_object and index["objects"][m[:64]]["collection"] == kind
               for m in part["members"]):
            compressed.append(part)
    original = {h: sorted(paths)[0] for h, paths in by_object.items()
                if index["objects"][h]["collection"] == ORIGIN}
    return compressed, original


def direct(directory, name):
    parent = directory.absolute()
    require(parent.resolve(strict=True) == parent and parent.is_dir(), "Use a physical input directory")
    path = parent / name
    require(safe_path(name) and path.resolve(strict=True) == path, "Do not use links for archive data")
    return path


def sources(index, names, roots):
    """Check compressed bytes, expanded tar, member order, segments and joined targets."""
    wanted = set(names.values())
    done = set()
    parts, original = plan(index, names)
    for h, path in original.items():
        require(roots.get(ORIGIN), "Provide the original release directory with --originals")
        row = index["objects"][h]
        b = read_file(direct(roots[ORIGIN], path), row["bytes"])
        check(b, h, row)
        done.add(h)
        yield h, b
    pending = None
    buf = bytearray()
    segment = 0
    for part in parts:
        kind = part["collection"]
        path = direct(roots[kind], part["name"])
        raw = unpack(path, part["bytes"], part["sha256"], part["raw_bytes"], part["tar_sha256"])
        with tarfile.open(fileobj=io.BytesIO(raw), mode="r:") as archive:
            members = archive.getmembers()
            require([m.name for m in members] == part["members"], "Unexpected member list")
            for member in members:
                h = member.name[:64]
                require(member.isreg() and not member.issparse() and not member.linkname
                        and not member.pax_headers and 0 <= member.size <= MAXIMUM, "Unsafe archived member")
                if h not in wanted or index["objects"][h]["collection"] != kind:
                    continue
                row = index["objects"][h]
                idx = 0 if kind == "history" else int(member.name[-3:])
                require(h not in done and pending in (None, h) and idx == segment, "Wrong segment order")
                pending = h
                chunk = row["segments"][idx]
                require(member.size == chunk["bytes"], "Changed member length")
                with archive.extractfile(member) as stream:
                    b = stream.read(member.size + 1)
                require(sha(b) == chunk["sha256"] and len(b) == member.size, "Damaged segment")
                buf.extend(b)
                segment += 1
                if segment == len(row["segments"]):
                    data = bytes(buf)
                    check(data, h, row)
                    done.add(h)
                    buf.clear()
                    pending = None
                    segment = 0
                    yield h, data
    require(done == wanted and pending is None, "Missing source content")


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


WARNING = b"Recovery incomplete. Use a fresh destination.\n"


def prepare_destination(dest):
    require(not dest.exists() and not dest.is_symlink(), "Use a new destination")
    require(dest.parent.resolve(strict=True) == dest.parent.absolute(),
            "Use a parent directory without symlink or parent traversal")
    dest.mkdir(mode=0o700)
    marker = dest / MARKER
    write_new(marker, WARNING)
    sync_folder(dest)
    sync_folder(dest.parent)


def finish_destination(dest, names):
    marker = dest / MARKER
    verify_tree(dest, names)
    require(read_file(marker, len(WARNING)) == WARNING, "Changed restore marker")
    marker.unlink()
    sync_folder(dest)


def recover(index, names, dest, roots):
    targets = defaultdict(list)
    for path, digest in names.items():
        require(safe_path(path) and path.split("/", 1)[0].lower() != MARKER,
                "Unsafe or reserved output path")
        targets[digest].append(path)
    if dest is not None:
        dest = dest.absolute()
        prepare_destination(dest)
    total = 0
    for digest, data in sources(index, names, roots):
        total += len(data) * len(targets[digest])
        if dest is None:
            continue
        for name in targets[digest]:
            out = dest / name
            out.parent.mkdir(parents=True, mode=0o700, exist_ok=True)
            require(out.parent.resolve() == out.parent, "Changed destination")
            write_new(out, data)
    if dest is not None:
        finish_destination(dest, names)
    print(f"Verified {len(names)} paths, {len(targets)} distinct objects, {total} bytes.")


def check_tree(index, names, src):
    require(src.is_dir() and src.resolve(strict=True) == src.absolute(), "Expected a physical source folder")
    require(not (src / MARKER).exists() and not (src / MARKER).is_symlink(), "Unfinished restoration")
    if len(names) == len(index["paths"]):
        # Scope-specific comparisons can run against a complete tree. For
        # the entire snapshot, reject extra files and directories as well.
        directories = {d.as_posix() for name in names for d in Path(name).parents}
        pending = [src]
        for directory in pending:
            for path in directory.iterdir():
                rel = path.relative_to(src).as_posix()
                require(not path.is_symlink(), "Unexpected link in snapshot")
                if path.is_dir():
                    require(rel in directories, "Extra directory " + rel)
                    pending.append(path)
                else:
                    require(rel in names and path.is_file(), "Extra file " + rel)
    for p, digest in names.items():
        row = index["objects"][digest]
        check(read_file(direct(src, p), row["bytes"]), digest, row)
    print(f"Compared {len(names)} archived paths in place.")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for key, name in PARENTS.items():
        parser.add_argument("--" + key, type=Path, default=ROOT.parent / name, help=f"Directory of {name}")
    parser.add_argument("--originals", type=Path, help="Prior files retained only in the original release")
    sub = parser.add_subparsers(dest="command", required=True)
    sub.add_parser("summary", help="Report counts and upstream edition")
    sub.add_parser("show", help="Show the evidence for one module or observation").add_argument("name")
    sub.add_parser("locate", help="Find every declared site for an exact theorem name").add_argument("name")
    sub.add_parser("check-declarations", help="Match archived theorem maps against declaration lines")
    for cmd in ("parts", "list", "verify", "restore", "compare"):
        p = sub.add_parser(cmd)
        if cmd in ("compare", "restore"):
            p.add_argument("directory", type=Path)
        p.add_argument("scope", nargs="?", default="all",
                       help="all, portable, local, originals, declarations, name/THEOREM, trace/MODULE, or a file or folder")
    args = parser.parse_args()
    index = load()
    cmd = args.command
    if cmd == "summary":
        data = {name: index[name] for name in ("dataset", "revision", "prefix", "counts", "parents")}
        data["declarations"] = index["declarations"]["stats"]
        data.update(paths=COUNT, distinct=len(index["objects"]), bytes=TOTAL, trial=TRIAL)
        data["paths_by_collection"] = dict(Counter(index["objects"][h]["collection"]
                                                   for h in index["paths"].values()))
        print(json.dumps(data, sort_keys=True, indent=2))
        return
    if cmd == "show":
        matches = match_trace(index, args.name)
        print(json.dumps(matches, sort_keys=True, indent=2))
        return
    if cmd == "locate":
        print(json.dumps(locate(index, args.name), sort_keys=True, indent=2))
        return
    if cmd == "check-declarations":
        roots = {key: getattr(args, key) for key in PARENTS}
        roots.update({key: ROOT for key in LOCAL})
        roots[ORIGIN] = args.originals
        check_declarations(index, roots)
        return
    names = selection(index, args.scope)
    if cmd == "list":
        for name, h in sorted(names.items()):
            obj = index["objects"][h]
            print(h, obj["bytes"], obj["collection"], name, sep="\t")
        return
    if cmd == "parts":
        parts, originals = plan(index, names)
        for part in parts:
            key = part["collection"]
            root = "." if key in LOCAL else PARENTS[key]
            print(part["sha256"], part["bytes"], root, part["name"], sep="\t")
        for h, p in sorted(originals.items()):
            print(h, index["objects"][h]["bytes"], "originals", p, sep="\t")
        return
    require(names, "Empty selection")
    if cmd == "compare":
        check_tree(index, names, args.directory)
        return
    folders = {key: getattr(args, key) for key in PARENTS}
    folders.update({key: ROOT for key in LOCAL})
    folders[ORIGIN] = args.originals
    destination = args.directory if cmd == "restore" else None
    recover(index, names, destination, folders)


if __name__ == "__main__":
    try:
        main()
    except BrokenPipeError:
        sys.stdout.close()
    except (OSError, ValueError, TypeError, EOFError, KeyError, IndexError,
            tarfile.TarError, lzma.LZMAError) as exc:
        print("Recovery failed", exc, file=sys.stderr)
        raise SystemExit(2)
