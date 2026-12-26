"""Verify and recover the 2026-12-26 US law source drafts without executing them.

Requires Python 3.10 or later. Network access is opt-in. The only remote input
is a public file at a fixed commit of Publicus/autoformalization-artifacts.
"""
from __future__ import annotations

import argparse
import hashlib
import io
import json
import os
from pathlib import Path
import re
import stat
import sys
import tempfile
import urllib.request
import zipfile

ROOT = Path(__file__).resolve().parent
CATALOG_SHA256 = "d8fd132ea2498c174dbfb75118bab670c54abbfabc2ffbeeea58c6237bead69f"
HUB = "https://huggingface.co/datasets/Publicus/autoformalization-artifacts/resolve/"
GROUPS = ("assemblies", "drafts", "trials", "examples", "family-library")
HEX = re.compile("[0-9a-f]{64}")


def require(ok, message):
    if not ok:
        raise ValueError(message)


def sha(data):
    return hashlib.sha256(data).hexdigest()


def unique(pairs):
    value = dict(pairs)
    require(len(value) == len(pairs), "Duplicate JSON field")
    return value


def decode(data):
    return json.loads(data, object_pairs_hook=unique)


def read_file(path, size):
    info = path.lstat()
    require(stat.S_ISREG(info.st_mode) and info.st_size == size, f"Wrong size or type at {path}")
    with path.open("rb") as src:
        require(os.path.samestat(info, os.fstat(src.fileno())), f"Changed input at {path}")
        data = src.read(size + 1)
    require(len(data) == size, f"Truncated or growing input at {path}")
    return data


def path_ok(name):
    return all(re.fullmatch(r"[a-zA-Z0-9][a-zA-Z0-9._-]*", p)
               and not p.endswith(".") and ".." not in p for p in name.split("/"))


def check(data, digest, info):
    require(len(data) == info["bytes"] and sha(data) == digest, f"Content mismatch for {digest}")
    blob = hashlib.sha1(f"blob {len(data)}\0".encode() + data, usedforsecurity=False)
    require(blob.hexdigest() == info["git_blob_sha1"], f"Git blob mismatch for {digest}")


def load(root):
    raw = read_file(root / "catalog.json", 125319)
    require(sha(raw) == CATALOG_SHA256, "Wrong catalog")
    catalog = decode(raw)
    ref = catalog["archive"]
    archive = read_file(root / "draft-sources.zip", ref["bytes"])
    require(sha(archive) == ref["sha256"], "Wrong source archive")
    embedded = {}
    docs = {}
    with zipfile.ZipFile(io.BytesIO(archive)) as z:
        for key, pin in catalog["metadata"].items():
            value = z.read(key)
            require(len(value) == pin["bytes"] and sha(value) == pin["sha256"], key)
            docs[key] = decode(value)
        objects = docs["mapping.json"]["objects"]
        paths = docs["mapping.json"]["paths"]
        require(set(paths.values()) == set(objects), "Incomplete source map")
        require(len(paths) == catalog["summary"]["paths"], "Path count mismatch")
        require(len(set(k.casefold() for k in paths)) == len(paths), "Path collision")
        for path in paths:
            require(path_ok(path) and path.partition("/")[0] in GROUPS, "Unusable path")
        composite = json.dumps(paths, sort_keys=True, separators=(",", ":")) + "\n"
        require(sha(composite.encode()) == catalog["summary"]["map_sha256"], "Map mismatch")
        names = set(docs)
        for digest, obj in objects.items():
            require(HEX.fullmatch(digest), "Unusable SHA-256")
            require(("member" in obj) != ("hub" in obj), "Ambiguous object")
            if "member" in obj:
                name = "sources/" + digest + ".data"
                require(obj["member"] == name, "Noncanonical member")
                data = z.read(name)
                check(data, digest, obj)
                embedded[digest] = data
                names.add(name)
        require(len(z.namelist()) == len(names) and set(z.namelist()) == names,
                "Unexpected, missing or duplicate ZIP member")
    return catalog, docs, embedded


def resolve_remote(pin):
    version, path = pin["revision"], pin["path"]
    require(re.fullmatch("[0-9a-f]{40}", version) and path_ok(path), "Bad immutable URL")
    return HUB + version + "/" + path


def cache_file(folder, digest, data):
    folder.mkdir(mode=0o700, parents=True, exist_ok=True)
    require(not folder.is_symlink(), "Cache must be a real directory")
    dest = folder / digest
    with tempfile.NamedTemporaryFile(dir=folder, delete=False) as writer:
        tmp = Path(writer.name)
        try:
            writer.write(data)
            writer.flush()
            os.fsync(writer.fileno())
            try:
                os.link(tmp, dest)
            except FileExistsError:
                require(read_file(dest, len(data)) == data, "Cache collision")
        finally:
            tmp.unlink(missing_ok=True)


def linked(digest, item, cache, fetch):
    if cache:
        require(not cache.is_symlink(), "Cache must be a real directory")
    target = cache / digest if cache else None
    if target and (target.is_symlink() or target.exists()):
        data = read_file(target, item["bytes"])
        check(data, digest, item)
        return data
    if not fetch:
        raise ValueError(f"Missing external source {digest}. Select --fetch or supply --cache.")
    with urllib.request.urlopen(resolve_remote(item["hub"]), timeout=90) as stream:
        data = stream.read(item["bytes"] + 1)
    check(data, digest, item)
    if cache:
        cache_file(cache, digest, data)
    return data


def select(docs, scope):
    mapping = docs["mapping.json"]
    if scope == "books":
        ref = docs["books.json"]
        names, objects = {}, {}
        for path, file in ref["sources"].items():
            digest = file["sha256"]
            require(path_ok(path) and HEX.fullmatch(digest), "Unsafe book path")
            names[path] = digest
            objects[digest] = dict(file, hub={"revision": ref["revision"], "path": file["path"]})
        return names, objects
    if scope == "all":
        return mapping["paths"], mapping["objects"]
    require(path_ok(scope), "Select a relative directory from the index")
    prefix = scope + "/"
    selection = {p[len(prefix):]: h for p, h in mapping["paths"].items() if p.startswith(prefix)}
    require(selection, f"Unknown or empty source directory {scope!r}")
    return selection, mapping["objects"]


def restore(dest, paths, contents):
    # Write only verified, inert, non-executable files in a newly created directory.
    require(not dest.is_symlink() and not dest.exists(), "Use a new destination")
    directory = dest.parent.resolve(strict=True) / dest.name
    directory.mkdir(mode=0o700)
    for name, digest in paths.items():
        require(path_ok(name), "Unsafe output path")
        target = directory / name
        target.parent.mkdir(parents=True, mode=0o700, exist_ok=True)
        require(target.parent.resolve() == target.parent, "Changed output directory")
        with target.open("xb") as stream:
            stream.write(contents[digest])
    for name, digest in paths.items():
        check_size = len(contents[digest])
        require(read_file(directory / name, check_size) == contents[digest], "Restore mismatch")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("action", choices=["list", "files", "audit", "verify", "restore"])
    parser.add_argument("scope", nargs="?", default="all",
                        help="all, books, or a path prefix such as assemblies/charter/tree")
    parser.add_argument("dest", nargs="?", type=Path)
    parser.add_argument("--cache", type=Path, help="directory of exact files named by SHA-256")
    parser.add_argument("--fetch", action="store_true", help="retrieve missing public dependencies")
    options = parser.parse_args()
    if (options.action == "restore") != (options.dest is not None):
        parser.error("Only restore takes a required destination after scope")
    if options.action in ("audit", "list") and options.scope != "all":
        parser.error("Use files, verify or restore with a scope")
    if options.action != "verify" and options.action != "restore" and (options.fetch or options.cache):
        parser.error("Only verify and restore load external content")
    if options.dest is not None and options.cache is not None:
        if options.cache.resolve().is_relative_to(options.dest.resolve()):
            parser.error("Keep the cache outside the destination")
    catalog, docs, embedded = load(ROOT)
    if options.action == "list":
        for key, row in catalog["assemblies"].items():
            print("assemblies/" + key + "/tree", row["kind"], row.get("version", "-"),
                  row["tree_files"], row["tree_sha256"])
        return
    if options.action == "audit":
        print(f"Checked catalog, path map and {len(embedded)} embedded objects. Links untested.")
        return
    names, objects = select(docs, options.scope)
    if options.action == "files":
        for name, digest in sorted(names.items()):
            row = objects[digest]
            ref = row.get("member") or resolve_remote(row["hub"])
            print(digest, row["bytes"], name, ref, sep="\t")
        return
    if options.dest is not None:
        require(not options.dest.exists() and not options.dest.is_symlink(), "Use a new destination")
    content = {}
    for digest in sorted(set(names.values())):
        if digest in embedded:
            content[digest] = embedded[digest]
        else:
            content[digest] = linked(digest, objects[digest], options.cache, options.fetch)
    if options.action == "restore":
        restore(options.dest, names, content)
    total = sum(len(content[h]) for h in names.values())
    print(f"Verified {len(names)} paths, {len(content)} distinct sources, {total} bytes.")
    if options.action == "restore":
        print(f"Read back every file under {options.dest}")


if __name__ == "__main__":
    try:
        main()
    except BrokenPipeError:
        sys.stdout.close()
    except (KeyError, OSError, ValueError, zipfile.BadZipFile) as exc:
        sys.exit(str(exc))
