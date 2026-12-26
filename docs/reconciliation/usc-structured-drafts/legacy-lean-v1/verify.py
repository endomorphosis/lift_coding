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
        if doc.get("module_collections") is not None:
            observed = {}
            idx = decode(z.read("occurrences.json"))
            require(len(idx["groups"]) == doc["module_collections"], "collection count")
            known = {r["distributed"]["sha256"]: r for p, r in inventory.items()
                     if p.startswith("objects/") and not p.startswith("objects/temporary-inputs/")}
            for group in idx["groups"].values():
                for path, sha in group["members"].items():
                    require(sha in known and path in known[sha]["module_paths"], "module binding")
                    observed[sha] = observed.get(sha, 0) + 1
            require(observed == {s: r["occurrences"] for s, r in known.items()}, "module counts")
            require(sum(observed.values()) == doc["legacy_occurrences"], "occurrence sum")
        for case in doc.get("alternatives", []):
            for stage in ("original_snapshot", "empty_answer_snapshot"):
                ref = case[stage]
                data = z.read(ref["path"])
                require(digest(data) == ref["sha256"], "subject")
                subject, assessment = decode(data), decode(z.read(ref["pending_assessment"]))
                require(subject["source_identity"]["source_occurrence_cid"] == case["physical_occurrence_cid"]
                        and subject["ast_sha256"] == case["typed_ast_sha256"]
                        and subject["native_ast_sha256"] == case["native_ast_sha256"]
                        and all(subject[k] == ref[k] for k in ("scope_id", "dependency_manifest_sha256", "graph_sha256")),
                        "subject inputs")
                require(assessment["subject_sha256"] == ref["sha256"]
                        and assessment["evidence_assessment_status"] == "pending"
                        and assessment["eligibility_status"] == "blocked"
                        and assessment["review_count"] == 0
                        and assessment["admitted"] is False, "review status")
    print("Verified", len(inventory), "members. Archive checks convey no legal approval.")


if __name__ == "__main__":
    if len(sys.argv) != 2:
        raise SystemExit("Supply the pinned SHA-256 of index.json as the only argument.")
    verify(Path(__file__).resolve().parent, sys.argv[1])
