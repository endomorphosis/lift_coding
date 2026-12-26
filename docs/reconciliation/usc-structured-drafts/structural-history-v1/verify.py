"""Verify the co-located draft archive offline. No archive members are executed or extracted."""
from pathlib import Path, PurePosixPath
import hashlib
import io
import json
import stat
import sys
import zipfile


def require(test, message):
    if not test:
        raise ValueError(message)


def unique_keys(pairs):
    result = dict(pairs)
    require(len(result) == len(pairs), "duplicate key")
    return result


def reject_invalid(value):
    raise ValueError("invalid JSON number " + value)


def decode(body):
    return json.loads(body, object_pairs_hook=unique_keys, parse_constant=reject_invalid)


def digest(raw):
    return hashlib.sha256(raw).hexdigest()


def check(raw, expected, label):
    require(type(expected["bytes"]) is int and len(raw) == expected["bytes"], label + " length")
    require(digest(raw) == expected["sha256"], label + " SHA-256")
    header = b"blob %d\0" % len(raw)
    require(hashlib.sha1(header + raw).hexdigest() == expected["git_blob_sha1"], label + " Git blob")


def history(doc, z):
    from collections import Counter, defaultdict

    def load(name):
        return decode(z.read(name))

    def unapproved(record):
        return all(record[k] is False for k in ("admitted", "formalized", "roundtrip_ok"))

    def matches(name, digest_hex):
        item = doc["members"][name]
        require(item["distributed"]["sha256"] == digest_hex == item["source"]["sha256"],
                "original inventory bytes")

    records = doc["history"]
    src = records["constitution_source"]
    matches(src, "9dd8624bf0ef83dd135772f7c19aeef0496c3164d04d4bc0d6d8f1de91746e4b")
    source_hash = digest(z.read(src))
    spans = {}
    constitution = set()
    ancillary = set()
    ranges = defaultdict(list)
    titles = {}
    combined = Counter()
    for code, entry in records["tasks"].items():
        name = entry["receipt"]
        row = load(name)
        matches(name, digest(z.read(name)))
        require(row["schema"] == "legal-ir-supervisor-task-receipt/v1" and
                code == row["task_id"] and row["status"] == "inventory", "record identity")
        root = "docs/implementation/reports/evidence/legal_ir_autoencoder/" + code.lower() + "/"
        require(["D", root + "receipt.json"] in doc["members"][name]["github"], "receipt source")
        kind = row["task_kind"]
        files = entry["inputs"]
        evidence = row["evidence"]
        require(len(files) == len(row["artifacts"]) and
                set(files) == {x["kind"] for x in row["artifacts"]}, "file count")
        for source in row["artifacts"]:
            target = files[source["kind"]]
            require(target["sha256"] == source["sha256"] and target["path"] == source["path"] and
                    target["path"].startswith(root), "input identity")
        if kind == "constitution":
            require(code.startswith("LIRAE-CONST-") and unapproved(row["authority"]) and
                    evidence["repeal_treated_as_obligation"] is False, "Constitution status")
            require(source_hash == row["source"]["sha256"], "Constitution text")
            require(set(files) == {"source", "spans"}, "Constitution inventory inputs")
            constitution.add(code)
            for target in files.values():
                name = target["member"]
                matches(name, target["sha256"])
                require(["D", target["path"]] in doc["members"][name]["github"], "Constitution path")
            for x in load(files["spans"]["member"]):
                require(x["source_text_sha256"] == source_hash and unapproved(x), "span status")
                require(x["id"] not in spans, "repeated span")
                spans[x["id"]] = x["status"]
                if code == "LIRAE-CONST-ANCILLARY":
                    ancillary.add(x["id"])
        else:
            require(kind == "uscode" and code.startswith("LIRAE-USC-") and
                    row["authority"] == {"admitted": False, "formalized": False}, "U.S. Code status")
            require(row["source"] == {"repository": "justicedao/ipfs_uscode",
                    "revision": "5016b86a273ce5e4ffd066c5ae9f5fe494dd417e"}, "Code revision")
            title = evidence["title"]
            lo, hi, count = (evidence[k] for k in ("start", "end", "count"))
            require(hi - lo == count and count > 0, "range size")
            ranges[title].append((lo, hi))
            require(set(files) == {"sections", "entities", "spans"}, "Code inventory inputs")
            for role, ref in files.items():
                require(ref["rows"] == (0 if title == "NA" and role != "sections" else count),
                        "observed row count")
                combined[role] += ref["rows"]
            titles[code] = title
    require(len(constitution) == 36 and len(titles) == 94, "task groups")
    require(Counter(spans.values()) == {"uncompiled": 149, "non_operative": 84, "inactive": 3},
            "Constitution inventory statuses")
    require(len(ancillary) == 83 and all(spans[k] == "non_operative" for k in ancillary),
            "ancillary status")
    before, proposal, after = [load(records[k]) for k in ("before", "proposal", "after")]
    for record in (before, proposal, after):
        require(record["source_sha256"] == source_hash, "coverage source")
    require(proposal["live_changes"] is False and proposal["missing_count"] == 83 and
            len(proposal["missing_span_ids"]) == 83 and set(proposal["missing_span_ids"]) == ancillary,
            "proposal IDs")
    for snapshot, count, pending in ((before, 153, ancillary), (after, 236, set())):
        require(unapproved(snapshot) and snapshot["complete"] is (count == 236) and
                snapshot["covered_unique_spans"] == count and snapshot["expected_span_count"] == 236 and
                set(snapshot["missing_span_ids"]) == pending and len(snapshot["missing_span_ids"]) == len(pending)
                and set(snapshot["ancillary_span_ids"]) == ancillary and
                not snapshot["extra_span_ids"] and not snapshot["duplicate_span_ids"], "coverage snapshot")
        expected = constitution - ({"LIRAE-CONST-ANCILLARY"} if pending else set())
        require(sorted(snapshot["completed_constitution_tasks"]) == sorted(expected), "inventory tasks")
    for member in records["separate_231"]:
        record = load(member)
        cohort = record["summary"]
        require(cohort["span_count"] == 231 and cohort["compiled_count"] == cohort["roundtrip_ok_count"] == 0
                and cohort["admitted"] is False and cohort["formalized"] is False, "earlier scope")
    require(len(records["separate_231"]) == 2, "earlier census count")
    require(set(ranges) == {str(n) for n in range(1, 53)} | {"54", "NA"}, "recorded titles")
    for title, pairs in ranges.items():
        prev = 0
        for start, end in sorted(pairs):
            require(start == prev, "inventory interval")
            prev = end
    require(ranges["NA"] == [(0, 9)] and combined == {"sections": 60077, "entities": 60068,
            "spans": 60068}, "inventory totals")
    print("The historical inventory has 236 Constitution spans and 60,077 U.S. Code rows including 9 abstentions.")
    print("U.S. Code file references checked against receipts. External files are outside this ZIP.")


def verify(directory, expected):
    index = (directory / "index.json").read_bytes()
    require(digest(index) == expected, "index pin")
    doc = decode(index)
    require(doc["status"] == "historical-drafts-only" and doc["authority"] is False, "status")
    source = (directory / "drafts.zip").read_bytes()
    check(source, doc["archive"], "ZIP")
    inventory = doc["members"]
    with zipfile.ZipFile(io.BytesIO(source)) as z:
        require(z.namelist() == sorted(inventory), "member list or order")
        for p, row in inventory.items():
            path = PurePosixPath(p)
            require(not path.is_absolute() and path.as_posix() == p and ".." not in path.parts
                    and "\\" not in p, "member path")
            info = z.getinfo(p)
            require(stat.S_ISREG(info.external_attr >> 16), p + " type")
            require(info.file_size == row["distributed"]["bytes"], p + " member size")
            payload = z.read(p)
            check(payload, row["distributed"], p)
            if not row["host_path_substitutions"]:
                require(row["distributed"] == row["source"], p + " original")
            if p.endswith(".json"):
                decode(payload)
        history(doc, z)
    print("Verified", len(inventory), "members. Archive checks convey no legal approval.")


if __name__ == "__main__":
    if len(sys.argv) != 2:
        raise SystemExit("Supply the pinned SHA-256 of index.json as the only argument.")
    verify(Path(__file__).resolve().parent, sys.argv[1])
