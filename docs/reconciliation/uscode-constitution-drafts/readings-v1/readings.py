"""Recover or compare U.S. Code draft readings and source tables offline with Python 3.10+.

The catalog and source parts are pinned. This reader never imports or executes
the recovered material. Identity checks cover provenance only.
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
INDEX_BYTES = 237328
INDEX_SHA = "bf7b84d061311bda0412fbb4db933a1f0ff640c990696f2de8941d6d54eb8dba"
PLAIN_BYTES = 1841338
PLAIN_SHA = "723cf9b133e4f823ca8204fcbabb49046abac40100144c57f40ecf8cd54f51b2"
REVISION = "65adb29617f5356c71706c0bdf8af684a41d7383"
DIGEST = re.compile("[0-9a-f]{64}")
MAXIMUM = 96 * 1024**2
USLM = "hub/releases/uslm-119-102-files-v1/"
FORWARD = "hub/releases/uslm-119-102-forward-terms-v1/"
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
    require(index["format"] == "us-law-draft-readings-v1"
            and index["dataset"] == "Publicus/autoformalization-artifacts"
            and index["revision"] == REVISION, "Unexpected reading inventory")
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
                and name == "readings-" + part["sha256"][:18] + ".tar.xz",
                "Wrong part name")
        parts.add(name)
        for member in part["members"]:
            h = member.split("-", 1)[0]
            if not lookup[h] or lookup[h][-1] != name:
                lookup[h].append(name)
            members.append(member)
    require(sorted(members) == sorted(expected), "Missing, unexpected or repeated segment")
    forward = index["forward"]
    require(len(forward["tables"]) == 58 and len(forward["profiles"]) == 7
            and forward["profiles"].get("base") == "passages/v1", "Incomplete term edition")
    require(all(re.fullmatch(r"usc[0-9]{2}[aA]?\.xml\.jsonl", k) for k in forward["tables"])
            and all(safe_path(v) for v in forward["profiles"].values()), "Bad term path")
    require(all(v["sha256"] == paths[k] and safe_path(v["role"])
                for k, v in index["origins"].items()), "Mismatched origin")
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
    if scope == "uslm":
        return select(index, USLM.rstrip("/"))
    if scope.startswith("role/"):
        names = {k: row["sha256"] for k, row in index["origins"].items() if row["role"] == scope[5:]}
        require(names, "Unknown role")
        return names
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


def recover(index, names, dest):
    targets = defaultdict(list)
    for path, digest in names.items():
        require(safe_path(path) and path.split("/", 1)[0].lower() != MARKER,
                "Unsafe or reserved output path")
        targets[digest].append(path)
    if dest is not None:
        dest = dest.absolute()
        prepare_destination(dest)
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
        finish_destination(dest, names)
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


def source_table(directory, rel, size, digest):
    path = directory / rel
    require(safe_path(rel) and path.resolve(strict=True) == path, "Linked input " + rel)
    data = read_file(path, size)
    require(sha(data) == digest, "Source table changed " + rel)
    return data


def original_forward_table(data, row):
    """Rebuild a later spelling using the recorded flag for each individual source line."""
    flags = row["codes"]
    require(len(flags) == row["count"] and set(flags) <= {"1", "-"},
            "Invalid flag roster")
    result = io.BytesIO()
    count = 0
    for count, raw in enumerate(io.BytesIO(data), 1):
        require(count <= len(flags), "Unexpected source line")
        obj = json.loads(raw, object_pairs_hook=unique)
        require("forward_exact" not in obj and obj["meaning_selected"] is False
                and obj["training_allowed"] is False, "Unexpected base record")
        flag = flags[count - 1]
        require((flag == "-") == (obj["route"] == "branch"), "Mismatched forward flag")
        if flag == "1":
            obj["forward_exact"] = True
        line = json.dumps(obj, ensure_ascii=True, allow_nan=False, sort_keys=True, separators=(",", ":"))
        result.write(line.encode("ascii") + b"\n")
    rebuilt = result.getvalue()
    require(count == len(flags) and len(rebuilt) == row["after_bytes"]
            and sha(rebuilt) == row["after_sha256"], "Forward term bytes differ")
    return rebuilt


def restore_forward(index, directory, dest):
    """Restore the exact 66-file public edition, checking all seven passage manifests."""
    root = directory.absolute()
    require(root.resolve(strict=True) == root and root.is_dir() and not (root / MARKER).exists()
            and not (root / MARKER).is_symlink(), "Expected a complete terms restore without links")
    dest = dest.absolute()
    require(root != dest and root not in dest.parents, "Choose a destination outside the terms tree")
    edition = index["forward"]
    tables = edition["tables"]
    extras = select(index, FORWARD.rstrip("/"))
    profiles = edition["profiles"]
    require(set(extras) == {"README.md"} | {"manifests/" + p + ".json" for p in profiles},
            "Incomplete forward manifests")
    pieces = dict(sources(index, set(extras.values())))
    # Validate every passage table against the public index before writing the first file.
    manifests = {}
    required = set()
    for label, base in profiles.items():
        document = pieces[extras["manifests/" + label + ".json"]]
        books = json.loads(document, object_pairs_hook=unique)["books"]
        require({k + ".jsonl" for k in books} == set(tables), "Changed title inventory")
        for name, book in books.items():
            ref = USLM + base + "/parts/" + name + ".tsv"
            h = index["paths"][ref]
            require(h == book["parts_sha256"] and index["objects"][h]["bytes"] == book["parts_bytes"],
                    "Wrong passage registration " + name)
            required.add(h)
        manifests[label] = books
    for _ in sources(index, required):
        pass  # Consume every registered part and validate its bytes.
    prepare_destination(dest)
    (dest / "manifests").mkdir(mode=0o700)
    (dest / "terms").mkdir(mode=0o700)
    expected = dict(extras)
    for name, digest in extras.items():
        write_new(dest / name, pieces[digest])
    for label, books in manifests.items():
        for name, book in books.items():
            file = name + ".jsonl"
            rel = profiles[label] + "/terms/" + file
            result = book["terms_sha256"]
            size = book["terms_bytes"]
            if label == "base":
                row = tables[file]
                base_data = source_table(root, rel, row["before_bytes"], row["before_sha256"])
                rebuilt = original_forward_table(base_data, row)
                require(len(rebuilt) == size and sha(rebuilt) == result, "Forward manifest mismatch")
                out = "terms/" + file
                write_new(dest / out, rebuilt)
                expected[out] = result
            else:
                source_table(root, rel, size, result)
    require(len(expected) == 66, "Wrong forward output inventory")
    finish_destination(dest, expected)
    print("Restored 66 original files. Checked 406 passage tables and 406 term tables.")


def lookup_records(index, scope, identifier):
    """Display every record with the supplied exact ID at the requested location."""
    require(re.fullmatch(r"usc[0-9]{2}[aA]?\.xml(:[0-9]+)+", identifier),
            "Supply an exact passage ID, for example usc01.xml:6:0")
    files = select(index, scope)
    chosen = defaultdict(list)
    for name, h in files.items():
        if name.endswith(".jsonl"):
            chosen[h].append(name)
    require(chosen, "The selected directory has no JSON Lines records")
    matches = 0
    token = identifier.encode("ascii")
    for h, data in sources(index, set(chosen)):
        for position, raw in enumerate(io.BytesIO(data), 1):
            if token not in raw:
                continue
            row = json.loads(raw, object_pairs_hook=unique)
            if not isinstance(row, dict):
                continue
            fields = [k for k in ("id", "address") if row.get(k) == identifier]
            for key in ("declaration", "link"):
                sub = row.get(key)
                if isinstance(sub, dict) and sub.get("id") == identifier:
                    fields.append(key + ".id")
            if fields:
                for name in chosen[h]:
                    print(json.dumps({"file": name, "sha256": h, "line": position,
                                      "matched": fields, "record": row}, ensure_ascii=True))
                    matches += 1
    return 0 if matches else 1


def check_uses(index, root, readings):
    """Resolve definition links across the full edition, including links to another title."""
    from collections import Counter

    direct = {}
    stats = Counter()
    referenced = set()
    for path, meta in index["term_files"].items():
        if not path.startswith("definitions/v1/uses/terms/"):
            continue
        data = source_table(root, path, meta["bytes"], meta["sha256"])
        count = 0
        for count, raw in enumerate(io.BytesIO(data), 1):
            term = json.loads(raw, object_pairs_hook=unique)
            key = term["id"]
            require(key not in direct, "Duplicate definition key")
            direct[key] = term
            stats["terms"] += 1
            stats["terminal_is_direct"] += int(term["terminal"] == key)
            graph = term["graph"]
            if graph is not None:
                stats["graph_present"] += 1
                for reading in graph["readings"]:
                    address = (graph["module"], graph["graph_row"], graph["address"], *reading)
                    require(readings[address] > 0, "Unmatched graph reading")
                    readings[address] -= 1
        require(count == meta["rows"], "Wrong number of definition links")
    require(not any(readings.values()), "Missing graph links")
    gaps = Counter()
    for term in direct.values():
        target = term["terminal"]
        require(all(k in direct for k in term["chain"]), "Broken definition chain")
        if target is None:
            require(bool(term["gap"]), "Unexplained open definition")
            gaps[term["gap"]] += 1
        else:
            require(target in direct and term["gap"] is None, "Dangling definition reference")
    stats["open_by_reason"] = dict(gaps)

    files = [d["sha256"] for d in index["origins"].values() if d["role"] == "sets"]
    require(len(files) == 58, "Missing use set")
    multiplicity = Counter(files)
    for digest, data in sources(index, set(files)):
        for _ in range(multiplicity[digest]):
            for raw in io.BytesIO(data):
                row = json.loads(raw, object_pairs_hook=unique)
                for field in ("admitted", "meaning_selected", "governing_scope_selected",
                              "applicability_verified", "semantic_gold", "training_qualified"):
                    require(row[field] is False, "Unexpected authority in a definition use")
                stats["sets"] += 1
                for head in row["heads"]:
                    stats["heads"] += 1
                    term = direct[head["term"]]
                    referred = direct[term["terminal"]]
                    referenced.add(term["id"])
                    require(term["head"]["text"] == head["head"] and term["graph"] == head["direct_graph"]
                            and all(term[k] == head[k] for k in ("sequence", "scope", "direction")),
                            "Changed definition head")
                    require(head["terminal_term"] == term["terminal"]
                            and head["terminal"] == referred["sequence"]
                            and head["chain"] == [direct[x]["sequence"] for x in term["chain"]]
                            and head["terminal_graph"] == (None if term is referred else referred["graph"]),
                            "Changed definition reference")
                    if term["id"].partition(":")[0] != referred["id"].partition(":")[0]:
                        stats["across_titles"] += 1
                    stats["has_direct_graph"] += int(bool(head["direct_graph"]))
                    stats["has_terminal_graph"] += int(bool(head["terminal_graph"]))
                    stats["transport_required"] += int(bool(head["transport_required"]))
    stats["unique_referenced_terms"] = len(referenced)
    return dict(stats)


def declaration_key(row, path, fields=()):
    return (path, row["line"], row["id"], row["term_sha256"], *fields)


def records(profile, path, data, details):
    """Use the precise historical coordinates for each encoding."""
    if profile == "attribution":
        for cid, row in json.loads(data, object_pairs_hook=unique).items():
            require(cid == row["id"], "Attribution key changed")
            yield declaration_key(row, row["module"], (row["namespace"], row["readback_sha256"]))
        return
    for line, raw in enumerate(io.BytesIO(data), 1):
        row = json.loads(raw, object_pairs_hook=unique)
        if profile == "definition_context":
            for key in ("admitted", "meaning_selected", "semantic_gold", "governing_scope_selected",
                        "training_qualified", "source_semantics_verified", "applicability_verified"):
                require(row[key] is False, "Unexpected definition authority")
            details["definition_rows"] += 1
            for item in row["readings"]:
                if "graph" in item:
                    require(item["fol"] and item["tdfol"] and item["description_logic"],
                            "Incomplete graph reading")
                    details["graph_readings"] += 1
                    graph = item["graph"]["snapshot"]["record_cid"]
                    instance = item["preservation"]["instance"]
                else:
                    require(item["status"].startswith("unsupported"), "Missing definition graph")
                    details["unsupported_readings"] += 1
                    graph = instance = None
                yield (Path(path).stem, line, row["address"], row["frame"], item["name"],
                       item["status"], graph, instance)
        elif "/books/" in path:
            entry = row["declaration"]
            if entry is None:
                details["group_rows_without_declaration"] += 1
                continue
            require(entry["id"] == row["id"], "Grouped ID mismatch")
            module = path.split("/books/")[0] + "/" + entry["module"] + ".lean"
            yield declaration_key(entry, module, (entry["source_sha256"],))
        else:
            directory = path.split("/proofs/")[0]
            entry = row.get("declaration", row)
            link = row.get("link", row)
            require(entry["id"] == link["id"] and entry["term_sha256"] == link["term_sha256"],
                    "Declaration link mismatch")
            module = directory + "/proofs/lean/" + entry["module"] + ".lean"
            fields = () if profile == "base" else (entry["readback_sha256"],)
            yield declaration_key(entry, module, fields)


def term_key(profile, row):
    require(row["meaning_selected"] is False and row["training_allowed"] is False,
            "Unexpected term authority")
    if profile == "definition_context":
        require(row["graph_supported"] is (row["graph_cid"] is not None),
                "Graph support mismatch")
        return (row["module"], row["graph_row"], row["id"], row["frame"], row["reading"],
                row["status"], row["graph_cid"], row["instance"])
    if profile == "attribution":
        return declaration_key(row, row["module"], (row["namespace"], row["readback_sha256"]))
    if profile == "base":
        fields = (row["module_sha256"],) if row["path"].startswith("lean/grouped/") else ()
    else:
        fields = (row["readback_sha256"],)
    return declaration_key(row, row["path"], fields)


def evidence_paths(index, profile):
    for name, item in index["origins"].items():
        if not name.startswith(USLM):
            continue
        path = name[len(USLM):]
        if profile == "base":
            include = item["role"] == "book" or path in {
                "branches/v1/proofs/index.jsonl", "effects/v1/proofs/corpus/index.jsonl",
                "negatives/v1/proofs/index.jsonl"}
        elif profile == "definition_context":
            include = item["role"] == "definition-graph"
        elif profile == "attribution":
            include = item["role"] == "attribution-declarations"
        elif profile in {"scope_chain", "single_modal"}:
            family = "chains" if profile == "scope_chain" else "single-modal"
            include = path.startswith(family + "/v1/proofs/bindings/")
        else:
            family = {"citation": "references", "finite": "finite"}[profile]
            include = path == family + "/v1/proofs/index.jsonl"
        if include:
            yield path, item["sha256"]


def audit_terms(index, directory):
    """Check the historical join. Interpret no term and select no candidate."""
    from collections import Counter

    root = directory.absolute()
    require(root.resolve(strict=True) == root and root.is_dir()
            and not (root / MARKER).exists() and not (root / MARKER).is_symlink(),
            "Expected a complete terms restore without links")
    matched, details, readings = Counter(), Counter(), Counter()
    for profile, base in sorted(index["forward"]["profiles"].items()):
        available = Counter()
        names = defaultdict(list)
        for name, digest in evidence_paths(index, profile):
            names[digest].append(name)
        for digest, data in sources(index, set(names)):
            for name in names[digest]:
                available.update(records(profile, name, data, details))
        for name, pin in sorted(index["term_files"].items()):
            if not name.startswith(base + "/terms/"):
                continue
            data = source_table(root, name, pin["bytes"], pin["sha256"])
            count = 0
            for count, raw in enumerate(io.BytesIO(data), 1):
                term = json.loads(raw, object_pairs_hook=unique)
                key = term_key(profile, term)
                if profile == "definition_context":
                    readings[(term["module"], term["graph_row"], term["id"], term["reading"],
                              term["status"], term["line"], term["namespace"], term["graph_cid"])] += 1
                require(available[key] > 0, f"Unmatched term in {name} at {count}")
                available[key] -= 1
                matched[profile] += 1
            require(count == pin["rows"], "Wrong row count")
        if profile == "attribution":
            details["other_attribution_locations"] = sum(available.values())
        else:
            require(not any(available.values()), "Unused records in " + profile)
    result = {"matched": dict(matched), "details": dict(details),
              "definition_links": check_uses(index, root, readings)}
    require(result == index["audit"], "Reading counts changed")
    print(json.dumps(result, sort_keys=True))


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
    cmd = commands.add_parser("compare", help="Check a local file or tree against the inventory")
    cmd.add_argument("source", type=Path)
    cmd.add_argument("--scope", help="Require an exact path map under this archive directory")
    cmd = commands.add_parser("lookup", help="Show exact ID or address matches in selected JSON Lines")
    cmd.add_argument("scope")
    cmd.add_argument("identifier")
    cmd = commands.add_parser("forward", help="Rebuild the forward-edition tables from restored programs-v1 terms")
    cmd.add_argument("terms", type=Path)
    cmd.add_argument("dest", type=Path)
    cmd = commands.add_parser("audit", help="Join draft declarations, graphs and definition uses with restored terms")
    cmd.add_argument("terms", type=Path)
    args = parser.parse_args()
    index, lookup = load()
    if args.operation == "lookup":
        return lookup_records(index, args.scope, args.identifier)
    if args.operation == "audit":
        audit_terms(index, args.terms)
    elif args.operation == "forward":
        restore_forward(index, args.terms, args.dest)
    elif args.operation == "list":
        for role, row in sorted(index["roles"].items()):
            print("role/" + role, row["files"], row["bytes"], sep="\t")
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
