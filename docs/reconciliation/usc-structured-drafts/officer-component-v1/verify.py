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



def read(p, size_limit):
    import os

    path = p.absolute()
    info = path.lstat()
    require(path.resolve() == path and stat.S_ISREG(info.st_mode) and info.st_size <= size_limit,
            "regular input within bounds")

    def key(st):
        return (st.st_dev, st.st_ino, st.st_mode, st.st_nlink, st.st_uid, st.st_gid,
                st.st_size, st.st_mtime_ns, st.st_ctime_ns)

    with os.fdopen(os.open(path, os.O_RDONLY | os.O_NOFOLLOW | os.O_NONBLOCK), "rb") as f:
        require(key(info) == key(os.fstat(f.fileno())), "path changed before read")
        body = f.read(info.st_size + 1)
        require(len(body) == info.st_size and key(info) == key(os.fstat(f.fileno())) == key(path.lstat()),
                "path changed during read")
    return body


def check_ref(ref, datum):
    require(ref["record_cid"] == datum["record_cid"] and ref["schema"] == datum["schema"]
            and ref["sha256"] == digest(canonical(datum)), "detached reference")


def check_slice(raw, bounds, text, sha):
    left, right = bounds["start_char"], bounds["end_char"]
    first, last = bounds["start_utf8"], bounds["end_utf8"]
    view = raw.decode("utf-8")
    require(all(type(n) is int for n in (left, right, first, last))
            and 0 <= left < right <= len(view) and 0 <= first < last <= len(raw)
            and view[left:right] == text and raw[first:last] == text.encode("utf-8")
            and len(view[:left].encode("utf-8")) == first and digest(raw[first:last]) == sha,
            "character and UTF-8 coordinates")


def check_drafts(doc, members):
    def load(path):
        return decode(members[path])

    component = load("candidate_component.json")
    require(component["schema"] == "legal-p1-source-only-connected-candidate/v1"
            and component["status"] == "proposed_for_review_not_selected_or_qualified"
            and component["proposed_shared_term"] == "officer"
            and all(component[k] is False for k in ("complete_meaning_unit_verified",
                                                    "governing_applicability_verified",
                                                    "source_semantics_verified"))
            and all(type(component[k]) is int and component[k] == 0
                    for k in ("semantic_graph_assertions", "typed_meaning_targets",
                              "independent_reviews", "native_Lean_builds")), "proposal status")
    expected = [("101", i) for i in range(48, 52)] + [("7213", 9), ("7214", 9)]
    roles = [component["scope_context_candidate"], component["definition_candidate"],
             *component["adjacent_definition_context_candidates"], *component["actual_source_norm_candidates"]]
    ids = [("usc:us:10:" + section, number) for section, number in expected]
    subjects = load("review_subjects.json")
    for rows in (roles, subjects):
        require([(r["legal_id"], r["block_index"]) for r in rows] == ids
                and all(type(r["block_index"]) is int for r in rows), "six source roles")
    require(doc["connected_candidate_sha256"] == digest(members["candidate_component.json"])
            == "b3d16e3ff61d3342f8c9057df4cf6e3665210b440f13f1e261bcd9124783750e", "original proposal")

    inventory = load("source_inventory.json")
    current = inventory["official_page_candidates"]
    require(len(current) == 3, "page inventory")
    occurrences = {}
    for page, section, blocks in zip(current, ("101", "7213", "7214"), (560, 26, 41), strict=True):
        name = "official-2024-" + section + "/"
        view = members[name + "complete-normalized-view.txt"]
        desc = load(name + "acquisition-descriptor.json")
        normalized = page["normalized_view"]
        source = doc["earlier_members"][name + "source.html"]
        require(page["legal_id"] == desc["legal_id"] == "usc:us:10:" + section
                and page["proposed_edition"] == desc["edition"] == 2024
                and desc == page["acquisition_descriptor"]
                and normalized["html_sha256"] == page["raw_sha256"] == desc["raw_sha256"] == source["sha256"]
                and desc["raw_bytes"] == source["bytes"] == page["raw_bytes"]
                and digest(view) == normalized["document_text_sha256"]
                and len(view) == normalized["utf8_bytes"]
                and len(view.decode()) == normalized["unicode_code_points"]
                and page["whole_page_blocks"] == blocks, "page or source identity")
        require(all(page[k] is False for k in ("source_meaning_reviewed", "selected_or_admitted",
                                               "governing_applicability_verified")), "page status")
        for subject in (s for s in subjects if s["legal_id"] == page["legal_id"]):
            ordinal = subject["block_index"]
            base = name + f"block-{ordinal:04d}-"
            rec = load(base + "exact-source-records.json")
            unit, occurrence, context = rec["unit"], rec["occurrence"], rec["context"]
            require(subject["review_status"] == "pending_no_review" and unadmitted(subject)
                    and occurrence == subject["source_occurrence"] and rec["context"] == subject["context"]
                    and context["availability"] == "required_unavailable"
                    and occurrence["source_version_cid"] == page["source_version"]["record_cid"]
                    == subject["source_version_cid"], "pending occurrence")
            check_slice(view, occurrence, occurrence["span_text"], occurrence["span_sha256"])
            require(unit["ordinal"] == ordinal and unadmitted(unit)
                    and unit["meaning_target"] is None and unit["formal_outputs"] == []
                    and unit["semantic_assertions"] == [] and unit["authority"]
                    and all(v is False for v in unit["authority"].values()), "unit authority")
            check_ref(unit["source_occurrence_ref"], occurrence)
            check_ref(unit["source_version_ref"], page["source_version"])
            guide = load(base + "original-guide.json")
            check_ref(subject["guide_ref"], guide)
            check_ref(guide["context_ref"], context)
            check_ref(guide["source_occurrence_ref"], occurrence)
            require(guide["status"] == "blank_not_a_review" and guide["unresolved"] is True
                    and guide["authority"] and all(v is False for v in guide["authority"].values())
                    and unadmitted(guide) and guide["subject_ref"]["index"] == ordinal
                    and guide["subject_ref"]["sha256"] == digest(canonical(unit)), "guide identity")
            require(subject["blank_draft"] == base + "blank-review-draft.json", "draft reference")
            draft = load(subject["blank_draft"])
            require(draft == {**guide["response_template"],
                              "bundle_sha256": page["review_bundle_canonical_sha256"]}
                    and all(v is None for v in draft["reviewer_declaration"].values())
                    and all(v is None for v in draft["exposure_declaration"].values()), "blank form")
            answers = draft["source_answers"] + draft["meaning_proposals"]
            require((len(draft["source_answers"]), len(draft["meaning_proposals"])) == (7, 8)
                    and [a["question_id"] for a in answers] == guide["unanswered_question_ids"]
                    and len(set(guide["unanswered_question_ids"])) == 15
                    and all(a["disposition"] is a["finding"] is a["rationale"] is None
                            and a["evidence_refs"] == a["unresolved_requirements"] == [] for a in answers),
                    "unanswered questions")
            occurrences[section, ordinal] = occurrence
    require(set(occurrences) == set(expected), "expected occurrence set")
    require(len({row["record_cid"] for row in occurrences.values()}) == 6, "duplicate source occurrence")
    check_history(load, members, occurrences, inventory["historical_sources"])


def check_history(load, members, observed, old_pages):
    prefix = "historical/"
    rows = [decode(line) for line in members[prefix + "nine-original-candidate-review-inputs.jsonl"].splitlines()]
    require([u["queue_ordinal"] for u in rows] == [408, 409, 410, 411, 413, 414, 415, 416, 417],
            "historical population")
    for u in rows:
        require(unadmitted(u) and u["independently_reviewed"] is u["Lean_admitted"] is False
                and u["meaning_target"] is None and u["semantic_assertions"] == u["model_formal_outputs"] == []
                and digest(u["source_text"].encode()) == u["source_text_sha256"], "historical candidate")
    requests = load(prefix + "selected-original-review-requests.json")
    contexts = load(prefix + "selected-original-context-records.json")
    comparisons = load("source_comparisons.json")
    require(len(comparisons) == len(requests) == len(old_pages) == 2 and len(contexts) == 4,
            "two historical observations")
    for i, section in enumerate(("7213", "7214")):
        number = 409 + i
        old = load(prefix + f"request-{number}-source-records.json")
        unit, version = old["original_unit"], old["version"]
        page, request, comparison = old_pages[i], requests[i], comparisons[i]
        fresh = observed[section, 9]
        require(unit == rows[i + 1] == page["original_unit"] and version == page["source_version"]
                and request["queue_ordinal"] == page["queue_ordinal"] == number
                and version["edition"] == "not_declared_in_source_artifact", "original request identity")
        check_ref(unit["request_ref"], request)
        check_ref(unit["source_version_ref"], version)
        occurrence, context = contexts[2 * i:2 * i + 2]
        check_ref(unit["context_ref"], context)
        check_ref(unit["occurrence_ref"], occurrence)
        require(request["context_cid"] == context["record_cid"] and context["availability"] == "required_unavailable"
                and request["source_occurrence_cid"] == occurrence["record_cid"]
                and request["status"] == "pending_independent_source_and_context_evidence_review"
                and all(request[k] is False for k in ("admitted", "proof_authority", "source_review_completed",
                                                       "training_qualified", "independently_reviewed")),
                "pending original request")
        path = prefix + f"request-{number}-complete-parent.txt"
        parent = members[path]
        require(page["complete_source_file"] == path
                and digest(parent) == version["extracted_view"]["sha256"]
                and parent.decode() == old["complete_occurrence"]["span_text"], "historical parent")
        check_slice(parent, unit["geometry"], unit["source_text"], unit["source_text_sha256"])
        check_slice(parent, occurrence, occurrence["span_text"], occurrence["span_sha256"])
        require(occurrence["source_version_cid"] == version["record_cid"] == comparison["historical_source_version_cid"]
                and fresh["source_version_cid"] == comparison["fresh_source_version_cid"] != version["record_cid"]
                and comparison["legal_id"] == "usc:us:10:" + section
                and comparison["historical_queue_ordinal"] == number
                and comparison["literal_paragraph_equal"] is True
                and comparison["historical_governing_correspondence_verified"] is comparison["same_source_version_claimed"] is False
                and occurrence["span_sha256"] == fresh["span_sha256"] == comparison["paragraph_sha256"]
                and occurrence["span_text"] == fresh["span_text"] == unit["source_text"]
                and comparison["historical_geometry"] == unit["geometry"]
                and comparison["fresh_geometry"] == {k: fresh[k] for k in ("start_char", "start_utf8", "end_char", "end_utf8")}
                and fresh["start_utf8"] != occurrence["start_utf8"], "different versions and equal paragraphs")


def check_prior(doc, members, archives):
    external = {}
    for key, path in zip(("definition-inputs-v1", "structural-history-v1"), archives, strict=True):
        raw = read(path, 64 << 20)
        check(raw, doc["earlier_archives"][key], key)
        with zipfile.ZipFile(io.BytesIO(raw)) as z:
            for name, ref in doc["earlier_members"].items():
                if ref["archive"] != key:
                    continue
                info = z.getinfo(ref["member"])
                require(info.file_size == ref["bytes"] <= 8 << 20 and stat.S_ISREG(info.external_attr >> 16),
                        "external member bounds")
                external[name] = z.read(info)
                check(external[name], ref, name)
    require(len(external) == 9, "prior files")
    pages = decode(members["source_inventory.json"])["official_page_candidates"]
    for page in pages:
        section = page["legal_id"].split(":")[-1]
        prefix = "official-2024-" + section + "/"
        bundle = decode(external[prefix + "review-bundle.json"])
        sampling = bundle["sampling_report"]
        require(digest(canonical(bundle)) == page["review_bundle_canonical_sha256"]
                and digest(canonical(sampling)) == page["whole_sampling_report_canonical_sha256"]
                and digest(external[prefix + "source.html"]) == page["raw_sha256"]
                and len(bundle["guides"]) == page["whole_page_blocks"], "review bundle")
        if section == "101":
            context = decode(members[prefix + "source-context-index.json"])
            require(digest(canonical(sampling["document_view_report"])) == context["full_document_view_sha256"],
                    "original view")
            for draft in context["source_only_blank_drafts"]:
                guide = bundle["guides"][draft["block_index"]]
                require(all(guide[key] == draft[key] for key in ("subject_ref", "context_ref", "source_occurrence_ref"))
                        and guide["question_catalog_ref"] == context["question_catalog_ref"],
                        "original handoff selection")
            population = decode(external[prefix + "actual-zero-response-population.json"])
            require(population["response_count"] == 0 and population["subject_count"] == 560
                    and population["review_completed"] is False and unadmitted(population)
                    and population["bundle_sha256"] == page["review_bundle_canonical_sha256"], "zero responses")
        else:
            require(decode(external[prefix + "sampling-report.json"]) == sampling, "sampling report")
        records = {row["record_cid"]: row for row in sampling["records"]}
        require(len(records) == len(sampling["records"]), "duplicate record")
        for subject in decode(members["review_subjects.json"]):
            if subject["legal_id"] != page["legal_id"]:
                continue
            n = subject["block_index"]
            base = prefix + f"block-{n:04d}-"
            require(bundle["guides"][n] == decode(members[base + "original-guide.json"]), "original guide")
            scoped = decode(members[base + "exact-source-records.json"])
            for value in scoped.values():
                require(records[value["record_cid"]] == value, "original record")
    print("Matched nine earlier members, including three pages and 627 guide positions.")


def verify(directory, expected, archives):
    raw = read(directory / "index.json", 128 << 10)
    require(digest(raw) == expected, "index pin")
    doc = decode(raw)
    require(doc["schema"] == "title10-source-component-history/v1"
            and doc["status"] == "historical-drafts-only" and doc["authority"] is False
            and type(doc["approval_count"]) is int and doc["approval_count"] == 0
            and doc["selected_interpretation"] is None, "status")
    inventory = doc["members"]
    require(len(inventory) == 36 and len(doc["earlier_members"]) == 9, "population")
    zipped = read(directory / "drafts.zip", 2 << 20)
    check(zipped, doc["archive"], "ZIP")
    data = {}
    with zipfile.ZipFile(io.BytesIO(zipped)) as z:
        require(z.namelist() == sorted(inventory), "member list or order")
        require(sum(e.file_size for e in z.infolist()) <= 1 << 20, "member total")
        for e in z.infolist():
            name = e.filename
            require(name == e.orig_filename and re.fullmatch(r"[a-z0-9_.-]+(?:/[a-z0-9_.-]+)?", name)
                    and not {"..", "."}.intersection(PurePosixPath(name).parts)
                    and e.flag_bits == 0 and stat.S_ISREG(e.external_attr >> 16)
                    and e.compress_type == zipfile.ZIP_DEFLATED, "member type or path")
            require(0 < e.file_size <= 128 << 10, "member size")
            data[name] = z.read(e)
            check(data[name], inventory[name], name)
            if name.endswith(".json"):
                decode(data[name])

    check_drafts(doc, data)
    context = decode(data["official-2024-101/source-context-index.json"])
    inventory_row = decode(data["source_inventory.json"])["official_page_candidates"][0]
    require(context["source_bytes_sha256"] == inventory_row["raw_sha256"]
            and context["bundle_full_canonical_sha256"] == inventory_row["review_bundle_canonical_sha256"]
            and context["synthetic_diagnostics_are_actual_reviews"] is False
            and context["complete_sampler_report_sha256"] == inventory_row["whole_sampling_report_canonical_sha256"]
            and [s["block_index"] for s in context["source_only_blank_drafts"]] == [48, 54]
            and all(s["subject_ref"]["index"] == s["block_index"]
                    and s["file"] == "block-%04d-blank-review-draft.json" % s["block_index"]
                    for s in context["source_only_blank_drafts"]),
            "section 101 context")
    if archives:
        check_prior(doc, data, archives)
    print("Verified 36 records, six unanswered forms, two distinct uses and two literal comparisons.")
    print("No legal interpretation or governing edition has been approved.")


if __name__ == "__main__":
    if len(sys.argv) not in (2, 4):
        raise SystemExit("Supply the index SHA-256 and optionally both earlier ZIPs in the documented order.")
    verify(Path(__file__).resolve().parent, sys.argv[1], [Path(v) for v in sys.argv[2:]])
