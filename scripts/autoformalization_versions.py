#!/usr/bin/env python3
"""Pin inputs, record immutable results and advance named versions across local worktrees.

The store contains references, never model weights or credentials. No shell, network,
scheduler, or model is invoked. See docs/autoformalization-versions.md.
"""

from __future__ import annotations

import argparse
import fcntl
import hashlib
import json
import os
import re
import stat
import sys
import tempfile
from datetime import UTC, datetime
from pathlib import Path

SCHEMA = "autoformalization-versions/v1"
DEFAULT = Path.home() / ".local/state/lift-coding/autoformalization-versions"
NAME = re.compile(r"[A-Za-z0-9][A-Za-z0-9._-]*(?:/[A-Za-z0-9][A-Za-z0-9._-]*)*")
HASH = re.compile(r"[a-f0-9]{64}")
OID = re.compile(r"[a-f0-9]{40}")
KINDS = ("file", "directory", "run", "hub", "git")


class Conflict(ValueError):
    """Another agent changed a declared input or output."""


def require(ok, message):
    if not ok:
        raise ValueError(message)


def key(text):
    require(
        isinstance(text, str) and len(text) <= 240 and NAME.fullmatch(text),
        f"invalid name {text!r}",
    )
    return text


def encode(value):
    return (
        json.dumps(value, sort_keys=True, separators=(",", ":"), allow_nan=False) + "\n"
    ).encode()


def sha(data):
    return hashlib.sha256(data).hexdigest()


def parse(data):
    def unique(pairs):
        obj = dict(pairs)
        require(len(obj) == len(pairs), "duplicate JSON field")
        return obj

    def invalid(_):
        raise ValueError("non-finite JSON number")

    value = json.loads(data, object_pairs_hook=unique, parse_constant=invalid)
    require(isinstance(value, dict), "expected a JSON object")
    return value


def write(path, data, *, replace=False):
    """Sync bytes before publishing. Only the current snapshot pointer is replaced."""
    path = Path(path)
    fd, tmp = tempfile.mkstemp(prefix=".pending-", dir=path.parent)
    try:
        with os.fdopen(fd, "wb") as out:
            out.write(data)
            out.flush()
            os.fsync(out.fileno())
        if replace:
            os.replace(tmp, path)
        else:
            os.link(tmp, path)
        dfd = os.open(path.parent, os.O_DIRECTORY | os.O_RDONLY)
        try:
            os.fsync(dfd)
        finally:
            os.close(dfd)
    finally:
        Path(tmp).unlink(missing_ok=True)


def _identity(path):
    st = path.stat(follow_symlinks=False)
    require(stat.S_ISREG(st.st_mode), f"expected regular file {path}")
    return st.st_dev, st.st_ino, st.st_size, st.st_mtime_ns, st.st_ctime_ns


def _document(path):
    before = _identity(path)
    data = path.read_bytes()
    require(before == _identity(path) and len(data) == before[2], f"changing document {path}")
    return parse(data), sha(data)


def _run(path):
    close = path / "closeout.json"
    report = path / "results/result.json"
    c, close_hash = _document(close)
    r, result_hash = _document(report)
    lease = c["reservation"]
    require(
        c["success"] is c["source_unchanged"] is True
        and type(c["child_returncode"]) is int
        and c["child_returncode"] == 0
        and not c.get("error")
        and lease["status"] == "released"
        and lease["resource_lease"]["released"] is True
        and not lease["cleanup_error"]
        and lease["record"]["attempt_exceeded_reservation"] is False
        and c.get("lean_workspace_empty", True) is True
        and c["result_sha256"] == result_hash
        and c["job"] == r["job"]
        and r["network_guard"]["socket_denial_verified"] is True
        and _document(close)[1] == close_hash,
        f"incomplete local run {path}",
    )
    if "rc" in r or "broken" in r:
        require(
            type(r["rc"]) is int
            and r["rc"] == 0
            and type(r["count"]) is int
            and r["count"] > 0
            and len(set(r["roster"])) == r["count"] == len(r["roster"])
            and encode(r["broken"]) == encode(dict(failure=0, error=0, skipped=0))
            and _file(path / "results/report.xml")["sha256"] == r["report"],
            "failed test run",
        )
    return {"job": c["job"], "closeout_sha256": close_hash, "result_sha256": result_hash}


def _hub(path):
    receipt, digest = _document(path)
    files = receipt["files"]
    require(
        receipt["anonymous_verification"] is True
        and receipt["repo_type"] in ("model", "dataset")
        and key(receipt["repo_id"]).count("/") == 1
        and OID.fullmatch(receipt["revision"])
        and HASH.fullmatch(receipt["manifest_sha256"])
        and type(files) is list
        and files
        and len({f["path"] for f in files}) == len(files)
        and all(
            f["anonymous_bytes_verified"] is True
            and HASH.fullmatch(f["sha256"])
            and type(f["bytes"]) is int
            and f["bytes"] >= 0
            for f in files
        )
        and type(receipt["verified_bytes"]) is int
        and sum(f["bytes"] for f in files) == receipt["verified_bytes"],
        "incomplete Hub readback",
    )
    fields = ("repo_type", "repo_id", "revision", "manifest_sha256", "verified_bytes")
    return {"sha256": digest, **{k: receipt[k] for k in fields}}


def _file(path):
    before = _identity(path)
    with path.open("rb") as stream:
        digest = hashlib.file_digest(stream, "sha256").hexdigest()
    require(before == _identity(path), f"changing file {path}")
    return {"bytes": before[2], "sha256": digest}


def describe(kind, value):
    """Capture a stable local identity. Directory and Git entries are locators only."""
    require(kind in KINDS, "unknown artifact kind")
    if kind == "git":
        require(isinstance(value, str) and OID.fullmatch(value), "expected full Git commit ID")
        return {"kind": kind, "commit": value}
    path = Path(value).expanduser().resolve(strict=True)
    if kind == "directory":
        require(path.is_dir(), f"missing directory {path}")
        info = {"device": path.stat().st_dev, "inode": path.stat().st_ino}
    else:
        info = {"file": _file, "run": _run, "hub": _hub}[kind](path)
    return {"kind": kind, "path": str(path), **info}


def check_artifact(artifact):
    actual = describe(artifact["kind"], artifact.get("path", artifact.get("commit")))
    require(encode(actual) == encode(artifact), f"artifact drift {actual.get('path', 'commit')}")


class Versions:
    """Immutable objects plus one atomic pointer. No lock is held during training."""

    def __init__(self, root=DEFAULT):
        self.root = Path(root).expanduser().resolve()
        self.objects = self.root / "objects"
        self.current = self.root / "CURRENT"
        self.objects.mkdir(parents=True, mode=0o700, exist_ok=True)

    def _save(self, obj):
        data = encode(obj)
        identity = sha(data)
        path = self.objects / identity
        if path.exists():
            require(path.read_bytes() == data, f"object damaged {identity}")
        else:
            write(path, data)
        return identity

    def _unpack_snapshot(self, identity):
        """Read one delta and its ordinary, uncompressed v1 anchor. Never follow chains."""
        require(isinstance(identity, str) and HASH.fullmatch(identity), "invalid version ID")
        root = self.root / "packed-snapshots-v1"
        path = root / identity
        require(root.resolve() == root and not path.is_symlink(), "indirect snapshot delta")
        _identity(path)
        data = path.read_bytes()
        part = parse(data)
        require(
            part.keys() == {"anchor", "fields", "changed", "schema"}
            and part["schema"] == "autoformalization-snapshot-delta/v1"
            and encode(part) == data,
            "invalid snapshot delta",
        )
        base = part["anchor"]
        require(
            isinstance(base, str) and HASH.fullmatch(base) and base != identity, "invalid anchor"
        )
        anchor = self.objects / base
        _identity(anchor)
        data = anchor.read_bytes()
        require(sha(data) == base, "snapshot anchor damaged")
        old = parse(data)
        require(
            old["schema"] == SCHEMA and old["type"] == "snapshot" and type(old["heads"]) is dict,
            "invalid anchor type",
        )
        fields = part["fields"]
        changed = part["changed"]
        require(
            type(fields) is dict
            and fields.keys() == old.keys() - {"heads"}
            and fields["schema"] == SCHEMA
            and fields["type"] == "snapshot"
            and type(changed) is dict
            and all(old["heads"].get(n) != v for n, v in changed.items()),
            "invalid snapshot patch",
        )
        old["heads"].update(changed)
        original = encode(dict(fields, heads=old["heads"]))
        require(sha(original) == identity, f"damaged packed snapshot {identity}")
        return original

    def _read(self, identity, kind):
        require(isinstance(identity, str) and HASH.fullmatch(identity), "invalid version ID")
        path = self.objects / identity
        try:
            data = path.read_bytes()
        except FileNotFoundError:
            if kind != "snapshot" or path.is_symlink():
                raise
            data = self._unpack_snapshot(identity)
        require(sha(data) == identity, f"object damaged {identity}")
        obj = parse(data)
        require(obj["schema"] == SCHEMA and obj["type"] == kind, "wrong object type")
        return obj

    def snapshot(self, at=None):
        """Resolve all current names in one read, or open an exact older snapshot."""
        if at is None:
            try:
                at = self.current.read_text("ascii").removesuffix("\n")
            except FileNotFoundError:
                return {"id": None, "heads": {}}
        return {"id": at, **self._read(at, "snapshot")}

    def version(self, name, version):
        record = self._read(version, "record")
        require(record["name"] == key(name), "version belongs to a different name")
        return {"id": version, **record}

    def resolve(self, name, *, snapshot=None, check=True):
        heads = (snapshot if snapshot is not None else self.snapshot())["heads"]
        if key(name) not in heads:
            raise KeyError(f"unregistered name {name}")
        record = self.version(name, heads[name])
        if check:
            check_artifact(record["artifact"])
        return record

    def history(self, name, *, at=None):
        version = self.snapshot(at)["heads"][key(name)]
        while version:
            record = self.version(name, version)
            yield record
            version = record["previous"]

    def ticket(self, inputs, outputs, *, agent):
        """Capture the exact read and write sets for a compare-and-swap publication."""
        ins = sorted(map(key, inputs))
        outs = sorted(map(key, outputs))
        require(
            ins + outs and len(set(ins)) == len(ins) and len(set(outs)) == len(outs),
            "empty or duplicate name",
        )
        snap = self.snapshot()
        for name in ins:
            self.resolve(name, snapshot=snap)
        body = {
            "schema": SCHEMA,
            "type": "ticket",
            "agent": key(agent),
            "base": snap["id"],
            "inputs": {n: snap["heads"][n] for n in ins},
            "outputs": {n: snap["heads"].get(n) for n in outs},
        }
        return {**body, "sha256": sha(encode(body))}

    def _validate(self, ticket):
        body = {k: v for k, v in ticket.items() if k != "sha256"}
        require(ticket.get("sha256") == sha(encode(body)), "ticket changed")
        require(ticket["type"] == "ticket" and ticket["schema"] == SCHEMA, "wrong ticket schema")
        key(ticket["agent"])
        inputs, outputs = ticket["inputs"], ticket["outputs"]
        require(
            type(inputs) is dict
            and type(outputs) is dict
            and all(inputs[n] == outputs[n] for n in inputs.keys() & outputs.keys()),
            "invalid read and write sets",
        )
        old = self.snapshot(ticket["base"])["heads"] if ticket["base"] is not None else {}
        for name, digest in (inputs | outputs).items():
            require(
                old.get(key(name)) == digest and (name in outputs or name in old),
                f"ticket differs from its snapshot for {name}",
            )

    def pinned(self, ticket):
        self._validate(ticket)
        records = {name: self.version(name, digest) for name, digest in ticket["inputs"].items()}
        for rec in records.values():
            check_artifact(rec["artifact"])
        return records

    def publish(self, ticket, artifacts):
        """Advance just the output names. Exact retries return their original version IDs."""
        self.pinned(ticket)
        ins, outs = ticket["inputs"], ticket["outputs"]
        require(artifacts and set(artifacts) == set(outs), "outputs differ from ticket")
        for art in artifacts.values():
            check_artifact(art)
        with (self.root / "writer.lock").open("a+b") as lock:
            fcntl.flock(lock, fcntl.LOCK_EX)
            old = self.snapshot()
            heads = old["heads"].copy()
            wanted = {
                name: {
                    "schema": SCHEMA,
                    "type": "record",
                    "name": name,
                    "previous": outs[name],
                    "inputs": ins,
                    "agent": ticket["agent"],
                    "artifact": art,
                }
                for name, art in artifacts.items()
            }
            revisions = {n: sha(encode(obj)) for n, obj in wanted.items()}
            if all(heads.get(n) == h for n, h in revisions.items()):
                for n, h in revisions.items():
                    self.version(n, h)
                return revisions
            stale = [n for n, h in (ins | outs).items() if heads.get(n) != h]
            if stale:
                raise Conflict("versions advanced: " + ", ".join(sorted(stale)))
            for name, obj in wanted.items():
                heads[name] = self._save(obj)
            new = {
                "schema": SCHEMA,
                "type": "snapshot",
                "previous": old["id"],
                "heads": heads,
                "updated": sorted(artifacts),
                "agent": ticket["agent"],
                "utc": datetime.now(UTC).isoformat(),
            }
            identity = self._save(new)
            write(self.current, (identity + "\n").encode(), replace=True)
            return revisions

    def trace(self, name, *, snapshot=None, check=False):
        """Traverse exact input versions. Distinguish superseded inputs from damaged files."""
        snap = snapshot if snapshot is not None else self.snapshot()
        pending = [(name, snap["heads"][key(name)])]
        nodes = {}
        while pending:
            alias, identity = pending.pop()
            if identity in nodes:
                continue
            rec = self.version(alias, identity)
            if check:
                check_artifact(rec["artifact"])
            nodes[identity] = {**rec, "current": snap["heads"].get(alias) == identity}
            pending.extend(rec["inputs"].items())
        return nodes

    def _reachable(self, head, read):
        """Walk committed metadata only. Interrupted pre-publication writes are invisible."""
        pending = [(head, "snapshot")]
        objects = {}
        while pending:
            identity, kind = pending.pop()
            if identity in objects:
                require(objects[identity]["type"] == kind, "inconsistent object type")
                continue
            obj = read(identity, kind)
            require(
                obj["schema"] == SCHEMA and obj["type"] == kind and sha(encode(obj)) == identity,
                "invalid backup object",
            )
            objects[identity] = obj
            if obj["previous"]:
                pending.append((obj["previous"], kind))
            refs = obj["heads"] if kind == "snapshot" else obj["inputs"]
            pending.extend((ref, "record") for ref in refs.values())
        return objects

    def backup(self, path):
        """Write a private, portable metadata backup pinned to one snapshot."""
        head = self.snapshot()["id"]
        require(head, "empty registry")
        data = encode({"head": head, "objects": self._reachable(head, self._read)})
        write(path, data)
        return {"snapshot": head, "sha256": sha(data), "bytes": len(data)}

    def restore(self, path, expected_sha256):
        """Restore verified history to a fresh store only. No artifact payloads are copied."""
        data = Path(path).read_bytes()
        require(sha(data) == expected_sha256, "backup checksum differs")
        bundle = parse(data)
        head = bundle["head"]
        objects = self._reachable(head, lambda ref, _: bundle["objects"][ref])
        require(len(objects) == len(bundle["objects"]), "unreachable backup object")
        with (self.root / "writer.lock").open("a+b") as lock:
            fcntl.flock(lock, fcntl.LOCK_EX)
            require(not self.current.exists(), "restore requires an unused registry")
            for digest, obj in objects.items():
                require(self._save(obj) == digest, "backup object changed")
            write(self.current, (head + "\n").encode())
        return {"snapshot": head, "objects": len(objects)}


def assignments(args):
    result = {}
    for kind in KINDS:
        for text in getattr(args, kind):
            name, sep, path = text.partition("=")
            require(
                sep and path and key(name) not in result, f"expected unique NAME=VALUE for {kind}"
            )
            result[name] = describe(kind, path)
    return result


def parser():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--store", default=DEFAULT, type=Path, help="shared local directory")
    sub = p.add_subparsers(dest="command", required=True)
    sub.add_parser("backup", help="save a private copy of the metadata history").add_argument(
        "file", type=Path
    )
    restore = sub.add_parser("restore", help="verify and load a backup into a fresh store")
    restore.add_argument("file", type=Path)
    restore.add_argument("--sha256", required=True)
    ls = sub.add_parser("list", help="show the current names and snapshot ID")
    ls.add_argument("prefix", nargs="?", default="")
    show = sub.add_parser("get", help="resolve a name, verify identity, return its record")
    show.add_argument("name")
    show.add_argument(
        "--field", help="print one artifact field, such as path, commit, revision or sha256"
    )
    show.add_argument("--ticket", type=Path, help="use only declared pinned inputs")
    trace = sub.add_parser("trace", help="follow exact inputs and identify superseded dependencies")
    trace.add_argument("name")
    trace.add_argument("--check", action="store_true", help="rehash the dependency files")
    history = sub.add_parser("history", help="show prior versions, newest first")
    history.add_argument("name")
    verify = sub.add_parser("verify", help="check stored artifacts, optionally by prefix")
    verify.add_argument("prefix", nargs="?", default="")
    for cmd in (ls, show, trace, history, verify):
        cmd.add_argument("--at", help="read an immutable snapshot ID")
    pin = sub.add_parser("pin", help="write an exclusive snapshot ticket before starting work")
    pin.add_argument("ticket", type=Path)
    pin.add_argument("--agent", required=True)
    pin.add_argument("--input", action="append", default=[])
    pin.add_argument("--output", action="append", default=[])
    pub = sub.add_parser("publish", help="advance a ticket's outputs together")
    pub.add_argument("ticket", type=Path)
    for kind in KINDS:
        pub.add_argument("--" + kind, metavar="NAME=VALUE", action="append", default=[])
    return p


def main(argv=None):
    args = parser().parse_args(argv)
    store = Versions(args.store)
    command = args.command
    if command == "backup":
        value = store.backup(args.file)
    elif command == "restore":
        value = store.restore(args.file, args.sha256)
    elif command == "pin":
        value = store.ticket(args.input, args.output, agent=args.agent)
        write(args.ticket, encode(value))
    elif command == "publish":
        value = store.publish(parse(args.ticket.read_bytes()), assignments(args))
    elif command == "history":
        value = list(store.history(args.name, at=args.at))
    else:
        snap = store.snapshot(args.at)
        if command in ("list", "verify"):
            heads = {k: v for k, v in snap["heads"].items() if k.startswith(args.prefix)}
            if command == "verify":
                require(heads, "no matching versions")
                for name in heads:
                    store.resolve(name, snapshot=snap)
            value = {"snapshot": snap["id"], "count": len(heads), "heads": heads}
        elif command == "trace":
            value = store.trace(args.name, snapshot=snap, check=args.check)
        else:
            if args.ticket:
                require(args.at is None, "choose a ticket or a snapshot")
                value = store.pinned(parse(args.ticket.read_bytes()))[args.name]
            else:
                value = store.resolve(args.name, snapshot=snap)
            if args.field:
                print(value["artifact"][args.field])
                return
    print(json.dumps(value, indent=2, sort_keys=True))


if __name__ == "__main__":
    try:
        main()
    except Conflict as exc:
        sys.exit(str(exc))
    except (ValueError, KeyError, TypeError, OSError) as exc:
        sys.exit(f"versions: {exc}")
