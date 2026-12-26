"""Check and search the U.S. Code and Constitution draft directory without network access."""

import argparse
import hashlib
import io
import json
import lzma
from pathlib import Path
import sys
from urllib.parse import quote
import zipfile

HERE = Path(__file__).resolve().parent
LINKS = "264851b0fc6a8c6364c39445d9abfd76b08318283019a5239cd384835918ed79"


def require(condition, message):
    if not condition:
        raise ValueError(message)


def read_exact(name, length, digest):
    with (HERE / name).open("rb") as stream:
        raw = stream.read(length + 1)
    check(raw, {"bytes": length, "sha256": digest}, name)
    return raw


def check(data, meta, name):
    require(len(data) == meta["bytes"] and hashlib.sha256(data).hexdigest() == meta["sha256"],
            f"{name} does not match this edition")


def load():
    index = json.loads(read_exact("draft-links.json", 1297887, LINKS))
    spec = index["file_map"]
    packed = read_exact("lean-paths.json.xz", spec["bytes"], spec["sha256"])
    xz = lzma.LZMADecompressor(format=lzma.FORMAT_XZ, memlimit=64 << 20)
    data = xz.decompress(packed, max_length=spec["expanded"]["bytes"] + 1)
    require(xz.eof and not xz.unused_data, "unexpected XZ stream")
    check(data, spec["expanded"], "expanded file map")
    paths = json.loads(data)
    search = index["version_search"]
    expected = search["archive"]
    bundle = read_exact("lean-draft-locator.zip", expected["bytes"], expected["sha256"])
    with zipfile.ZipFile(io.BytesIO(bundle)) as z:
        require(sorted(z.namelist()) == sorted(search["files"]), "unexpected search bundle")
        for key, meta in search["files"].items():
            require(z.getinfo(key).file_size == meta["bytes"], "inconsistent member size")
            raw = z.read(key)
            check(raw, meta, key)
            if key == "versions.json":
                versions = json.loads(raw)
    require(paths["schema"] == spec["schema"] and
            paths["checkout"]["lift_revision"] == index["checked_lift_main"], "mixed editions")
    require(len(versions["matched"]) == search["versions"] and
            versions["main"] == search["through"], "history snapshot changed")
    require(sum(1 for row in versions["matched"].values() if row.get("in_snapshot"))
            == search["present_at_cut"], "history version count mismatch")
    return index, paths, versions


def github(repo, commit, path):
    return f"https://raw.githubusercontent.com/{repo}/{commit}/{quote(path)}"


def hub(repo, kind, revision, path):
    prefix = "datasets/" if kind == "dataset" else ""
    return f"https://huggingface.co/{prefix}{repo}/resolve/{revision}/{quote(path)}"


def hub_file(maps, where, path):
    source = maps["publicus"][where]
    url = hub(source["repo_id"], source["repo_type"], source["revision"], path)
    value = {"url": url}
    row = source["paths"][path]
    if "gzip" in row:
        value["gzip"] = row["gzip"]
    return value


def index_by_id(index, kind, name):
    if name in index["associated_archives"]:
        r = index["associated_archives"][name]
        return r["outer"][kind]
    group = next(g for g in index["collections"] if g["id"] == name)
    v = group["huggingface_files"][kind]
    return {"bytes": v["bytes"], "sha256": v["sha256"]}


def git_location(index, maps, row):
    source = maps["github"][row["source"]]
    repo, rev = source["repository"], source["commit"]
    if "part" not in row:
        return {"url": github(repo, rev, row["path"])}
    folder = source["path"] + "/"
    part = row["part"]
    return {
        "url": github(repo, rev, folder + part),
        "archive": index_by_id(index, part, "source-history"),
        "record": row["path"],
        "member": row["sha256"],
        "reader": github(repo, rev, folder + source["reader"]),
        "index": github(repo, rev, folder + "index.json.xz"),
        "index_sha256": source["index_sha256"],
    }


def hub_location(index, maps, row):
    key = row["source"]
    if key in maps["publicus"]:
        return hub_file(maps, key, row["path"])
    ref = maps["checkout"]["collections"][key]
    part = row.get("part", row["path"])
    value = {
        "url": hub(index["dataset"], "dataset", ref["revision"], ref["path"] + "/" + part),
        "archive": index_by_id(index, part, key),
    }
    if "member" in row:
        value["member"] = row["member"]
    else:
        value.update(record=row["path"], member=row["sha256"], guide=ref["url"])
    return value


def results(index, maps, versions, opts):
    partial = opts.find.casefold() if opts.find is not None else None

    def match(path, row):
        if opts.exact is not None:
            return path == opts.exact
        if opts.sha256 is not None:
            return row["sha256"] == opts.sha256.lower()
        return partial in path.casefold()

    if opts.start in ("any", "checkout"):
        for name, repo in maps["checkout"]["repositories"].items():
            for path, row in repo["paths"].items():
                if match(path, row):
                    git = {"url": github(repo["repository"], repo["commit"], path)}
                    if "github_gzip" in row:
                        git["gzip"] = row["github_gzip"]
                    yield dict(start="checkout", repository=name, path=path, bytes=row["bytes"],
                               sha256=row["sha256"], github=git, huggingface=hub_location(index, maps, row))
    for kind, repo in maps["publicus"].items():
        if opts.start not in ("any", kind):
            continue
        for path, row in repo["paths"].items():
            if match(path, row):
                yield dict(start=kind, repository=repo["repo_id"], path=path, bytes=row["bytes"],
                           sha256=row["sha256"], github=git_location(index, maps, row),
                           huggingface=hub_file(maps, kind, path))
    if opts.start in ("any", "history"):
        for row in versions["matched"].values():
            for file in row["github"]:
                if match(file["path"], row):
                    source = {"url": row["hub_url"]}
                    if row["member"] is not None:
                        source.update(member=row["member"], archive={"bytes": row["container_bytes"],
                                      "sha256": row["container_sha256"]})
                    yield dict(start="history", repository=versions["git_repo"], path=file["path"],
                               bytes=row["bytes"], sha256=row["sha256"], in_snapshot=bool(row.get("in_snapshot")),
                               snapshot_paths=row.get("in_snapshot", []),
                               github={"url": file["raw"]}, huggingface=source)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    query = parser.add_mutually_exclusive_group()
    query.add_argument("--find", help="case-insensitive substring in a source path")
    query.add_argument("--exact", help="one complete, case-sensitive repository-relative path")
    query.add_argument("--sha256", help="digest of an expanded Lean source")
    query.add_argument("--collections", action="store_true", help="list paired draft and recovery collections")
    parser.add_argument("--start", choices=("any", "checkout", "datasets", "models", "history"), default="any")
    parser.add_argument("--limit", type=int, default=10, help="page size, 1 to 1000")
    parser.add_argument("--offset", type=int, default=0, help="number of matching paths to skip")
    opts = parser.parse_args()
    if not 1 <= opts.limit <= 1000 or opts.offset < 0:
        parser.error("invalid page bounds")
    if opts.sha256 is not None and (len(opts.sha256) != 64 or
                                   any(c not in "0123456789abcdef" for c in opts.sha256.lower())):
        parser.error("expected 64 hexadecimal characters")
    if opts.find == "" or opts.exact == "":
        parser.error("a path or search term must be nonempty")
    index, maps, versions = load()
    scope = "Drafts and controls only. No legal, proof, dataset or training approval."
    if opts.collections:
        rows = [dict(id=g["id"], name=g["title"], github=g["github"]["url"],
                     huggingface=g["huggingface"]["url"], scope=g["scope"]) for g in index["collections"]]
        rows.extend(dict(id=k, github=r["github_root"], huggingface=r["huggingface_root"], scope=r["scope"])
                    for k, r in index["associated_archives"].items())
        answer = {"collections": rows}
    elif any(x is not None for x in (opts.sha256, opts.find, opts.exact)):
        rows = []
        total = 0
        for entry in results(index, maps, versions, opts):
            if opts.offset <= total < opts.offset + opts.limit:
                rows.append(entry)
            total += 1
        answer = dict(matches=total, offset=opts.offset, results=rows)
    else:
        answer = dict(verified_local_indexes=True, pairs=index["paired_collections"],
                      associated_archives=len(index["associated_archives"]),
                      github_paths=maps["checkout"]["github_paths"], hub_paths=maps["public_paths"],
                      versions=len(versions["matched"]))
    print(json.dumps(dict(answer, scope=scope), indent=2, sort_keys=True))
    return 1 if answer.get("matches") == 0 else 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except (ValueError, OSError, lzma.LZMAError, zipfile.BadZipFile) as exc:
        sys.exit(f"Cannot check the local release. {exc}")
