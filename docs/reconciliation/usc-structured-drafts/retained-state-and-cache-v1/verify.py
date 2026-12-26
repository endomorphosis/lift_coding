"""Verify the fixed state or direct-Lean archive offline without loading models or modules.

Use an independently pinned SHA-256 for index.json. The reader checks identities
and historical relationships only. It never unpickles data or invokes Lean.
"""

import argparse
import hashlib
import io
import json
import os
from pathlib import Path
import re
import stat
import zipfile


def require(condition, message):
    if not condition:
        raise ValueError(message)


def digest(raw):
    return hashlib.sha256(raw).hexdigest()


def identity(raw):
    wire = b"blob %d\0" % len(raw) + raw
    return dict(bytes=len(raw), sha256=digest(raw), git_blob_sha1=hashlib.sha1(wire).hexdigest())


def unique(items):
    result = dict(items)
    require(len(result) == len(items), "duplicate JSON key")
    return result


def reject_constant(value):
    raise ValueError("non-finite constant")


def parse(raw):
    return json.loads(raw.decode("utf-8"), object_pairs_hook=unique, parse_constant=reject_constant)


def read(path, limit):
    path = Path(path).absolute()
    before = path.lstat()
    require(path.resolve() == path and stat.S_ISREG(before.st_mode), "regular direct input required")
    require(before.st_size <= limit, "oversized input")
    def key(info):
        return (info.st_dev, info.st_ino, info.st_mode, info.st_nlink, info.st_uid,
                info.st_gid, info.st_size, info.st_mtime_ns, info.st_ctime_ns)
    with os.fdopen(os.open(path, os.O_RDONLY | os.O_NOFOLLOW | os.O_NONBLOCK), "rb") as src:
        require(key(os.fstat(src.fileno())) == key(before), "input replaced")
        data = src.read(limit + 1)
        require(len(data) == before.st_size and
                key(path.lstat()) == key(os.fstat(src.fileno())) == key(before), "input changed")
    return data


def inspect_zip(body, expected):
    require(len(body) <= 64 << 20, "oversized ZIP")
    with zipfile.ZipFile(io.BytesIO(body)) as z:
        require(z.namelist() == sorted(expected), "unexpected, duplicate or missing ZIP members")
        require(sum(e.file_size for e in z.infolist()) <= 60 << 20, "oversized expansion")
        payloads = {}
        for e in z.infolist():
            name = e.filename
            require(e.orig_filename == name and bool(re.fullmatch(r"[A-Za-z0-9_.-]+(?:/[A-Za-z0-9_.-]+)*", name))
                    and not {"..", "."}.intersection(name.split("/")), "unsafe member name")
            require(e.flag_bits == 0 and e.compress_type == zipfile.ZIP_DEFLATED
                    and stat.S_ISREG(e.external_attr >> 16), "unexpected member type")
            require(0 < e.file_size == expected[name]["bytes"] <= 16 << 20, "member size")
            value = z.read(e)
            require(identity(value) == expected[name], "member digest")
            payloads[name] = value
    return payloads


def check_states(meta, bodies):
    rows = meta["objects"]
    pairs = meta["decoder_links"]
    require(len(rows) == 245 and len(pairs) == 30, "state population")
    require(meta["all_training_and_approval_claims_withheld"] is True, "state authority")
    formats = {}
    referenced = set()
    details = {}
    for code, row in rows.items():
        member = row["member"]
        require(member == "states/" + code + ".DATA", "state name")
        data = bodies[member]
        require(digest(data) == code == row["sha256"], "state identity")
        require(type(row["local_occurrences"]) is int and row["local_occurrences"] > 0, "observation count")
        fmt = row["format"]
        formats[fmt] = formats.get(fmt, 0) + 1
        if fmt == "json":
            record = parse(data)
            require(type(record) is dict, "JSON state")
            if row["kind"] == "state-record":
                require(record.get("progress") == row["progress_as_recorded"], "progress mismatch")
                require(record.get("schema", record.get("schema_version")) == row["recorded_schema"],
                        "checkpoint schema")
                require(all(record.get(key, False) is False for key in
                            ("qualified", "admitted", "formalized", "proof_authority",
                             "promotion_performed", "checkpoint_promoted")), "unexpected approval")
            else:
                require(set(record) == ({"weights"} if row["kind"] == "model" else {"velocity", "steps"}),
                        "different analytic fixture")
        else:
            require(fmt == "torch-storage-zip" and data.startswith(b"PK\x03\x04"), "unknown state encoding")
        details[row["scope"]] = details.get(row["scope"], 0) + 1
    require(formats == {"json": 62, "torch-storage-zip": 183}, "storage count")
    require(details == {"recorded-head-probe": 2, "paired-initializer": 2, "recorded-numerical-probe": 1,
                        "test-or-diagnostic": 207, "decoder-fixture": 30, "authored-marker": 1,
                        "empty-control": 2}, "state classes")
    require(sum(r["local_occurrences"] for r in rows.values()) == 2265, "state observations")
    for desc, pair in pairs.items():
        require(pair["fixture_only"] is True and pair["qualified"] is False
                and pair["promotion_performed"] is False, "fixture status")
        require(desc == pair["original_descriptor"]["sha256"], "descriptor origin")
        for kind in ("model", "optimizer"):
            code = pair[kind + "_sha256"]
            target = rows[code]
            require(target["kind"] == kind and target["scope"] == "decoder-fixture", "wrong state role")
            referenced.add(code)
    require(len(referenced) == 24, "decoder references")
    require(len(meta["probe_reports"]) == 3, "probe reports")
    changes = []
    for probe in meta["probe_reports"]:
        old = probe["starting_state_sha256"]
        require(rows[old]["scope"] == "recorded-head-probe", "wrong probe start")
        require(probe["reported"]["model_qualified"] is False
                and probe["reported"]["semantic_qualified"] is False, "probe approval")
        for arm in probe["arms"]:
            code = arm["candidate_sha256"]
            require(rows[code]["scope"] == "recorded-head-probe", "unknown probe state")
            require(arm["state_changed"] is (code != old), "wrong probe transition")
            changes.append(arm["state_changed"])
    require(len(changes) == 7 and sum(changes) == 3, "probe outcomes")
    return {"states": len(rows), "decoder_descriptors": len(pairs),
            "unique_linked_fixture_files": len(referenced), "types": details}


def check_caches(meta, bodies, owners=None, archive=None):
    refs, artifacts, sources = meta["records"], meta["objects"], meta["sources"]
    require((len(refs), len(artifacts), len(sources)) == (65, 160, 37), "cache population")
    require(meta["private_map_distributed"] is False, "owner metadata")
    labels, uses, all_names, seen, fact_counts = {}, {}, set(), set(), {}
    if archive is not None:
        require(identity(archive) == meta["source_archive"]["files"]["drafts.zip"], "source ZIP")
        with zipfile.ZipFile(io.BytesIO(archive)) as z:
            for s, ref in sources.items():
                body = z.read(ref["archive_member"])
                require(s == digest(body) and identity(body) == {
                    k: ref[k] for k in identity(body)}, "wrong historical source")
    for s, row in artifacts.items():
        require(row["member"] == "artifacts/" + s + ".olean.DATA" and row["proof_credit"] is False,
                "artifact descriptor")
        data = bodies[row["member"]]
        require(digest(data) == s == row["sha256"], "artifact identity")
        if data.startswith(b"olean\x02"):
            label = "header"
        else:
            require(data.startswith((b"authored-fake-olean", b"AUTHORED-FAK", b"explicitly-s")), "artifact kind")
            label = "control"
        require(row["classification"] == label, "mislabelled artifact")
        labels[label] = labels.get(label, 0) + 1
    require(labels == {"header": 111, "control": 49}, "artifact labels")
    for s, row in refs.items():
        require(s == row["original"]["sha256"] and row["member"] == "cache/" + s + ".json"
                and row["proof_credit"] is False, "cache name or status")
        data = bodies[row["member"]]
        require(identity(data) == row["transport"], "cache representation")
        rec = parse(data)
        require(rec["schema"] == "legal-corpus-direct-lean-cache/v1", "unknown cache")
        require(all(rec[k] is False for k in ("admitted", "source_semantics_verified",
                                              "proof_authority", "formalized", "training_qualified")),
                "cache authority")
        contract = rec["execution_contract"]
        names = set(contract["owner_pins"]) | set(contract["binary_sha256"])
        require(len(names) == row["masked_paths"] and all(
            re.fullmatch("owner-path-sha256-[0-9a-f]{64}", key) for key in names), "owner token")
        all_names.update(names)
        if owners is not None:
            original = data
            for key in sorted(names):
                value = owners[key].encode()
                require(key == "owner-path-sha256-" + digest(value) and
                        original.count(key.encode()) == 1, "owner digest")
                original = original.replace(key.encode(), value)
            require(identity(original) == row["original"], "original cache bytes")
        facts = rec["module_facts"]
        require(len(facts) == row["module_facts"] == len({f["module"] for f in facts}), "module count")
        named = {f["module"]: f["output"]["artifact_sha256"] for f in facts if f["output"] is not None}
        counts = {}
        for f in facts:
            raw = f["source"].encode()
            q = digest(raw)
            seen.add(q)
            require(q == f["recipe"]["source_sha256"] and all(
                sources[q][k] == v for k, v in identity(raw).items()), "source identity")
            out = f["output"]
            label = "missing"
            if out is not None:
                require(out["source_sha256"] == q and out["module"] == f["module"], "source handoff")
                require({m: named[m] for m in f["imports"]} == out["import_artifact_sha256"],
                        "cache import binding")
                target = out["artifact_sha256"]
                require(artifacts[target]["bytes"] == out["artifact_bytes"], "output size")
                label = artifacts[target]["classification"]
                uses[target] = uses.get(target, 0) + 1
            counts[label] = counts.get(label, 0) + 1
            fact_counts[label] = fact_counts.get(label, 0) + 1
        require(counts == row["outcomes"], "missing or reclassified output")
    require(uses == meta["referenced_artifacts"] and len(uses) == 56, "artifacts referenced")
    require(len(all_names) == meta["path_digest_count"] == 211 and
            sum(v["masked_paths"] for v in refs.values()) == meta["aliases_in_records"] == 2337, "owner count")
    require(seen == set(sources) and sum(r["locally_observed"] for r in refs.values()) == 75, "cache coverage")
    require(fact_counts == meta["module_facts"] == {"header": 32, "control": 366, "missing": 22},
            "module results")
    if owners is not None:
        require(set(owners) == all_names, "owner dictionary population")
    return {"records": len(refs), "sources": len(sources), "artifact_types": labels,
            "module_facts": fact_counts, "owner_originals_verified": owners is not None,
            "historical_source_archive_verified": archive is not None}


def verify(index, payload, expected, owners=None, archive=None):
    require(digest(index) == expected, "index digest")
    obj = parse(index)
    require(obj["schema"] == "legalir-historical-recovery/v1" and obj["authority"] is False, "archive status")
    require(obj["payload"] == identity(payload), "payload digest")
    state_mode = obj["category"] == "states"
    require(state_mode or obj["category"] == "direct-lean", "unknown mode")
    require(not state_mode or (owners is None and archive is None), "source inputs apply only to caches")
    wanted = dict(obj["documents"])
    require(set(wanted) == {"USAGE.md", "verify.py.txt"}, "documents")
    fields = obj["index"]
    def add(row, wire):
        name = row["member"]
        require(name not in wanted, "duplicate member")
        wanted[name] = {k: wire[k] for k in identity(b"")}
    for ref in fields["objects"].values():
        add(ref, ref)
    if not state_mode:
        for ref in fields["records"].values():
            add(ref, ref["transport"])
    contents = inspect_zip(payload, wanted)
    answer = check_states(fields, contents) if state_mode else check_caches(fields, contents, owners, archive)
    return (dict(answer, members=len(contents), authority=False, index_sha256=expected), contents)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("directory", type=Path, help="directory holding index.json and payload.zip")
    parser.add_argument("--index-sha256", required=True, help="independently pinned digest")
    parser.add_argument("--source-zip", type=Path, help="optional earlier Lean drafts.zip")
    parser.add_argument("--owner-map", type=Path, help="optional private path map for the original owner")
    parser.add_argument("--restore", type=Path, help="new child of a trusted directory for inert files")
    args = parser.parse_args()
    index = read(args.directory / "index.json", 2 << 20)
    data = read(args.directory / "payload.zip", 64 << 20)
    mapping = None if args.owner_map is None else parse(read(args.owner_map, 1 << 20))
    archive = None if args.source_zip is None else read(args.source_zip, 1 << 20)
    result, contents = verify(index, data, args.index_sha256, mapping, archive)
    if args.restore is not None:
        base = args.restore.absolute()
        require(base.parent.resolve() == base.parent, "direct restore parent required")
        base.mkdir(mode=0o700)
        for name, raw in sorted(contents.items()):
            dest = base / name
            dest.parent.mkdir(mode=0o700, exist_ok=True)
            with dest.open("xb") as stream:
                stream.write(raw)
                stream.flush()
                os.fchmod(stream.fileno(), 0o400)
                os.fsync(stream.fileno())
            require(read(dest, len(raw)) == raw, "restore readback")
    print(json.dumps(result, sort_keys=True))


if __name__ == "__main__":
    main()
