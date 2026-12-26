"""Check public LIRAE-USC inventory files from a Git checkout or the three Hub archives."""
from collections import Counter
from contextlib import ExitStack
from pathlib import Path
import argparse
import hashlib
import io
import json
import re
import stat
import zipfile


ROLES = ("entities", "sections", "spans")
GIT_ROOT = "docs/implementation/reports/evidence/legal_ir_autoencoder/"
COMMIT = "b81c99e7c6b86450b18a87a2afbfb5ba269972a8"


def require(condition, reason):
    if not condition:
        raise ValueError(reason)


def sha(data):
    return hashlib.sha256(data).hexdigest()


def git_blob(data):
    return hashlib.sha1(b"blob %d\0" % len(data) + data).hexdigest()


def unique(pairs):
    values = dict(pairs)
    require(len(pairs) == len(values), "duplicate JSON key")
    return values


def invalid(value):
    raise ValueError("invalid number " + value)


def decode(data):
    return json.loads(data, object_pairs_hook=unique, parse_constant=invalid)


def check(body, ref):
    require(type(ref["bytes"]) is int and len(body) == ref["bytes"]
            and sha(body) == ref["sha256"] and git_blob(body) == ref["git_blob_sha1"], "file identity")


def unpack(body, ref, role):
    check(body, ref)
    if "inside" in ref:
        with zipfile.ZipFile(io.BytesIO(body)) as archive:
            name = role + ".json"
            require(archive.namelist() == [name], "unexpected inner member")
            member = archive.getinfo(name)
            require(member.file_size == ref["inside"]["bytes"] <= 64 * 1024 * 1024,
                    "inner size")
            body = archive.read(member)
            check(body, ref["inside"])
    rows = decode(body)
    require(type(rows) is list and len(rows) == ref["rows"], "row count")
    for row in rows:
        require(row["admitted"] is False and row["formalized"] is False, "unexpected authority")
    return rows


def check_case(task, groups, counts):
    sections, spans, entities = groups["sections"], groups["spans"], groups["entities"]
    if task == "LIRAE-USC-TNA":
        require(len(sections) == 9 and not spans and not entities, "NA counts")
        for record in sections:
            require(record["title"] == "NA" and record["status"] == "abstain"
                    and record["text"] is None and record["ipfs_cid"] is None
                    and record["source_text_sha256"] is None and record["span_ids"] == [],
                    "NA must abstain")
        counts["abstentions"] += len(sections)
        return
    require(len(sections) == len(spans) == len(entities) > 0, "unaligned inventory")
    old = task == "LIRAE-USC-T05-P02"
    for section, span, entity in zip(sections, spans, entities):
        text = section["text"]
        text_hash = sha(text.encode("utf-8"))
        require(text_hash == section["source_text_sha256"] == span["source_text_sha256"],
                "section text digest")
        require(span["source_ipfs_cid"] == section["ipfs_cid"], "section locator")
        require(section["span_ids"] == entity["span_ids"] == [span["id"]], "span identity")
        if old:
            require(all("source_row_index" not in r for r in (section, span, entity))
                    and "source_text_sha256" not in entity and "source_ipfs_cid" not in entity,
                    "legacy row shape")
            require(span["text"] == text[:1800], "legacy excerpt")
            counts["unindexed"] += 1
        else:
            require(section["source_row_index"] == span["source_row_index"] == entity["source_row_index"],
                    "row index")
            require(entity["source_text_sha256"] == text_hash and
                    entity["source_ipfs_cid"] == section["ipfs_cid"], "entity source")
            require(span["text"] == text, "full inventory span")
        counts["full_text" if span["text"] == text else "excerpts"] += 1


def verify(base, index_sha256, checkout=None):
    raw = (base / "row-index.json").read_bytes()
    require(sha(raw) == index_sha256, "index pin")
    doc = decode(raw)
    require(doc["schema"] == "usc-inventory-files/v1" and doc["authority"] is False and
            doc["repository"] == "endomorphosis/ipfs_datasets_py" and doc["revision"] == COMMIT,
            "source or authority")
    require(len(doc["tasks"]) == 94 and set(doc["archives"]) == set(ROLES), "group count")
    counts = Counter()
    with ExitStack() as stack:
        bundles = {}
        names = {role: [] for role in ROLES}
        for task, refs in sorted(doc["tasks"].items()):
            require(re.fullmatch(r"LIRAE-USC-T(?:[0-9]{2}|NA)(?:-P[0-9]{2})?", task) and
                    set(refs) == set(ROLES), "task name or roles")
            for role, ref in refs.items():
                extension = ".zip" if "inside" in ref else ".json"
                expected = GIT_ROOT + task.lower() + "/" + role + extension
                require(ref["path"] == expected and 0 < ref["bytes"] <= 4 * 1024 * 1024,
                        "unexpected Git path or size")
                names[role].append(expected)
        if checkout is None:
            for role in ROLES:
                path = base / (role + ".zip")
                packed = path.read_bytes()
                check(packed, doc["archives"][role])
                bundle = stack.enter_context(zipfile.ZipFile(io.BytesIO(packed)))
                require(bundle.namelist() == names[role], "outer archive members")
                bundles[role] = bundle
        else:
            checkout = checkout.resolve(strict=True)
        for task, refs in sorted(doc["tasks"].items()):
            groups = {}
            for role in ROLES:
                ref = refs[role]
                name = ref["path"]
                if checkout is None:
                    member = bundles[role].getinfo(name)
                    require(member.file_size == ref["bytes"] and stat.S_ISREG(member.external_attr >> 16),
                            "outer member")
                    data = bundles[role].read(member)
                else:
                    path = checkout / name
                    require(path.resolve(strict=True) == path and stat.S_ISREG(path.lstat().st_mode)
                            and path.stat().st_size == ref["bytes"], "checkout file")
                    data = path.read_bytes()
                groups[role] = unpack(data, ref, role)
                counts[role] += len(groups[role])
            check_case(task, groups, counts)
    require(counts == {"sections": 60077, "spans": 60068, "entities": 60068,
                       "full_text": 59940, "excerpts": 128, "unindexed": 179,
                       "abstentions": 9}, "unexpected source coverage")
    print("Verified 282 historical files from", "Git" if checkout else "the Hub archives")
    print(json.dumps(dict(counts), sort_keys=True))
    print("These are inventory records. All admission and formalization flags are false.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("index_sha256")
    parser.add_argument("--checkout", type=Path, help="root of the matching ipfs_datasets_py source tree")
    args = parser.parse_args()
    verify(Path(__file__).resolve().parent, args.index_sha256, args.checkout)
