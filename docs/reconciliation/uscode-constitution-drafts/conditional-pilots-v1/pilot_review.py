"""Read the pinned Dec 20 drafts using only the standard library. No network or model loads."""
from pathlib import Path, PurePosixPath
import argparse
import hashlib
from collections import Counter
import gzip
import io
import json
import os
import re
import stat
import sys
import zipfile

BASE_DIR = Path(__file__).resolve().parent
INDEX_PIN = "425697b102601a5c35b5c362cbe46014bced4e3dbaf0889cfbae1ef5a4c51c9e"
INDEX_SIZE = 981645
ALLOWED_PACKS = {"clauses.zip", "readings.zip", "model-drafts.zip"}


def parse(raw):
    def mapping(pairs):
        result = dict(pairs)
        check(len(result) == len(pairs), "duplicate key")
        return result

    def reject(value):
        raise ValueError("invalid JSON number")

    return json.loads(raw.decode("utf-8"), parse_constant=reject, object_pairs_hook=mapping)


def fingerprint(raw):
    return hashlib.sha256(raw).hexdigest()


def checked(path, size, expected):
    check(stat.S_ISREG(path.lstat().st_mode) and path.stat().st_size == size, path.name)
    with path.open("rb") as fh:
        raw = fh.read(size + 1)
    check(len(raw) == size and fingerprint(raw) == expected, path.name)
    return raw


def safe(name):
    parts = name.split("/")
    check(len(name) <= 250 and len(parts) >= 2, "path depth")
    check(all(re.fullmatch("[A-Za-z0-9][A-Za-z0-9._-]*", p) and not p.endswith(".")
              for p in parts), "unsafe archive path")
    check(str(PurePosixPath(name)) == name, "path alias")


def index_and_bodies():
    index = parse(checked(BASE_DIR / "paths.json", INDEX_SIZE, INDEX_PIN))
    check(set(index["archives"]) == ALLOWED_PACKS, "archives")
    expected = {}
    for root, rec in index["repositories"].items():
        check(root in ("dataset", "model"), "unexpected source repository")
        for filename, item in rec["paths"].items():
            safe(filename)
            check(0 < item["bytes"] < 16000000 and re.fullmatch("[0-9a-f]{64}", item["sha256"]), "entry")
            if item["archive"] is None:
                check(root == "model" and item["role"] == "upstream", "unexpected external item")
                continue
            check(item["archive"] in ALLOWED_PACKS, "pack assignment")
            expected[root+"/"+filename] = item
    check(len(expected) == len({x.casefold() for x in expected}), "case collision")
    check(not any(x in expected for k in expected for x in map(str, PurePosixPath(k).parents)),
          "file and directory collision")
    found = {}
    for pack, record in index["archives"].items():
        raw = checked(BASE_DIR / pack, record["bytes"], record["sha256"])
        with zipfile.ZipFile(io.BytesIO(raw)) as z:
            check(len(z.infolist()) == record["count"], "member count")
            for info in z.infolist():
                path = info.filename
                check(path == info.orig_filename and path not in found and path in expected, "member names")
                item = expected[path]
                check(stat.S_ISREG(info.external_attr >> 16), "regular files only")
                check(item["archive"] == pack and info.file_size == item["bytes"], path)
                blob = z.read(info)
                check(len(blob) == item["bytes"] and fingerprint(blob) == item["sha256"], path)
                if path.endswith(".lean.gz"):
                    with gzip.GzipFile(fileobj=io.BytesIO(blob)) as archive:
                        content = archive.read(item["text_bytes"] + 1)
                    check(len(content) == item["text_bytes"] and fingerprint(content) == item["text_sha256"], path)
                found[path] = blob
    check(expected.keys() == found.keys(), "missing records")
    # Rejoin every Dec 20 path to the original upstream inventory, including prior parts.
    for repo, count in (("model", 8), ("dataset", 13)):
        desc = index["repositories"][repo]
        groups = desc["releases"]
        check(len(groups) == count, "release count")
        for release in groups:
            root = "releases/"+release+"/"
            doc = parse(found[repo+"/"+root+"index.json"])
            check(doc["schema"] == "uslm-pilot-file-inventory/v1" and doc["release"] == release
                  and doc["repository"] == desc["id"], "release inventory")
            entries = doc["inventory"].copy()
            check(sum(item["bytes"] for item in entries.values()) == doc["bytes"], "inventory total")
            for item in doc["prior_parts"]:
                check(item["path"] not in entries, "prior part")
                entries[item["path"]] = item
            check(set(entries) | {"index.json"} == {k[len(root):] for k in desc["paths"] if k.startswith(root)},
                  "release names")
            for name, item in entries.items():
                row = desc["paths"][root+name]
                check((item["bytes"], item["sha256"]) == (row["bytes"], row["sha256"]), name)
    return index, found


def reader(index, found):
    prefixes = {v:"dataset/releases/"+k+"/" for k,v in index["repositories"]["dataset"]["releases"].items()}

    def rows(k):
        key, suffix = k.split("/", 1)
        return [parse(line) for line in found[prefixes[key]+suffix+".jsonl"].splitlines()]

    return rows


def restore(directory, files):
    """Create one new directory below an existing private parent. Never reuse a destination."""
    destination = directory.absolute()
    check(destination.parent.is_dir() and destination.parent.resolve() == destination.parent, "parent path")
    destination.mkdir(mode=0o700, parents=False, exist_ok=False)
    for path, blob in files.items():
        safe(path)
        output = destination / path
        output.parent.mkdir(mode=0o700, parents=True, exist_ok=True)
        check(output.parent.resolve() == output.parent, "unsafe destination")
        with output.open("xb") as out:
            out.write(blob)
            out.flush()
            os.fsync(out.fileno())
        checked(output, len(blob), fingerprint(blob))
    # Keep the inputs inert. Never load a generated module, model, proof or executable.
    return {"files":len(files), "stored_bytes":sum(map(len, files.values()))}


# This section reads public prediction records, never a model or an executable.
WAYS = ("encode", "decode")
BASE = "numbered/full/development/"
VALID = "guard-feedback/clauses/validation"
G = "guard-feedback/inference/"
C = "closure-balanced/inference/"
WARM = "numbered/guard/development/warm-"
SCORES = (
    "guard-feedback/evaluation/observed",
    "closure-balanced/evaluation/width16-pairs",
    "closure-balanced/evaluation/width32-pairs",
    "numbered/guard/development/cases",
    BASE + "cases",
    "numbered-feedback/validation/cases",
)
FEEDBACK = "numbered-feedback/validation/predictions/"
# Prefix, cohort, expected arms, expected methods, presence of cycle attempts.
TRACES = (
    (C+"wide-pred-", "guard", "balanced ce", "free ranked rule", True),
    (C+"guard-balance-", "guard", "balanced", "free ranked rule", True),
    (C+"ablate-guard-", "guard", "balanced ce small_balanced", "free", False),
    (G+"free-", "guard", "ce half reward warm", "free", True),
    (G+"rank-", "guard", "ce half reward warm", "ranked rule concise", False),
    (G+"ablate-", "guard", "ce reward", "free", False),
    (WARM, "guard", "ordinal sorted", "free disabled", True),
    (BASE+"1-", "full", "ordinal sorted", "free", False),
    (BASE+"3-", "full", "ordinal sorted", "free disabled", True),
    (FEEDBACK, "full", "ordinal-blend ordinal-ce ordinal-reward sorted-blend sorted-ce sorted-reward", "free", True),
)


def check(condition, message):
    if not condition:
        raise ValueError(message)


def digest(text):
    check(type(text) is str and text != "", "empty or invalid text")
    return hashlib.sha256(text.encode("utf-8")).hexdigest()


def position(value, index):
    check(type(value) is int and value == index, "position")


def targets(read):
    """Match by historical ID and hashes. A guard input uses the projected term."""
    whole = read(BASE+"subjects")
    guard = read(VALID)
    linked = {}
    result = {}
    for key, rows, base, count in (("full", whole, BASE+"inputs-", 461), ("guard", guard, VALID+"-", 161)):
        texts, terms = [read(base+way) for way in WAYS]
        check(len(rows) == len(texts) == len(terms) == count, "cohort length")
        check(len({r["id"] for r in rows}) == count, "repeated source")
        current = []
        for i, (r, text, term) in enumerate(zip(rows, texts, terms)):
            name = r["id"]
            check(type(name) is str and name, "missing occurrence")
            if key == "full":
                position(r["row"], i)
                check((r["src"], r["dest"]) == (digest(text), digest(term)), "subject hashes")
                linked[name] = (text, term, r["cluster"])
            else:
                check(text == r["text"] == r["reconstruction"] and term == r["term"], "guard targets")
                check(linked[name] == (text, r["lean"], r["cluster"]), "full target join")
                check(r["split"] == "validation", "unexpected split")
            current.append((r, text, term))
        result[key] = current
    check(sum(r["lean"] != term for r, _, term in result["guard"]) == 38, "target projections")
    return result


def prediction(item, source, method, numbering):
    """Return a retained direct or return value, with None for a failed attempt."""
    check(item["target_access"] is False, "target access")
    check(item["input_sha256"] == digest(source), "prediction input")
    check(item.get("numbering") == numbering, "numbering")
    ended, generated = item["ended"], item["generated"]
    check(type(ended) is bool and type(generated) is bool, "status type")
    check(isinstance(item["tokens"], list) and all(type(t) is str for t in item["tokens"]), "tokens")
    if generated:
        expected = {"rule": "rules_only", "ranked": "constrained", "concise": "constrained"}.get(method, "generated")
        check(ended and item["status"] == expected, "success status")
        check(type(item["value"]) is str and item["value"], "generated value")
        return item["value"]
    expected = "invalid_prediction" if ended else "invalid_or_incomplete_output"
    check("value" not in item and item["status"] == expected, "failure status")
    return None


def observe(record, i, source, arms, methods, cycles, numbered):
    position(record["i"], i)
    check(record["input_sha256"] == digest(source), "row input")
    check(set(record["outputs"]) == set(arms), "arm roster")
    out = {}
    for arm, row in record["outputs"].items():
        number = arm.split("-")[0] if numbered else None
        check(set(row) - {"cycle"} == set(methods), "method roster")
        values = {m: prediction(row[m], source, m, number) for m in methods}
        check(("cycle" in row) == (cycles and values.get("free") is not None), "cycle eligibility")
        if "cycle" in row:
            values["cycle"] = prediction(row["cycle"], values["free"], "cycle", number)
        out[arm] = values
    return out


def cases(read, subjects):
    reports = []
    for book, path in enumerate(SCORES):
        rows = read(path)
        target = subjects["full" if book >= 4 else "guard"]
        check(len(rows) == len(target), "case roster")
        for i, (r, (subject, text, term)) in enumerate(zip(rows, target)):
            check(r["id"] == subject["id"], "case occurrence")
            if book == 0:
                position(r["indexed"], subject["spelling_index"])
                check(r["source_sha256"] == subject["record_sha256"], "case record")
                check((r["text_sha256"], r["core_sha256"]) == (digest(text), digest(term)), "case targets")
            if book in (1, 2):
                check(r["row"] == subject["record_sha256"], "width record")
            if book >= 3:
                position(r["row"], i)
            if book >= 4:
                check(r["cluster"] == subject["cluster"] and r["flags"] == subject["flags"], "numbered case")
        reports.append(rows)
    return reports


def references(prefix, arm, method):
    """Join each scored pair to the corresponding historical evaluation."""
    tag = {"ranked": "rank"}.get(method, method)+"."+arm
    if prefix == C+"ablate-guard-":
        return []  # Unscored ablation. Still retain every invalid prediction.
    if prefix.startswith(C):
        return [] if method == "rule" else [(2 if "wide" in prefix else 1, tag)]
    if prefix == G+"ablate-":
        return [(0, "ablate."+arm)]
    if prefix.startswith(G):
        output = [(0, "rules" if method == "rule" else tag)]
        if arm in ("ce", "reward") and method in ("free", "ranked"):
            output.append((1, tag))
        return output
    if prefix == WARM:
        return [(3, arm)]
    if prefix == FEEDBACK:
        return [(5, arm)]
    matches = [(4, arm+"-"+method+"-"+prefix[-2])]
    if prefix == BASE+"3-" and method == "free":
        matches.append((5, arm+"-parent"))
    return matches


def compare(reports, i, links, method, pair, returned, exact, cycled, stats):
    for book, tag in links:
        case = reports[book][i]
        result = case["scores" if book >= 4 else "arms"][tag]
        for j, way in enumerate(WAYS):
            detail = result[way+"."+method if book == 3 else way]
            check(detail["exact"] is exact[j], f"direct mismatch {book} {tag} {way} {i}")
            if book <= 2:
                check(detail["value"] == (pair[j] or ""), "saved value")
                if "cycle" in detail:
                    check(detail["cycle"] == (returned[j] or ""), "saved return")
            else:
                check(detail["generated"] is (pair[j] is not None), "saved generation")
            hidden = cycled[j] and not exact[j]
            if book == 3 and method == "free":
                reply = result[way+".cycle"]
                check(reply["exact"] is cycled[j], "guard cycle")
                # Preserve the historical indicator separately from exact-byte comparisons.
                prior = reply["wrong_but_cycled"]
                check(type(prior) is bool, "historical indicator")
                stats[way+"_legacy_flag"] += prior
                stats[way+"_legacy_difference"] += prior != hidden
                check(reply["generated"] is (returned[j] is not None), "guard return status")
            if book >= 4 and "cycle" in detail:
                check(detail["cycle"] is cycled[j] and detail["hidden_error"] is hidden, "numbered cycle")
        if book >= 4 or book == 3 and method == "free":
            check(result["both"]["exact"] is all(exact), "joint exactness")


def audit(read, emit=None):
    ref = targets(read)
    reports = cases(read, ref)
    summary = []
    for prefix, cohort, names, specs, cycles in TRACES:
        arms, methods = names.split(), specs.split()
        source = ref[cohort]
        rows = [read(prefix+way) for way in WAYS]
        check(all(len(r) == len(source) for r in rows), "batch length")
        tally = {}
        for i, (subject, text, term) in enumerate(source):
            inputs = [text, term]
            observed = []
            for j in range(2):
                actual = [m for m in methods if j or m != "concise"]
                observed.append(observe(rows[j][i], i, inputs[j], arms, actual, cycles, cohort == "full"))
            for arm in arms:
                for method in methods:
                    stats = tally.setdefault((arm, method), Counter())
                    # The historical concise rule uses the ranked forward prediction.
                    pair = [r[arm]["ranked" if method == "concise" and not j else method]
                            for j, r in enumerate(observed)]
                    with_cycle = cycles and method == "free"
                    returned = [r[arm].get("cycle") if with_cycle else None for r in observed]
                    exact = [pair[0] == term, pair[1] == text]
                    cycled = [returned[0] == text, returned[1] == term]
                    links = references(prefix, arm, method)
                    compare(reports, i, links, method, pair, returned, exact, cycled, stats)
                    stats["rows"] += 1
                    stats["both_exact"] += all(exact)
                    if cohort == "guard":
                        raw_term = subject["lean"]
                        stats["equals_unprojected"] += pair[0] == raw_term
                        stats["other_reference_only"] += pair[0] == raw_term and not exact[0]
                        stats["return_via_unprojected_only"] += (
                            cycled[0] and not exact[0] and pair[0] == raw_term
                        )
                    for j, way in enumerate(WAYS):
                        stats[way+"_generated"] += pair[j] is not None
                        stats[way+"_exact"] += exact[j]
                        if with_cycle:
                            stats[way+"_returns"] += returned[j] is not None
                            stats[way+"_roundtrip"] += cycled[j]
                            stats[way+"_hidden"] += cycled[j] and not exact[j]
                    if emit is not None:
                        emit(prefix, cohort, arm, method, i, subject, text, term,
                             pair, returned, with_cycle, exact, cycled)
        for (arm, method), fields in tally.items():
            summary.append(dict(trace=prefix, cohort=cohort, arm=arm, method=method,
                                comparisons=[list(link) for link in references(prefix, arm, method)], **fields))
    return summary


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    group = parser.add_mutually_exclusive_group()
    group.add_argument("--restore", type=Path, metavar="NEW_DIRECTORY", help="write all included files once")
    group.add_argument("--cases", metavar="ID", help="print the archived comparisons for one occurrence")
    group.add_argument("--summary", action="store_true", help="print all method counts")
    group.add_argument("--external", type=Path, metavar="MODEL_ROOT", help="also check the Hub-only parameter files at their original paths")
    options = parser.parse_args()
    index, files = index_and_bodies()
    matches = []

    def selected(prefix, cohort, arm, method, i, subject, text, term, pair, returned, with_cycle, exact, cycled):
        if subject["id"] == options.cases:
            matches.append(dict(trace=prefix, row=i, occurrence=subject["id"], cohort=cohort,
                                arm=arm, method=method, text=text, term=term, full_term=subject.get("lean", term),
                                draft_term=pair[0], draft_text=pair[1], encode_exact=exact[0], decode_exact=exact[1],
                                cycle_protocol=with_cycle, returned_text=returned[0], returned_term=returned[1]))

    scores = audit(reader(index, files), selected if options.cases is not None else None)
    expected = json.dumps(scores, indent=2, sort_keys=True)+"\n"
    check(checked(BASE_DIR/"scores.json", len(expected.encode()), digest(expected)).decode() == expected,
          "summary mismatch")
    if options.cases is not None:
        check(matches, "no matching occurrence")
        output = matches
    elif options.summary:
        output = scores
    else:
        output = {"packs":len(ALLOWED_PACKS), "verified":len(files), "method_rows":len(scores),
                  "external_parameters_checked":0, "model_loaded":False, "proof_executed":False}
        if options.restore:
            output["restored"] = restore(options.restore, files)
        if options.external:
            for path, rec in index["repositories"]["model"]["paths"].items():
                if rec["archive"] is None:
                    checked(options.external / path, rec["bytes"], rec["sha256"])
                    output["external_parameters_checked"] += 1
    print(json.dumps(output, indent=2, sort_keys=True))


if __name__ == "__main__":
    try:
        main()
    except (ValueError, KeyError, OSError, zipfile.BadZipFile) as error:
        sys.exit(f"Check failed — {error}")
