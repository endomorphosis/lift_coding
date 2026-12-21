#!/usr/bin/env python3
"""Lossless compact backups and incremental recovery of autoformalization Versions v1."""

from __future__ import annotations

import argparse
import fcntl
import json
import os
import sys
from datetime import datetime, timedelta
from pathlib import Path

if __package__:
    from . import autoformalization_versions as av
else:
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    import autoformalization_versions as av

SCHEMA = "autoformalization-journal/v1"
require = av.require


def _digest(value):
    require(isinstance(value, str) and av.HASH.fullmatch(value), "bad digest")
    return value


def _fields(value, names):
    require(type(value) is dict and value.keys() == set(names.split()), "wrong fields")


def _artifact(value):
    """Check the v1 descriptor without following locators on the recovery host."""
    require(type(value) is dict and value.get("kind") in av.KINDS, "artifact kind")
    kind = value["kind"]
    if kind == "git":
        _fields(value, "kind commit")
        require(isinstance(value["commit"], str) and av.OID.fullmatch(value["commit"]), "commit")
        return
    _fields(
        value,
        "kind path "
        + {
            "file": "sha256 bytes",
            "directory": "device inode",
            "run": "job closeout_sha256 result_sha256",
            "hub": "sha256 repo_type repo_id revision manifest_sha256 verified_bytes",
        }[kind],
    )
    path = value["path"]
    require(isinstance(path, str) and "\0" not in path and Path(path).is_absolute(), "bad locator")
    for k, v in value.items():
        if k.endswith("sha256"):
            _digest(v)
        elif k in ("device", "inode", "bytes", "verified_bytes"):
            require(type(v) is int and v >= 0, "bad count")
        else:
            require(isinstance(v, str) and v, "bad string")
    if kind == "hub":
        require(
            value["repo_type"] in ("model", "dataset")
            and av.key(value["repo_id"]).count("/") == 1
            and av.OID.fullmatch(value["revision"]),
            "bad hub identity",
        )


def _event(store, identity):
    """Only committed objects reachable by the chosen history may enter the journal."""
    snap = store._read(_digest(identity), "snapshot")
    changed = snap["updated"]
    require(
        type(changed) is list
        and changed
        and all(av.key(k) for k in changed)
        and changed == sorted(set(changed)),
        "invalid write set",
    )
    heads = snap["heads"]
    writes = {}
    common = None
    for name in changed:
        record = store._read(_digest(heads[name]), "record")
        ins = record["inputs"]
        require(type(ins) is dict and (common is None or ins == common), "inconsistent inputs")
        common = ins
        writes[name] = record["artifact"]
    # Replay below checks even fields omitted here, including unchanged head entries,
    # all previous pointers, record identities, input versions and the exact UTC string.
    return snap["previous"], {
        "snapshot": identity,
        "agent": snap["agent"],
        "utc": snap["utc"],
        "reads": sorted(common),
        "writes": writes,
    }


def _apply(event, parent, heads, persist):
    """Rebuild one exact multi-output commit. Reads see the pre-commit heads."""
    _fields(event, "snapshot agent utc reads writes")
    agent = av.key(event["agent"])
    when = event["utc"]
    require(
        isinstance(when, str) and datetime.fromisoformat(when).utcoffset() == timedelta(0),
        "bad UTC time",
    )
    reads = event["reads"]
    writes = event["writes"]
    require(
        type(reads) is list
        and all(av.key(k) in heads for k in reads)
        and reads == sorted(set(reads)),
        "missing or duplicate input",
    )
    require(type(writes) is dict and writes, "empty write set")
    inputs = {k: heads[k] for k in reads}
    changes = {}
    for name, artifact in writes.items():
        _artifact(artifact)
        record = {
            "schema": av.SCHEMA,
            "type": "record",
            "previous": heads.get(av.key(name)),
            "inputs": inputs,
            "name": name,
            "agent": agent,
            "artifact": artifact,
        }
        changes[name] = persist(record)
    heads.update(changes)
    snapshot = {
        "schema": av.SCHEMA,
        "type": "snapshot",
        "previous": parent,
        "heads": heads,
        "updated": sorted(changes),
        "agent": agent,
        "utc": when,
    }
    identity = persist(snapshot)
    require(identity == _digest(event["snapshot"]), "reconstructed snapshot differs")
    return identity


def _identify(obj):
    return av.sha(av.encode(obj))


def _replay(bundle, parent, heads, persist=_identify):
    _fields(bundle, "schema base head events")
    require(bundle["schema"] == SCHEMA and parent == bundle["base"], "wrong journal parent")
    require(type(bundle["events"]) is list and bundle["events"], "empty journal")
    for event in bundle["events"]:
        parent = _apply(event, parent, heads, persist)
    require(parent == _digest(bundle["head"]), "unexpected journal head")
    return parent


def _counts(bundle):
    return len(bundle["events"]), sum(len(event["writes"]) for event in bundle["events"])


def export(store, output, *, after=None, at=None):
    """Pin one tip. A concurrent publication cannot extend the selected range."""
    if after is not None:
        _digest(after)
    if at is None:
        at = store.current.read_text("ascii").removesuffix("\n")
    cursor = head = _digest(at)
    require(head != after, "no new snapshot")
    events = []
    while cursor != after:
        require(cursor is not None, "base is not an ancestor")
        cursor, event = _event(store, cursor)
        events.append(event)
    bundle = {"schema": SCHEMA, "base": after, "head": head, "events": events[::-1]}
    heads = {} if after is None else store._read(after, "snapshot")["heads"]
    _replay(bundle, after, heads)
    require(heads == store._read(head, "snapshot")["heads"], "head changed")
    data = av.encode(bundle)
    path = Path(output)
    require(not path.resolve().is_relative_to(store.root), "save outside the live registry")
    av.write(path, data)
    require(path.read_bytes() == data, "journal readback differs")
    snapshots, records = _counts(bundle)
    return dict(
        snapshot=head,
        base=after,
        heads=len(heads),
        snapshots=snapshots,
        records=records,
        sha256=av.sha(data),
        bytes=len(data),
    )


def _load(segments):
    for path, checksum in segments:
        data = Path(path).read_bytes()
        require(av.sha(data) == _digest(checksum), "journal checksum differs")
        bundle = av.parse(data)
        require(av.encode(bundle) == data, "noncanonical journal")
        yield bundle


def _chain(bundles, expected, persist=_identify):
    parent = None
    heads = {}
    snapshots = records = 0
    for bundle in bundles:
        parent = _replay(bundle, parent, heads, persist)
        s, r = _counts(bundle)
        snapshots += s
        records += r
    require(_digest(expected) == parent, "expected final snapshot missing")
    return dict(snapshot=parent, heads=len(heads), snapshots=snapshots, records=records)


def verify(segments, expected):
    """Replay the full ordered chain without creating a registry or opening a payload."""
    return _chain(_load(segments), expected)


def restore(destination, segments, expected):
    """Build v1 immutable objects in an unused store. Publish CURRENT exactly once."""
    bundles = list(_load(segments))
    proof = _chain(bundles, expected)
    store = av.Versions(destination)
    with (store.root / "writer.lock").open("a+b") as lock:
        fcntl.flock(lock, fcntl.LOCK_EX)
        require(not os.path.lexists(store.current), "restore requires an unused registry")
        require(proof == _chain(bundles, expected, store._save), "restore changed")
        av.write(store.current, (expected + "\n").encode())
    return proof


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest="action", required=True)
    command = commands.add_parser("export", help="export one full or incremental journal")
    command.add_argument("output", type=Path)
    command.add_argument("--store", type=Path, default=av.DEFAULT)
    command.add_argument("--after", help="exclusive ancestor snapshot, omit for full history")
    command.add_argument("--at", help="inclusive final snapshot, defaults to the current tip")
    for action in ("verify", "restore"):
        command = commands.add_parser(action)
        command.add_argument(
            "--segment", action="append", nargs=2, required=True, metavar=("FILE", "SHA256")
        )
        command.add_argument("--expect", required=True, help="independent final snapshot ID")
        if action == "restore":
            command.add_argument("--store", type=Path, required=True)
    args = parser.parse_args(argv)
    try:
        if args.action == "export":
            require((args.store.expanduser() / "objects").is_dir(), "missing store")
            proof = export(av.Versions(args.store), args.output, after=args.after, at=args.at)
        elif args.action == "verify":
            proof = verify(args.segment, args.expect)
        else:
            proof = restore(args.store, args.segment, args.expect)
    except (OSError, KeyError, ValueError, TypeError, RecursionError, OverflowError) as error:
        parser.error(str(error))
    print(json.dumps(proof, sort_keys=True))


if __name__ == "__main__":
    main()
