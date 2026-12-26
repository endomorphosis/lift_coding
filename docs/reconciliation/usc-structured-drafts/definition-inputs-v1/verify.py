"""Verify the co-located draft archive offline. No archive members are executed or extracted."""
from pathlib import Path, PurePosixPath
import hashlib
import io
import json
import stat
import re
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


def verify_pilot(doc, z):
    def load(name):
        return decode(z.read(name))

    def blocked(record):
        return (record["training_mask"] == 0 and record["evaluation_gold_mask"] == 0
                and all(type(record[k]) is int for k in ("training_mask", "evaluation_gold_mask")))

    group = doc["title10"]
    manual = load(group["observation"])
    require(manual["cohort_id"] == "retained-official-2024-title10-three-source/v1" and
            manual["interpretation_review"] == manual["scope_applicability_review"] == "pending"
            and manual["governing_edition"] is None and manual["governing_definition_use"] is None
            and blocked(manual), "open interpretation")
    require(len(manual["files"]) == len(group["packet"]) == 15, "packet size")
    for label, member in group["packet"].items():
        ref = manual["files"][label]
        recorded = doc["members"][member]["source"]
        require(all(recorded[k] == ref[k] for k in ("bytes", "sha256")), "packet file reference")

    def packet(name):
        return load(group["packet"][name])

    rows = packet("original-parent-selected-rows.json")["rows"]
    selected = packet("7214-selected-parent-rows.json")["rows"]
    require(len(rows) == 3 and len(selected) == 1 and selected[0] == rows[2], "row selection")
    witness = packet("7214-lexical-anchor-offsets.json")
    selector = witness["source_selector"]
    origin = selector["coordinate_origin"]
    require(origin["raw_html_byte_mapping_verified"] is False and
            origin["parquet_file_byte_mapping_verified"] is False, "coordinate domain")
    require(selector["source_identity"]["file_sha256"] ==
            digest(z.read(group["packet"]["retained-parent-source-documents.parquet"])), "parent file")
    view = packet("7214-parent-text-views.json")["views"][0]["text_view"]
    require(view["view_sha256"] == selector["view_sha256"] and selector["row_ordinal"] == 2
            and rows[2]["raw_row_sha256"] == manual["selected_complete_row_sha256"], "view reference")
    text = rows[2]["raw_row"]["text"]
    encoded = text.encode("utf-8")

    def check_slice(record, label):
        start, stop = record["char_start"], record["char_end"]
        require(0 <= start < stop <= len(text) and text[start:stop] == label, "character range")
        require(record["utf8byte_start"] == len(text[:start].encode("utf-8"))
                and record["utf8byte_end"] == len(text[:stop].encode("utf-8"))
                and encoded[record["utf8byte_start"]:record["utf8byte_end"]] == label.encode("utf-8")
                and digest(label.encode("utf-8")) == record["text_sha256"], "UTF-8 range")

    check_slice(selector, selector["text"])
    require(manual["paragraph_sha256"] == selector["text_sha256"] and
            manual["source_selector_sha256"] == selector["selector_sha256"], "paragraph")
    require(len(witness["anchors"]) == manual["lexical_anchors_checked"] == 11 and
            len(witness["open_context_slots"]) == len(witness["open_lexical_issues"]) == 6
            and witness["interpretation_review"] == "pending" and blocked(witness), "anchor population")
    for item in witness["anchors"]:
        local = item["local_anchor"]
        check_slice(item, local["text"])
        require((item["char_start"], item["char_end"]) ==
                (local["start"] + selector["char_start"], local["end"] + selector["char_start"]),
                "relative anchor")
    guide_counts = {"101": 560, "7213": 26, "7214": 41}
    for row, (section, count) in zip(rows, guide_counts.items()):
        body = row["raw_row"]
        original = digest(z.read(group["html"][section]))
        require(body["legal_id"] == "usc:us:10:" + section and
                body["raw_html_sha256"] == original, "historical document")
        first, second = group["guide_copies"][section]
        require(first != second and z.read(first) != z.read(second), "distinct wire copies")
        bundle = load(first)
        require(bundle == load(second) and original.encode() in z.read(first), "guide copies")
        require(bundle["manifest"]["status"] == "blank_bundle_not_a_review"
                and len(bundle["guides"]) == count, "blank guides")
        require(len({row["record_cid"] for row in bundle["guides"]}) == count, "guide IDs")
        for guide in bundle["guides"]:
            decl = guide["response_template"]["reviewer_declaration"]
            require(guide["status"] == "blank_not_a_review" and blocked(guide)
                    and set(decl) == {"identity_evidence_refs", "independence_evidence_refs",
                                     "issued_at_utc", "principal_id", "role"}
                    and all(v is None for v in decl.values()), "blank reviewer fields")

    require(len(doc["graphs"]) == 12, "bundle count")
    totals = [0, 0]
    for name, files in doc["graphs"].items():
        manifest = load(files["manifest.json"])
        snapshot = load(files["snapshot.json"])
        for item in (manifest, snapshot):
            require(item["admitted"] is False and item["formalized"] is False, "graph authority")
        require(set(manifest["files"]) == {"nodes.parquet", "edges.parquet", "snapshot.json"},
                "graph manifest")
        for label, ref in manifest["files"].items():
            body = z.read(files[label])
            require(len(body) == ref["size_bytes"] and digest(body) == ref["sha256"], "graph bytes")
        for i, role in enumerate(("nodes", "edges")):
            count = len(snapshot[role])
            require(count == manifest[role[:-1] + "_count"] ==
                    manifest["files"][role + ".parquet"]["row_count"], "graph count")
            totals[i] += count
    require(totals == [227, 485], "row observations")
    original = z.read(doc["graphs"]["historical-definition-A"]["nodes.parquet"])
    altered = z.read(doc["negative_control"])
    require(original.startswith(b"PAR1") and altered == b"Q" + original[1:], "negative control")

    tagged = doc["tagged"]
    require(len(tagged) == len(set(tagged)) == 9, "tagged input count")
    local_roots = [("/" + part + "/").encode() for part in ("home", "tmp", "Users", "mnt")]
    embedded = 0
    seen = set()
    for name in tagged:
        row = doc["members"][name]
        if "lineage_scope" in row:
            scope = row["lineage_scope"]
            require(scope["actual_reviews"] == scope["signatures_created"] == 0 and blocked(scope)
                    and scope["no_alternative_selected"] is True and scope["meaning_verified"] is False,
                    "replay status")
        payload = z.read(name)
        declared = row["embedded"]
        counts = {}
        for match in re.finditer(rb'\{"type":"bytes","value":"([0-9a-f]*)"\}', payload):
            content = bytes.fromhex(match[1].decode("ascii"))
            identity = digest(content)
            counts[identity] = counts.get(identity, 0) + 1
            if content.lstrip().startswith((b"[", b"{")):
                decode(content)
            else:
                require(content.lstrip().startswith(b"<"), "embedded content")
            require(all(prefix not in content for prefix in local_roots), "embedded path")
            embedded += 1
        require(counts == {ref["portable"]: ref["occurrences"] for ref in declared.values()}
                and sum(counts.values()) == payload.count(b'"type":"bytes"'), "embedded inventory")
        seen.update(declared)
    require(embedded == 318 and len(seen) == 59, "embedded identities")
    print("Verified 627 blank guides, 11 text anchors, 12 graph bundles and 9 tagged inputs.")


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
        verify_pilot(doc, z)
    print("Verified", len(inventory), "members. Archive checks convey no legal approval.")


if __name__ == "__main__":
    if len(sys.argv) != 2:
        raise SystemExit("Supply the pinned SHA-256 of index.json as the only argument.")
    verify(Path(__file__).resolve().parent, sys.argv[1])
