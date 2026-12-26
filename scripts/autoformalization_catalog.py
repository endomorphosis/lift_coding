#!/usr/bin/env python3
"""Discover or recover pinned Hugging Face releases from a checked Git checkout."""

from __future__ import annotations

import argparse
import hashlib
import json
import os
import re
import sys
import tempfile
import time
from http.client import HTTPException
from pathlib import Path
from urllib.error import URLError
from urllib.parse import urlsplit
from urllib.request import HTTPRedirectHandler, ProxyHandler, build_opener

if __package__:
    from . import autoformalization_versions as av
else:
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    import autoformalization_versions as av

SCHEMA = "autoformalization-hub-catalog/v1"
DEFAULT_CATALOG = Path(__file__).resolve().parents[1] / "docs/autoformalization-hub.json"
SEGMENT = re.compile(r"[A-Za-z0-9][A-Za-z0-9._-]{0,239}")
TOP = {"dataset": "datasets/", "model": ""}


def _receipt_bytes(doc):
    return (json.dumps(doc, sort_keys=True, indent=2, allow_nan=False) + "\n").encode()


def _receipt(name, entry):
    """Losslessly reconstitute just the public readback. Never carry source paths."""
    av.require(
        set(entry)
        == {
            "repo_type",
            "repo_id",
            "revision",
            "manifest_sha256",
            "prefix",
            "files",
            "record",
            "receipt_sha256",
        },
        "unrecognized release fields",
    )
    kind = entry["repo_type"]
    av.require(
        isinstance(kind, str) and kind in TOP and av.key(name).startswith(f"hub/{kind}/"),
        "wrong release name",
    )
    av.require(av.key(entry["repo_id"]).count("/") == 1, "invalid repository")
    av.require(av.OID.fullmatch(entry["revision"]), "expected immutable revision")
    for key in ("manifest_sha256", "record", "receipt_sha256"):
        av.require(av.HASH.fullmatch(entry[key]), "missing identity")
    av.require(isinstance(entry["prefix"], str), "expected a folder name")
    parts = entry["prefix"].split("/")
    av.require(
        1 <= len(parts) <= 2
        and parts[0] in {"experiments", "recovery", "releases"}
        and all(SEGMENT.fullmatch(part) for part in parts),
        "unrecognized public folder",
    )
    files = []
    seen = set()
    av.require(type(entry["files"]) is list and entry["files"], "empty release")
    for member in entry["files"]:
        av.require(type(member) is list and len(member) == 4, "bad release member")
        rel, size, digest, blob = member
        av.require(
            isinstance(rel, str)
            and len(parts) + len(rel.split("/")) >= 3
            and all(SEGMENT.fullmatch(bit) for bit in rel.split("/")),
            "bad relative name",
        )
        av.require(
            type(size) is int
            and size >= 0
            and av.HASH.fullmatch(digest)
            and av.OID.fullmatch(blob),
            "bad member identity",
        )
        av.require(rel not in seen, "repeated member")
        seen.add(rel)
        files.append(
            dict(
                path=entry["prefix"] + "/" + rel,
                bytes=size,
                sha256=digest,
                git_blob_sha1=blob,
                anonymous_bytes_verified=True,
            )
        )
    av.require(
        len(parts) == 2 or len({rel.split("/")[0] for rel in seen}) > 1,
        "expected the specific release folder",
    )
    av.require(
        all(not any(str(p) in seen for p in Path(rel).parents) for rel in seen),
        "file used as folder",
    )
    doc = {k: entry[k] for k in ("repo_type", "repo_id", "revision", "manifest_sha256")}
    doc.update(
        files=files, anonymous_verification=True, verified_bytes=sum(f["bytes"] for f in files)
    )
    av.require(av.sha(_receipt_bytes(doc)) == entry["receipt_sha256"], "different archived receipt")
    return doc


def build(store, repositories, *, at=None):
    """Limit publication to the explicitly selected repositories and checked readbacks."""
    av.require(
        repositories and len(set(repositories)) == len(repositories), "select distinct repositories"
    )
    snapshot = store.snapshot(at)
    entries = {}
    for name in sorted(snapshot["heads"]):
        if not name.startswith("hub/"):
            continue
        row = store.resolve(name, snapshot=snapshot, check=False)
        art = row["artifact"]
        if art["kind"] != "hub" or art["repo_id"] not in repositories:
            continue
        av.check_artifact(art)
        raw = Path(art["path"]).read_bytes()
        av.require(av.sha(raw) == art["sha256"], "changing receipt")
        q = av.parse(raw)
        # Some early receipts cover two experiment directories in the same commit.
        dirs = {tuple(f["path"].split("/")[:2]) for f in q["files"]}
        prefix = (
            "/".join(next(iter(dirs))) if len(dirs) == 1 else q["files"][0]["path"].split("/")[0]
        )
        av.require(
            all(f["path"].startswith(prefix + "/") for f in q["files"]),
            "release lacks a shared public folder",
        )
        entry = {k: q[k] for k in ("repo_type", "repo_id", "revision", "manifest_sha256")}
        files = [
            [f["path"].removeprefix(prefix + "/"), f["bytes"], f["sha256"], f["git_blob_sha1"]]
            for f in q["files"]
        ]
        entry.update(files=files, prefix=prefix, record=row["id"], receipt_sha256=art["sha256"])
        av.require(_receipt_bytes(_receipt(name, entry)) == raw, "nonportable readback")
        entries[name] = entry
    av.require({e["repo_id"] for e in entries.values()} == set(repositories), "missing repository")
    return _check(dict(schema=SCHEMA, snapshot=snapshot["id"], releases=entries))


def load(path=None, digest=None):
    source = DEFAULT_CATALOG if path is None else Path(path)
    if digest is None:
        av.require(path is None, "supply --sha256 for a separate catalog")
        digest = source.with_suffix(".sha256").read_text("ascii").strip()
    data = source.read_bytes()
    av.require(av.sha(data) == digest, "catalog digest differs")
    return _check(av.parse(data))


def _check(catalog):
    av.require(
        set(catalog) == {"schema", "snapshot", "releases"}
        and catalog["schema"] == SCHEMA
        and av.HASH.fullmatch(catalog["snapshot"]),
        "wrong catalog schema",
    )
    releases = catalog["releases"]
    av.require(type(releases) is dict and releases, "catalog is empty")
    identities = {}
    for name, item in releases.items():
        doc = _receipt(name, item)
        key = (doc["repo_type"], doc["repo_id"], doc["revision"])
        files = identities.setdefault(key, {})
        for file in doc["files"]:
            path = file["path"]
            av.require(files.setdefault(path, file) == file, "different bytes at one revision")
    for files in identities.values():
        av.require(
            all(not any(str(p) in files for p in Path(name).parents) for name in files),
            "file used as folder across releases",
        )
    return catalog


def _keep(path, body):
    path.parent.mkdir(mode=0o700, parents=True, exist_ok=True)
    if not path.exists():
        try:
            av.write(path, body)
        except FileExistsError:
            pass
    av.require(
        path.resolve(strict=True) == path and path.is_file() and path.read_bytes() == body,
        f"different existing receipt {path}",
    )


def restore(store, catalog):
    """Reindex historical receipts in one local update. Never replace a release."""
    entries = _check(catalog)["releases"]
    agent = "catalog-recovery/" + av.sha(av.encode(catalog))
    ticket = store.ticket([], list(entries), agent=agent)
    missing = {}
    for name, entry in entries.items():
        body = _receipt_bytes(_receipt(name, entry))
        previous = ticket["outputs"][name]
        if previous is not None:
            current = store.version(name, previous)["artifact"]
            av.require(
                current["kind"] == "hub" and current["sha256"] == entry["receipt_sha256"],
                f"conflicting existing release {name}",
            )
            av.check_artifact(current)
        else:
            missing[name] = body
    targets = {}
    for name, body in missing.items():
        path = store.root / "catalog-receipts" / (av.sha(body) + ".json")
        av.require(path.parent.resolve() == path.parent, "redirected receipt folder")
        _keep(path, body)
        targets[name] = av.describe("hub", path)
    # Include all selected names in the compare-and-swap. A fully repeated
    # restoration has no writes, even if newer unrelated jobs have reported.
    if targets:
        present = set(entries) - targets.keys()
        update = store.ticket(sorted(present), list(targets), agent=agent)
        av.require(
            (update["inputs"] | update["outputs"]) == ticket["outputs"], "changed during recovery"
        )
        store.publish(update, targets)
    return {
        "restored": len(targets),
        "already_present": len(entries) - len(targets),
        "payloads_fetched": 0,
    }


def url(entry):
    return (
        "https://huggingface.co/"
        + TOP[entry["repo_type"]]
        + entry["repo_id"]
        + "/tree/"
        + entry["revision"]
        + "/"
        + entry["prefix"]
    )


class _Redirect(HTTPRedirectHandler):
    def redirect_request(self, req, fp, code, msg, headers, newurl):
        dest = urlsplit(newurl)
        host = dest.hostname or ""
        av.require(
            dest.scheme == "https"
            and dest.username is None
            and dest.port in (None, 443)
            and (
                host in ("huggingface.co", "hf.co") or host.endswith((".huggingface.co", ".hf.co"))
            ),
            "unexpected download host",
        )
        return super().redirect_request(req, fp, code, msg, headers, newurl)


def _transfer(stream, expected, copy=None):
    size = expected["bytes"]
    sha256 = hashlib.sha256()
    blob = hashlib.sha1(f"blob {size}\0".encode(), usedforsecurity=False)
    remaining = size
    while chunk := stream.read(min(remaining + 1, 1024 * 1024)):
        remaining -= len(chunk)
        av.require(remaining >= 0, "oversized member")
        sha256.update(chunk)
        blob.update(chunk)
        if copy is not None:
            copy.write(chunk)
    av.require(
        remaining == 0
        and sha256.hexdigest() == expected["sha256"]
        and blob.hexdigest() == expected["git_blob_sha1"],
        "member verification failed",
    )


def _existing(path, expected):
    av.require(path.is_file() and path.resolve(strict=True) == path, "missing or redirected file")
    with path.open("rb") as existing:
        _transfer(existing, expected)


def _save(stream, path, expected):
    """Install one independently verified copy without replacing an existing file."""
    with tempfile.NamedTemporaryFile(dir=path.parent, delete=False) as f:
        tmp = Path(f.name)
        try:
            _transfer(stream, expected, f)
            f.flush()
            os.fsync(f.fileno())
            try:
                os.link(tmp, path)
            except FileExistsError:
                pass
            fd = os.open(path.parent, os.O_RDONLY | os.O_DIRECTORY)
            try:
                os.fsync(fd)
            finally:
                os.close(fd)
        finally:
            tmp.unlink(missing_ok=True)
    _existing(path, expected)


def _get(opener, link, path, expected):
    # No shell, account token, cookies, proxy, model loading or code execution.
    for attempt in range(3):
        try:
            with opener.open(link, timeout=40) as response:
                av.require(response.status == 200, "download not available")
                _save(response, path, expected)
            return
        except (URLError, HTTPException, TimeoutError, ConnectionError):
            if attempt == 2:
                raise ValueError("download failed for " + expected["path"]) from None
            time.sleep(attempt + 1)


def fetch_many(catalog, names, directory, *, verify_only=False):
    """Share verified transfers across immutable revisions, keeping separate files."""
    names = list(names)
    av.require(names and len(set(names)) == len(names), "select distinct releases")
    selected = {name: catalog["releases"][name] for name in names}
    _check(dict(catalog, releases=selected))
    base = Path(directory).expanduser().absolute()
    av.require(base.resolve() == base, "redirected recovery directory")
    reports, verified, pending = {}, {}, {}
    # Check every existing member first. A partial recovery can supply bytes for
    # an earlier revision, and corrupt destinations fail before network access.
    for name, entry in selected.items():
        receipt = _receipt(name, entry)
        root = base / entry["repo_type"] / entry["repo_id"] / entry["revision"]
        reports[name] = dict(
            name=name,
            directory=str(root / entry["prefix"]),
            revision=entry["revision"],
            files=len(receipt["files"]),
            bytes=receipt["verified_bytes"],
            downloaded=0,
            downloaded_bytes=0,
            copied=0,
            copied_bytes=0,
        )
        for member in receipt["files"]:
            path = root / member["path"]
            av.require(path.resolve() == path, "redirected recovery destination")
            key = member["bytes"], member["sha256"], member["git_blob_sha1"]
            if path.exists() or verify_only:
                _existing(path, member)
                verified.setdefault(key, path)
            else:
                pending.setdefault(path, (name, key, member))

    opener = None
    for path, (name, key, member) in pending.items():
        av.require(path.resolve() == path, "redirected recovery destination")
        if path.exists():
            _existing(path, member)
            verified.setdefault(key, path)
            continue
        path.parent.mkdir(mode=0o700, parents=True, exist_ok=True)
        if key in verified:
            source = verified[key]
            av.require(source.resolve(strict=True) == source and source.is_file(), "copy changed")
            with source.open("rb") as stream:
                _save(stream, path, member)
            action = "copied"
        else:
            if opener is None:
                opener = build_opener(ProxyHandler({}), _Redirect())
            entry = selected[name]
            repo = TOP[entry["repo_type"]] + entry["repo_id"]
            url = f"https://huggingface.co/{repo}/resolve/{entry['revision']}/{member['path']}"
            _get(opener, url, path, member)
            verified[key] = path
            action = "downloaded"
        reports[name][action] += 1
        reports[name][action + "_bytes"] += member["bytes"]
    return reports


def fetch(catalog, name, directory, *, verify_only=False):
    report = fetch_many(catalog, [name], directory, verify_only=verify_only)[name]
    return {k: report[k] for k in ("name", "directory", "revision", "files", "bytes", "downloaded")}


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--catalog", type=Path, help="alternate catalog, requires --sha256")
    parser.add_argument("--sha256", help="expected catalog digest")
    commands = parser.add_subparsers(dest="action", required=True)
    pack = commands.add_parser("pack", help="create a new exact index from verified releases")
    pack.add_argument("--store", type=Path, default=av.DEFAULT)
    pack.add_argument("--at")
    pack.add_argument("--repo", required=True, action="append")
    pack.add_argument("--out", type=Path, required=True)
    listing = commands.add_parser(
        "list", help="show immutable locations without contacting the Hub"
    )
    listing.add_argument("prefix", nargs="?", default="")
    recover = commands.add_parser(
        "restore", help="recover receipt names offline into an explicit store"
    )
    recover.add_argument("--store", type=Path, required=True)
    pull = commands.add_parser("fetch", help="verify files and download any missing members")
    pull.add_argument("name")
    pull.add_argument("directory", type=Path)
    pull.add_argument(
        "--verify-only", action="store_true", help="require existing files and stay offline"
    )
    options = parser.parse_args(argv)
    try:
        if options.action == "pack":
            if options.catalog or options.sha256:
                parser.error("pack reads a version store, not a catalog")
            data = av.encode(build(av.Versions(options.store), options.repo, at=options.at))
            av.write(options.out, data)
            print(av.sha(data))
            return
        catalog = load(options.catalog, options.sha256)
        if options.action == "list":
            for name, entry in sorted(catalog["releases"].items()):
                if name.startswith(options.prefix):
                    print(
                        name,
                        len(entry["files"]),
                        sum(row[1] for row in entry["files"]),
                        url(entry),
                        sep="\t",
                    )
            return
        if options.action == "restore":
            report = restore(av.Versions(options.store), catalog)
        else:
            report = fetch(
                catalog, options.name, options.directory, verify_only=options.verify_only
            )
        sys.stdout.buffer.write(av.encode(report))
    except (KeyError, OSError, ValueError, TypeError) as exc:
        parser.exit(1, f"catalog: {exc}\n")


if __name__ == "__main__":
    main()
