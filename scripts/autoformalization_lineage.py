#!/usr/bin/env python3
"""Compare committed names and follow exact versions, even when payloads are offline."""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

if __package__:
    from . import autoformalization_versions as av
else:
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    import autoformalization_versions as av


# Project only known scalar fields. Keep paths, machine identifiers and job logs local.
FIELDS = {
    "file": ("bytes", "sha256"),
    "directory": (),
    "git": ("commit",),
    "run": ("result_sha256", "closeout_sha256"),
    "hub": ("repo_type", "repo_id", "revision", "verified_bytes", "manifest_sha256", "sha256"),
}
TEMPLATE = Path(__file__).with_suffix(".html")
MARKER = b"<!--LINEAGE_DATA-->"


def _base(store, head, since):
    if since is None:
        return store.snapshot(head["previous"]) if head["previous"] else {"id": None, "heads": {}}
    cursor = head
    while cursor["id"] != since:
        av.require(cursor["previous"], "comparison snapshot is outside this history")
        cursor = store.snapshot(cursor["previous"])
    return cursor


def report(store, *, at=None, since=None):
    """Read one consistent snapshot. Return exact forward and reverse dependency edges."""
    head = store.snapshot(at)
    av.require(head["id"], "empty registry")
    old = _base(store, head, since)
    heads = head["heads"]
    added = sorted(heads.keys() - old["heads"].keys())
    updated = sorted(n for n in heads.keys() & old["heads"].keys() if heads[n] != old["heads"][n])
    records = {}
    pending = list(heads.items())
    while pending:
        name, ref = pending.pop()
        if ref in records:
            av.require(records[ref]["name"] == name, "conflicting record names")
            continue
        entry = store.version(name, ref)
        artifact = entry["artifact"]
        kind = artifact["kind"]
        fields = {k: artifact[k] for k in FIELDS[kind]}
        av.require(all(type(v) in (str, int) for v in fields.values()), "invalid artifact metadata")
        inputs = entry["inputs"]
        records[ref] = {
            "name": name,
            "agent": av.key(entry["agent"]),
            "artifact": {"kind": kind, **fields},
            "inputs": inputs,
            "earlier_inputs": sorted(n for n, v in inputs.items() if heads[n] != v),
            "previous": entry["previous"],
            "used_by": [],
        }
        pending.extend(inputs.items())
        if entry["previous"]:
            pending.append((name, entry["previous"]))
    for ref in sorted(records):
        for upstream in records[ref]["inputs"].values():
            records[upstream]["used_by"].append(ref)
    return {
        "schema": "autoformalization-lineage/v1",
        "snapshot": head["id"],
        "utc": head["utc"],
        "since": old["id"],
        "added": added,
        "updated": updated,
        "before": {n: old["heads"][n] for n in updated},
        "heads": heads,
        "records": records,
    }


def render(data):
    """Embed JSON as inert text. Never insert registry values as HTML markup."""
    template = TEMPLATE.read_bytes()
    av.require(template.count(MARKER) == 1, "invalid report template")
    text = av.encode(data).replace(b"<", b"\\u003c")
    return template.replace(MARKER, text)


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--store", type=Path, default=av.DEFAULT)
    parser.add_argument("--at", help="read a particular snapshot instead of the latest")
    parser.add_argument("--since", help="compare with this older snapshot instead of the previous one")
    parser.add_argument("--html", type=Path, help="write a new offline viewer instead of JSON")
    args = parser.parse_args(argv)
    try:
        output = report(av.Versions(args.store), at=args.at, since=args.since)
        if args.html:
            av.write(args.html, render(output))
        else:
            sys.stdout.buffer.write(av.encode(output))
    except (OSError, ValueError, KeyError, TypeError) as exc:
        parser.exit(1, f"lineage: {exc}\n")


if __name__ == "__main__":
    main()
