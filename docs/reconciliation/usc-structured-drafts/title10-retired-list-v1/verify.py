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


def canonical(value):
    return json.dumps(value, ensure_ascii=False, sort_keys=True, separators=(",", ":")).encode()


def unadmitted(record):
    return all(type(record[key]) is int and record[key] == 0
               for key in ("training_mask", "evaluation_gold_mask"))


def check_recipe(recipe, reading, source):
    require(recipe["schema"] == "legal-ir-parent-correspondence-materialization-recipe/v1"
            and recipe["alternative_id"] == "full_b_v02:" + reading + "_list"
            and recipe["interpretation_status"] == "authored_unreviewed_correspondence"
            and recipe["status"] == "data_only_recipe_awaiting_genuine_scope_report_not_an_API_request"
            and recipe["scope_report_full_canonical_sha256"] is None
            and recipe["selected_meaning"] is None and recipe["legal_authority"] is False
            and unadmitted(recipe), "mapping draft status")
    require(type(recipe["unresolved_issues_preserved"]) is int and
            recipe["unresolved_issues_preserved"] == 6 and
            all(type(n) is int for n in recipe["expected_counts"].values())
            and recipe["expected_counts"] == {
        "source_anchors": 11, "typed_targets": 57, "proposed_links": 9,
        "source_linked": 9, "authored_scaffolding": 48,
    }, "mapping counts")
    for name in ("relational_report", "relational_request"):
        ref = recipe[name]
        require(re.fullmatch(r"localpath-sha256-[0-9a-f]{64}", ref["path"])
                and re.fullmatch(r"[0-9a-f]{64}", ref["sha256"])
                and type(ref["bytes"]) is int and ref["bytes"] > 0, "portable reference")
    rows = recipe["source_rows_by_declaration_path"]
    require(len(rows) == len({r["declaration_path"] for r in rows}) == 11, "source anchors")
    forward = []
    for row in rows:
        anchor = row["expected_local_anchor"]
        start, end = anchor["start"], anchor["end"]
        require(anchor["origin"] == "source" and anchor["offset_unit"] == "unicode_character_half_open"
                and type(start) is type(end) is int and 0 <= start < end <= len(source)
                and source[start:end] == anchor["text"], "anchor coordinates")
        require((row["disposition"] == "proposed_mapping") == bool(row["targets"]),
                "mapping disposition")
        forward.extend((row["declaration_path"], canonical(t)) for t in row["targets"])
    require([r["disposition"] for r in rows] ==
            ["literal_accounting"] + ["proposed_mapping"] * 4 + ["unresolved"] * 6,
            "unresolved anchors")
    reverse = []
    typed = recipe["typed_rows"]
    require(len(typed) == len({canonical(row["target"]) for row in typed}) == 57,
            "target inventory")
    for row in typed:
        require(row["disposition"] == ("source_linked" if row["source_paths"] else "authored_scaffolding"),
                "target disposition")
        reverse.extend((path, canonical(row["target"])) for path in row["source_paths"])
    require(len(forward) == len(set(forward)) == 9 and sorted(forward) == sorted(reverse)
            and sum(bool(row["source_paths"]) for row in typed) == 9, "inverse mapping")


def check_drafts(doc, z):
    def load(name):
        return decode(z.read("b/" + name + ".json"))

    require(doc["schema"] == "title10-retired-list-draft-links/v1"
            and doc["selected_interpretation"] is None, "unselected drafts")
    scope = load("source-scope-request")
    text = scope["source_text"]
    require(text.startswith("(b) ") and len(text) == 327 and scope["context"] == {
        "text": "", "bindings": {}, "role": "required_unavailable", "sha256": digest(b""),
    }, "source and unavailable context")
    intent = load("link-intents")
    require(intent["status"] == "authored_link_intents_only_not_a_correspondence_API_request"
            and intent["semantic_correspondence_verified"] is False
            and intent["source_bound"] is False and intent["selected_alternative"] is None
            and len(intent["core_occurrence_intents"]) == 4
            and len(intent["unresolved_issue_link_intents"]) == 5
            and all(r["issue_remains_unresolved"] is True for r in intent["unresolved_issue_link_intents"]),
            "earlier intents")
    witnesses = [load("lexical-initial"), load("lexical-followup")]
    for w in witnesses:
        left, right = w["local_char_range"]
        first, last = w["local_utf8_range"]
        require(type(left) is type(right) is type(first) is type(last) is int and
                (left, right, first, last) == (240, 255, 242, 257)
                and w["status"] == "candidate_literal_geometry_only"
                and w["literal"] == text[left:right] == "warrant officer"
                and text.encode()[first:last] == w["literal"].encode()
                and first == len(text[:left].encode()) and last == len(text[:right].encode())
                and digest(w["literal"].encode()) == w["literal_sha256"], "local witness")
        require(unadmitted(w) and all(x is False for x in w["authority"].values())
                and all(type(w[k]) is int and w[k] == 0 for k in ("consumer_mask", "semantic_mask"))
                and w["typed_correspondence_authored"] is False
                and w["statutory_distinct_use_verified"] is False
                and w["selected_interpretation"] is None, "witness limits")
    initial, later = witnesses
    require(later["previous_private_parent_manifest_cid"] == initial["original_parent_manifest_cid"]
            and all(later[k] == v for k, v in initial.items()
                    if k not in ("original_parent_manifest_cid", "schema")), "witness history")
    paths = set()
    for reading in ("de_dicto", "de_re"):
        recipe = load(reading + "-mapping-draft")
        check_recipe(recipe, reading, text)
        for section in ("b", "c"):
            name = section + "/" + reading + ".lean.DATA"
            program = z.read(name).decode()
            obligation = 'i.modal "deontic:O"'
            binder = "∃ v1 : Entity"
            require(program.count(obligation) == 1 and program.count(binder) == 1
                    and (program.index(obligation) < program.index(binder)) == (reading == "de_dicto"),
                    "operator order")
            paths.add(name)
    links = doc["earlier_correspondence"]
    require(len(links) == len({r["prior_member"] for r in links}) == 5
            and {r["formula_member"] for r in links} == paths, "five report links")
    require(sorted(r["formula_member"] for r in links) == sorted([*paths, "b/de_dicto.lean.DATA"])
            and all(r["unresolved"] == (6 if r["formula_member"].startswith("b/") else 24)
                    for r in links), "record lineage")
    require(len({digest(z.read(path)) for path in paths}) == 4, "different bodies")
    return scope


def check_prior(doc, z, directory):
    refs = doc["source_package"]
    index = (directory / "index.json").read_bytes()
    check(index, refs["index"], "earlier index")
    ledger = decode(index)
    payload = (directory / "drafts.zip").read_bytes()
    check(payload, refs["archive"], "earlier archive")
    require(ledger["archive"] == refs["archive"] and ledger["authority"] is False,
            "earlier archive identity")
    used = set()
    with zipfile.ZipFile(io.BytesIO(payload)) as prior:
        require(prior.namelist() == sorted(ledger["members"]), "earlier member list")
        for link in doc["earlier_correspondence"]:
            path = link["prior_member"]
            entry = ledger["members"][path]
            require(entry["source"] == link["correspondence_source"]
                    and entry["distributed"] == link["correspondence_distributed"],
                    "earlier identities")
            content = prior.read(path)
            check(content, entry["distributed"], "earlier correspondence")
            record = decode(content)
            request = record["request"]
            fragment = record["relational_fragment"]
            section, name = link["formula_member"].split("/")
            reading = name.removesuffix(".lean.DATA")
            expected = ("full_b_v02:" if section == "b" else "") + reading + "_list"
            require(link["id"] == expected == record["alternative_id"] == request["alternative_id"],
                    "reading identity")
            require(record["selected_interpretation"] is None and record["source_bound"] is False
                    and unadmitted(record) and unadmitted(fragment)
                    and all(v is False for v in record["authority"].values())
                    and all(v is False for v in fragment["authority"].values())
                    and fragment["native_build_executed"] is False
                    and fragment["source_bound"] is False, "earlier authority")
            require(link["scope_canonical_sha256"] == request["scope_report_sha256"]
                    and link["report_canonical_sha256"] == request["relational_report_sha256"]
                    and len(record["retained_unresolved"]) == link["unresolved"],
                    "earlier recorded references")
            original = fragment["request_raw_utf8"].encode()
            require(digest(original) == fragment["request_sha256"]
                    and decode(original) == fragment["request"], "typed request")
            require(digest(canonical(fragment["typed_expression"])) ==
                    link["typed_expression_sha256"] == fragment["typed_expression_sha256"],
                    "typed expression")
            require(fragment["lean_body"].encode() == z.read(link["formula_member"]),
                    "Lean fragment")
            scope = record["source_scope"]["scope_request"]
            text = scope["source_text"]
            require(text.startswith("(" + section + ") ") and
                    digest(text.encode()) == link["source_text_sha256"], "source identity")
            if section == "c":
                continue
            require(scope == decode(z.read("b/source-scope-request.json")), "common source")
            draft = decode(z.read("b/" + reading + "-mapping-draft.json"))
            # The second de dicto run has different report pins. The formula
            # text alone is insufficient to attribute a draft to that run.
            if draft["relational_report_full_canonical_sha256"] != link["report_canonical_sha256"]:
                require(reading == "de_dicto", "different replay record")
                continue
            # The plan declares five counts. The later report stores four
            # and records the fifth as a disposition on the typed rows.
            counts = dict(record["counts"])
            require("source_linked" not in counts, "report count schema")
            counts["source_linked"] = sum(r["disposition"] == "source_linked"
                                          for r in request["typed_rows"])
            require(reading not in used and link["unresolved"] == 6 and
                    draft["expected_counts"] == counts, "unique recipe")
            require(draft["relational_request"]["sha256"] == fragment["request_sha256"]
                    and draft["relational_request"]["bytes"] == len(original)
                    and all(draft["relational_report"][k] == link["report_source"][k]
                            for k in ("sha256", "bytes")), "recipe inputs")
            require(request["typed_rows"] == draft["typed_rows"], "typed rows")
            observed = []
            for row in request["source_rows"]:
                anchor = row["anchor_mapping"]
                observed.append(dict(declaration_path=anchor["declaration_path"],
                                     expected_local_anchor=anchor["local_anchor"],
                                     targets=row["targets"], disposition=row["disposition"],
                                     rationale=row["rationale"]))
            require(observed == draft["source_rows_by_declaration_path"], "source rows")
            used.add(reading)
    require(used == {"de_dicto", "de_re"}, "both historical mapping recipes")
    print("Matched all five earlier reports and both draft mappings.")


def verify(directory, expected, earlier=None):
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
        require(len(inventory) == 10, "ten drafts")
        check_drafts(doc, z)
        if earlier is not None:
            check_prior(doc, z, earlier)
    print("Verified", len(inventory), "members. Archive checks convey no legal approval.")


if __name__ == "__main__":
    if len(sys.argv) not in (2, 3):
        raise SystemExit("Supply the SHA-256 of index.json and an optional earlier archive directory.")
    verify(Path(__file__).resolve().parent, sys.argv[1],
           Path(sys.argv[2]) if len(sys.argv) == 3 else None)
