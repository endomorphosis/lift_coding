#!/usr/bin/env python3
"""Validate, pack or expand an archived prefix of a local v1 registry."""

from __future__ import annotations

import argparse
import fcntl
import json
import os
import sys
from pathlib import Path

if __package__:
    from . import autoformalization_journal as journal
    from . import autoformalization_versions as av
else:
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    import autoformalization_journal as journal
    import autoformalization_versions as av


INTERVAL = 32
require = av.require


def _sync(directory):
    fd = os.open(directory, os.O_DIRECTORY | os.O_RDONLY)
    try:
        os.fsync(fd)
    finally:
        os.close(fd)


def _matches(path, expected):
    identity = av._identity(path)
    require(path.read_bytes() == expected and av._identity(path) == identity, f"drift at {path}")
    return identity


def _prior(store, through):
    """Prove strict ancestry without depending on an externally supplied timestamp."""
    cursor = store.snapshot()
    require(cursor["id"] and cursor["id"] != through, "choose a superseded snapshot")
    observed = cursor["id"]
    while cursor["previous"] != through:
        require(cursor["previous"], "journal prefix outside this registry")
        cursor = store.snapshot(cursor["previous"])
    return observed


def _plan(store, segments, through):
    """First replay every journal event and compare every live v1 object, including records."""
    av.require(store.objects.resolve() == store.objects, "indirect objects directory")
    directory = store.root / "packed-snapshots-v1"
    av.require(directory.resolve() == directory, "indirect delta directory")
    observed = _prior(store, journal._digest(through))
    count = 0
    anchor = None
    since = set()
    tasks = []

    def compare(obj):
        nonlocal count, anchor
        body = av.encode(obj)
        digest = av.sha(body)
        path = store.objects / digest
        if obj["type"] == "record":
            _matches(path, body)
            return digest
        number = count
        count += 1
        if number % INTERVAL == 0:
            _matches(path, body)
            anchor = digest
            since.clear()
            return digest
        since.update(obj["updated"])
        packed = directory / digest
        delta = av.encode(
            {
                "schema": "autoformalization-snapshot-delta/v1",
                "anchor": anchor,
                "fields": {k: v for k, v in obj.items() if k != "heads"},
                "changed": {k: obj["heads"][k] for k in since},
            }
        )
        has_delta = os.path.lexists(packed)
        if has_delta:
            _matches(packed, delta)
        original = _matches(path, body) if os.path.lexists(path) else None
        require(original or has_delta, f"missing snapshot {digest}")
        if len(delta) < len(body):
            tasks.append((digest, original, delta, len(body), has_delta))
        return digest

    for source, _ in segments:
        require(not Path(source).resolve().is_relative_to(store.root), "use an external journal")
    report = journal._chain(journal._load(segments), through, compare)
    return dict(report, observed=observed), tasks


def _apply(store, task, action):
    digest, old, data, size, exists = task
    path = store.objects / digest
    dest = store.root / "packed-snapshots-v1" / digest
    if action == "compact" and old is not None:
        if not exists:
            av.write(dest, data)
        _matches(dest, data)
        restored = store._unpack_snapshot(digest)
        require(len(restored) == size and _matches(path, restored) == old, "snapshot changed")
        require(path.stat().st_nlink == 1, "linked snapshot")
        require(store.current.read_bytes() != (digest + "\n").encode("ascii"), "current snapshot")
        path.unlink()
        _sync(store.objects)
    elif action == "expand" and old is None:
        _matches(dest, data)
        restored = store._unpack_snapshot(digest)
        av.write(path, restored)
        _matches(path, restored)
        # An existing reader may have observed the previous absence. Keep the delta.


def maintain(store, segments, through, action="inspect"):
    """A writer may advance CURRENT during this operation. Only old snapshots are repacked."""
    require(action in ("inspect", "compact", "expand"), "unknown action")
    segments = list(segments)
    require(segments, "expected at least one segment")
    directory = store.root / "packed-snapshots-v1"
    with (store.root / "packed-snapshots.lock").open("a+b") as handle:
        fcntl.flock(handle, fcntl.LOCK_EX)
        report, tasks = _plan(store, segments, through)
        pending = sum(old is not None for _, old, *_ in tasks)
        report.update(
            action=action,
            candidates=len(tasks),
            already_packed=len(tasks) - pending,
            raw_bytes=sum(n for _, _, _, n, _ in tasks),
            delta_bytes=sum(len(data) for _, _, data, _, _ in tasks),
        )
        if action == "inspect":
            return report
        if action == "compact":
            directory.mkdir(mode=0o700, exist_ok=True)
            require(directory.resolve() == directory, "indirect delta directory")
            _sync(store.root)
        for task in tasks:
            _apply(store, task, action)
        return dict(report, converted=pending if action == "compact" else len(tasks) - pending)


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("action", choices=("inspect", "compact", "expand"))
    parser.add_argument("--store", type=Path, required=True)
    parser.add_argument("--through", required=True, help="verified historical snapshot ID")
    parser.add_argument(
        "--segment", nargs=2, action="append", required=True, metavar=("FILE", "SHA256")
    )
    args = parser.parse_args(argv)
    try:
        require((args.store.expanduser() / "CURRENT").is_file(), "unknown registry")
        report = maintain(av.Versions(args.store), args.segment, args.through, args.action)
    except (OSError, KeyError, TypeError, ValueError, RecursionError, OverflowError) as exc:
        parser.error(str(exc))
    print(json.dumps(report, sort_keys=True))


if __name__ == "__main__":
    main()
