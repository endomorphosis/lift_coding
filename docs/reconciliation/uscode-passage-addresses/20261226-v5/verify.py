"""Match the IPFSLogic 0.33 source files to the public cache without executing them."""

import argparse
import hashlib
import json
from pathlib import Path
import stat

MANIFEST = "23fb55d5a9957fa2b9d6e320d01f78f02008948218785faa71fda45bfb3fee32"


def require(test, reason):
    if not test:
        raise ValueError(reason)


def sha(data):
    return hashlib.sha256(data).hexdigest()


def read(path, size):
    require(path.resolve(strict=True) == path.absolute(), f"indirect path {path}")
    start = path.stat()
    require(stat.S_ISREG(start.st_mode) and start.st_size == size, f"file or size {path}")
    with path.open("rb") as stream:
        data = stream.read(size + 1)
    end = path.stat()
    require(len(data) == size and (start.st_ino, start.st_dev, start.st_ctime_ns)
            == (end.st_ino, end.st_dev, end.st_ctime_ns), f"file changed {path}")
    return data


def match(path, info):
    data = read(path, info["bytes"])
    oid = hashlib.sha1(f"blob {len(data)}\0".encode() + data, usedforsecurity=False).hexdigest()
    require(sha(data) == info["sha256"] and oid == info["git_blob"], f"file content {path}")
    return data


def verify(folder, *, datasets=None, lift=None, hub=None):
    manifest_path = folder / "sources.json"
    size = manifest_path.stat().st_size
    require(0 < size < 500_000, "manifest size")
    raw = read(manifest_path, size)
    require(sha(raw) == MANIFEST, "manifest digest")
    manifest = json.loads(raw)
    sources = manifest["sources"]
    require(len(sources) == 598 and manifest["version"] == "0.33.0", "source set")
    require((datasets is None) == (lift is None) == (hub is None), "supply all three roots together")
    local = {name: rec for name, rec in sources.items() if rec["side"] == "supplement"}
    require(set(local) == {"ProofList.lean", "RuleChecks.lean"}, "supplement")
    generated = folder / "generated"
    require({p.name for p in generated.iterdir()} == set(local), "generated directory")
    queries = set()
    totals = {}
    for name, info in local.items():
        data = match(folder / info["path"], info)
        lines = data.decode("utf-8").splitlines()
        names = [line[14:] for line in lines if line.startswith("#print axioms ")]
        obs = manifest["observations"][name]
        require(len(names) == len(set(names)) == obs["queries"] and not queries.intersection(names),
                "query names")
        expected = "".join(f"'{n}' does not depend on any axioms\n" for n in names).encode()
        require(sha(expected) == obs["output_sha256"], "recorded output hash")
        queries.update(names)
        totals[name] = len(names)
    require(totals == {"ProofList.lean": 4106, "RuleChecks.lean": 1909}, "query counts")
    pairs = 0
    matched_bytes = 0
    if hub is not None:
        index = hub / "index.json"
        n = index.stat().st_size
        require(0 < n < 2_000_000, "index size")
        body = read(index, n)
        require(sha(body) == manifest["hub"]["index_sha256"], "Hub index digest")
        inventory = json.loads(body)["files"]
        expected = {k for k in inventory if k.endswith(".lean") or k in ("lean-toolchain", "lakefile.toml")}
        require(expected == set(sources), "missing or unaccounted source")
        roots = {"library": datasets, "earlier": lift, "supplement": folder}
        for name, rec in sources.items():
            row = inventory[name]
            require(row["path"] == name and row["stored_sha256"] == row["sha256"] == rec["sha256"]
                    and row["stored_bytes"] == row["bytes"] == rec["bytes"], "Hub metadata")
            a = match(roots[rec["side"]] / rec["path"], rec)
            b = match(hub / name, rec)
            require(a == b, f"copies differ {name}")
            pairs += 1
            matched_bytes += len(a)
    return dict(generated_files=2, queries=len(queries), matched_pairs=pairs,
                bytes_per_side=matched_bytes, compiled_now=False, legal_approval=False)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--datasets", type=Path, help="root of the pinned Datasets checkout")
    parser.add_argument("--lift", type=Path, help="Lift root containing the earlier refusal programs")
    parser.add_argument("--hub", type=Path, help="pinned Publicus directory containing index.json")
    args = parser.parse_args()
    print(json.dumps(verify(Path(__file__).absolute().parent, **vars(args)), sort_keys=True))


if __name__ == "__main__":
    main()
