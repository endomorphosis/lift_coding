#!/usr/bin/env python3
"""Trace just the dependencies used by selected results, including older input revisions."""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

if __package__:
    from . import autoformalization_lineage as lineage
else:
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    import autoformalization_lineage as lineage

av = lineage.av
SCHEMA = "autoformalization-provenance/v1"


def _public(artifact):
    """Only scalar fields with a known public representation may leave the local store."""
    kind = artifact["kind"]
    fields = {key: artifact[key] for key in lineage.FIELDS[kind]}
    for key, value in fields.items():
        if key in ("bytes", "verified_bytes"):
            valid = type(value) is int and value >= 0
        elif key in ("commit", "revision"):
            valid = isinstance(value, str) and av.OID.fullmatch(value)
        elif key == "repo_id":
            valid = av.key(value).count("/") == 1
        elif key == "repo_type":
            valid = value in ("dataset", "model")
        else:
            valid = key.endswith("sha256") and isinstance(value, str) and av.HASH.fullmatch(value)
        av.require(valid, f"invalid public field {kind}.{key}")
    return {"kind": kind, **fields}


def provenance(store, targets, *, at=None, check=False, require_current=False):
    """Resolve one snapshot once. Retain multiple versions of a name when paths diverge."""
    names = sorted(av.key(name) for name in targets)
    av.require(names and len(names) == len(set(names)), "empty or repeated target")
    snapshot = store.snapshot(at)
    heads = snapshot["heads"]
    roots = {name: heads[name] for name in names}
    pending = list(roots.items())
    nodes = {}
    newer = {}
    while pending:
        name, ref = pending.pop()
        if ref in nodes:
            av.require(nodes[ref]["name"] == name, "conflicting input name")
            continue
        row = store.version(name, ref)
        if check:
            av.check_artifact(row["artifact"])
        if heads[name] != ref:
            newer[name] = heads[name]
        nodes[ref] = {
            "name": name,
            "artifact": _public(row["artifact"]),
            "inputs": row["inputs"],
        }
        pending.extend(row["inputs"].items())
    if require_current and newer:
        raise av.Conflict("earlier inputs: " + ", ".join(sorted(newer)))
    return {
        "schema": SCHEMA,
        "snapshot": snapshot["id"],
        "targets": roots,
        "newer_at_snapshot": newer,
        "records": nodes,
    }


def verify(store, data, digest, *, check=False):
    """Rebuild from the indicated historical snapshot and require exact equality."""
    av.require(av.sha(data) == digest, "provenance digest differs")
    source = av.parse(data)
    av.require(source["schema"] == SCHEMA, "wrong provenance schema")
    at = source["snapshot"]
    av.require(isinstance(at, str) and av.HASH.fullmatch(at), "missing snapshot")
    expected = provenance(store, source["targets"], at=at, check=check)
    av.require(data == av.encode(expected), "differs from committed dependencies")
    return expected


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("targets", nargs="*", help="shared names to trace together")
    parser.add_argument("--at", help="select one earlier snapshot")
    parser.add_argument("--store", type=Path, default=av.DEFAULT)
    parser.add_argument("--out", type=Path, help="write a new file and print its digest")
    parser.add_argument("--check", action="store_true", help="recheck referenced local artifacts")
    parser.add_argument(
        "--require-current", action="store_true", help="refuse any earlier transitive input"
    )
    parser.add_argument("--verify", type=Path, help="compare a saved file to its pinned snapshot")
    parser.add_argument("--sha256", help="expected digest of the saved file")
    args = parser.parse_args(argv)
    if (args.verify is None) != (args.sha256 is None):
        parser.error("--verify and --sha256 must be used together")
    if args.verify and (args.at is not None or args.targets or args.require_current or args.out):
        parser.error("--verify uses the targets and snapshot already recorded in the file")
    try:
        store = av.Versions(args.store)
        if args.verify:
            result = verify(store, args.verify.read_bytes(), args.sha256, check=args.check)
            print(result["snapshot"])
            return
        view = provenance(
            store,
            args.targets,
            at=args.at,
            check=args.check,
            require_current=args.require_current,
        )
        data = av.encode(view)
        if args.out:
            av.write(args.out, data)
            print(av.sha(data))
        else:
            sys.stdout.buffer.write(data)
    except (OSError, ValueError, KeyError, TypeError) as exc:
        parser.exit(1, f"provenance: {exc}\n")


if __name__ == "__main__":
    main()
