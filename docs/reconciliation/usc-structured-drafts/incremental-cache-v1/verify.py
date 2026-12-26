"""Verify the registered Lean source and cache archives offline without loading models or modules.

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
        require(sum(e.file_size for e in z.infolist()) <= 96 << 20, "oversized expansion")
        payloads = {}
        for e in z.infolist():
            name = e.filename
            require(e.orig_filename == name and bool(re.fullmatch(r"[A-Za-z0-9_.-]+(?:/[A-Za-z0-9_.-]+)*", name))
                    and not {"..", "."}.intersection(name.split("/")), "unsafe member name")
            require(e.flag_bits == 0 and e.compress_type == zipfile.ZIP_DEFLATED
                    and stat.S_ISREG(e.external_attr >> 16), "unexpected member type")
            require(0 < e.file_size == expected[name]["bytes"] <= 2 << 20, "member size")
            value = z.read(e)
            require(identity(value) == expected[name], "member digest")
            payloads[name] = value
    return payloads


from collections import Counter
import math

BASE_FLAGS = set("""
    admitted context_closure_verified formalized independently_reviewed proof_authority
    source_authenticity_verified source_semantics_verified training_qualified
""".split())
EXTRA_FLAGS = set("""
    Lean_admitted accepted_view_eligible applicability_semantics_verified applicability_verified
    build_eligible combined_use_review_verified conditional_proofs_verified contributor_completeness_verified
    cross_family_equivalence_verified evaluation_gold_qualified external_definition_resolution_verified
    governing_edition_verified governing_scope_verified human_identity_verified human_independence_verified
    installed_toolchain_verified kernel_proofs_checked learned_translation legal_currentness_verified
    legal_dependency_inventory_exhaustive meaning_admitted model_executed native_build_profile_registered
    per_occurrence_lookup_verified proof_checked publisher_authenticity_verified semantic_definition_binding_verified
    semantic_graph_admitted source_region_roles_verified toolchain_probed training_gold_qualified
    translation_preservation_proved
""".split())
COLUMNS = set("""
    artifact_root_cid cid_scope execution_contract module_facts profile qualified record_cid schema
""".split())
SCHEMAS = {
    "legal-corpus-direct-lean-cache/v1",
    "legal-corpus-parent-direct-lean-cache/v1",
    "legal-corpus-reviewed-mixed-direct-lean-cache/v3",
    "legal-corpus-reviewed-definition-realization-direct-lean-cache/v1",
}
CASE_PREFIX = ("tests/unit/logic/autoformal/test_legal_corpus_incremental.py"
               "::test_parent_incremental_installed_lean_")
CASE_NAMES = ["cold_warm_affected_matches_clean", "warm_refusals_preserve_cold_native_evidence",
              "failed_donor_evicts_descendants"]
CASES = [CASE_PREFIX + name + "[" + family + "]" for name in CASE_NAMES
         for family in ("fol", "tdfol") if name != CASE_NAMES[2] or family == "fol"]


def descriptor(obj, git=True):
    require(type(obj["bytes"]) is int and obj["bytes"] > 0 and pin(obj["sha256"])
            and (not git or re.fullmatch("[a-f0-9]{40}", obj["git_blob_sha1"])), "object descriptor")


def duration(value):
    require(type(value) in (float, int) and math.isfinite(value) and value >= 0, "time measurement")



PARENT_RUNS = {"incremental","joined","integrated"}
PILOT_RUNS = {"joined-pilot","integrated-pilot"}


def canon(x):
    return json.dumps(x, sort_keys=True, separators=(",", ":"), allow_nan=False, ensure_ascii=False).encode()


def pin(h):
    return isinstance(h, str) and re.fullmatch("[a-f0-9]{64}", h) is not None


def equal(value, expected, label):
    require(canon(value) == canon(expected), label)


def check_input(b, record):
    require(digest(b) == record["source_sha256"], "source input digest")


class Bundle:
    def __init__(self, files, secrets):
        self.files = files
        self.originals = secrets
        self.used = set()
        self.tokens = set()
        self.bindings = {}

    def get(self, path):
        require(path in self.files, "missing " + path)
        self.used.add(path)
        return self.files[path]

    def object(self, folder, key, ext):
        require(pin(key), "non-canonical hash")
        raw = self.get(folder + "/" + key + ext)
        require(digest(raw) == key, "wrong content address")
        return raw

    def lean(self, key):
        return self.object("lean", key, ".lean")

    def expand(self, item):
        if isinstance(item, dict):
            result = {self.expand(k): self.expand(v) for k, v in item.items()}
            require(len(result) == len(item), "alias collision")
            return result
        if isinstance(item, list):
            return [self.expand(e) for e in item]
        if not isinstance(item, str):
            return item
        if item.startswith("binding-sha256-"):
            key = item[15:]
            require(pin(key), "binding address")
            if key not in self.bindings:
                self.bindings[key] = None
                raw = self.get("binding/" + key + ".json")
                data = self.expand(parse(raw))
                if self.originals is not None:
                    require(digest(canon(data)) == key, "private binding bytes")
                self.bindings[key] = data
            require(self.bindings[key] is not None, "recursive binding")
            return self.bindings[key]
        if item.startswith(("path-sha256-", "execution-sha256-")):
            require(pin(item.split("-")[-1]) and item.count("-") == 2, "alias format")
            self.tokens.add(item)
            if self.originals is not None:
                require(item in self.originals, "missing private binding")
                value = self.originals[item]
                require(digest(canon(value)) == item[-64:], "private token digest")
                return value
        return item

    def cache(self, key, original, transport, control=False):
        descriptor(original)
        require(pin(key) and key == original["sha256"], "original cache pin")
        name = ("testcache/" if control else "cache/") + key + ".json"
        raw = self.get(name)
        equal(identity(raw), transport, "transport digest")
        encoded = parse(raw)
        require(raw == canon(encoded), "cache serialization")
        contract = encoded["execution_contract"]
        for family in ("owner_pins", "binary_sha256"):
            require(all(re.fullmatch("path-sha256-[0-9a-f]{64}", k) for k in contract[family]),
                    "owner path token")
        for fact in encoded["module_facts"]:
            output = fact["output"]
            if output and ("execution_evidence" in output or not control):
                require(re.fullmatch("execution-sha256-[0-9a-f]{64}", output["execution_evidence"]),
                        "execution token")
        data = self.expand(encoded)
        if self.originals is not None:
            equal(identity(canon(data)), original, "owner cache inversion")
        schema = encoded["schema"]
        require(schema in SCHEMAS, "cache schema")
        flags = BASE_FLAGS if schema == "legal-corpus-direct-lean-cache/v1" else BASE_FLAGS | EXTRA_FLAGS
        require(set(encoded) == flags | COLUMNS and type(encoded["qualified"]) is bool
                and all(encoded[k] is False for k in flags),
            "unearned cache authority")
        return encoded

    def project(self, key, entry):
        require(pin(key) and key == entry["original"]["sha256"]
                and entry["member"] in {"project/" + key + ext for ext in (".json", ".toml", ".txt")},
                "project key")
        raw = self.get(entry["member"])
        equal(identity(raw), entry["transport"], "project digest")
        result = raw
        if entry["member"].endswith(".json"):
            obj = self.expand(parse(raw))
            result = canon(obj) + (b"\n" if raw.endswith(b"\n") else b"")
        if self.originals is not None:
            equal(identity(result), entry["original"], "project inversion")
        return result


def git_blob(value):
    return re.fullmatch("[0-9a-f]{40}", value) is not None


def role_name(name):
    return (re.fullmatch(r"[a-zA-Z0-9_.-]+(?:/[a-zA-Z0-9_.-]+)*", name)
            and not set(name.split("/")).intersection({"..", ".", ".git"}))


def patches(raw, changes):
    """Parse this archive's ordinary text hunks without executing patch commands."""
    lines = raw.decode("utf-8").splitlines(keepends=True)
    require(all(s.endswith("\n") for s in lines), "patch newline")
    seen = set()
    i = 0
    while i < len(lines):
        meta = []
        if lines[i].startswith("diff --git "):
            meta = lines[i:i+2]
            i += 2
        require(i+1 < len(lines) and lines[i].startswith("--- a/"), "patch header")
        name = lines[i][6:-1]
        require(role_name(name) and name in changes and lines[i+1] == "+++ b/" + name + "\n", "patch path")
        seen.add(name)
        if meta:
            require(meta[0] == f"diff --git a/{name} b/{name}\n" and
                    re.fullmatch(r"index [a-f0-9]{12}\.\.[a-f0-9]{12} 100644\n", meta[1]), "patch preface")
        i += 2
        chunks = []
        last_before = last_after = 0
        while i < len(lines) and lines[i].startswith("@@ "):
            match = re.fullmatch(r"@@ -(\d+)(?:,(\d+))? \+(\d+)(?:,(\d+))? @@[^\n]*\n", lines[i])
            require(match, "patch offsets")
            start, count, dest, size = [int(v) if v is not None else 1 for v in match.groups()]
            start -= int(count != 0)
            dest -= int(size != 0)
            require(start >= last_before and start - last_before == dest - last_after, "patch overlap")
            last_before, last_after = start + count, dest + size
            old, new = [], []
            i += 1
            while len(old) < count or len(new) < size:
                require(i < len(lines) and lines[i][0] in "+- ", "incomplete hunk")
                if lines[i][0] != "+":
                    old.append(lines[i][1:])
                if lines[i][0] != "-":
                    new.append(lines[i][1:])
                i += 1
            require(len(old) == count and len(new) == size and old != new, "hunk length")
            chunks.append((start, old, new))
        require(chunks, "empty patch")
        yield name, chunks
    require(seen == set(changes), "patch population")


def rebuild(raw, chunks):
    before = raw.decode("utf-8").splitlines(keepends=True)
    lines = []
    ix = 0
    for first, old, new in chunks:
        require(first <= len(before) and before[first:first+len(old)] == old, "hunk context")
        lines.extend(before[ix:first])
        lines.extend(new)
        ix = first + len(old)
    lines.extend(before[ix:])
    return "".join(lines).encode("utf-8")


def source_history(record, actual, directory=None, producers=None):
    roles = record["input_git_blobs"]
    require(len(roles) == actual and all(role_name(n) and git_blob(h) for n, h in roles.items()),
            "source roster")
    raw = (json.dumps(roles, indent=2, sort_keys=True) + "\n").encode()
    require(digest(raw) == record["selected_inputs_sha256"], "input roster digest")
    changes = record["changes"]
    require(all(roles[p] == c["new"] for p, c in changes.items()), "postimage mismatch")
    pairs = record["patch_lines"]
    require(all(isinstance(s, list) and len(s) == 2 and len(s[0]) == 1 and s[1].endswith("\n")
                and "\n" not in s[1][:-1] for s in pairs), "patch line")
    delta = "".join(a+b for a, b in pairs).encode()
    require(digest(delta) == record["local_patch_sha256"], "patch digest")
    edits = list(patches(delta, changes))
    if directory is None:
        return
    # The reader only uses the checkout as data. Preserve separate intermediate
    # versions since two upstream patches touch the same files.
    changed, readback = {}, {}
    total = 0
    for path, expected in roles.items():
        body = read(directory / path, 2 << 20)
        total += len(body)
        require(total <= 64 << 20, "oversized source tree")
        if path in producers:
            readback[path] = digest(body)
        if path in changes:
            expected = changes[path]["old"]
            changed[path] = body
        require(identity(body)["git_blob_sha1"] == expected, "source input differs: " + path)
    for name, chunks in edits:
        changed[name] = rebuild(changed[name], chunks)
    for name, after in changed.items():
        require(identity(after)["git_blob_sha1"] == roles[name], "source reconstruction: " + name)
        if name in producers:
            readback[name] = digest(after)
    equal(readback, producers, "producer set")


def trials(doc, key, batch, expected):
    checks = batch["checks"]
    descriptor(checks["junit"])
    for field in ("observed_wall_seconds", "wait_seconds"):
        duration(checks[field])
    require(all(pin(checks[k]) for k in ("attestation_sha256", "caller_sha256", "case_list_sha256",
                                        "role_pin_sha256")), "run identities")
    require(all(type(checks[k]) is int and checks[k] > 0 for k in ("parent_kib", "child_kib", "role_count")),
            "resource observations")
    parent = doc["sources"][key]
    source_history(parent, checks["role_count"])
    require(checks["verified_close"] is True and checks["role_pin_sha256"] == parent["selected_inputs_sha256"],
            "run closure and input identity")
    require(checks["policy"] == "f07cb14289fcb6275e4497dcc36be0dcf8bfc3dc87531ff7a9537eb85fdcc661",
            "run policy")
    equal(checks["limits"], {"cpu_slots": 1, "memory_mb": 4096, "child_process_slots": 4, "timeout": 90.0},
          "resource request")
    equal(checks["counts"], {"passed": expected}, "test count")
    require(re.fullmatch("[a-f0-9]{40}", parent["ancestor"]) and pin(parent["local_patch_sha256"]),
            "original base and patch")
    for name, entry in parent["changes"].items():
        require(name.endswith(".py") and entry["old"] != entry["new"]
                and all(re.fullmatch("[a-f0-9]{40}", entry[k]) for k in ("old", "new")), "source versions")


def check_pilot(doc, bundle, key, batch):
    trials(doc, key, batch, 7)
    checks = batch["checks"]
    equal(checks["commands"], {"python_custody": 3, "probe": 5, "lake_build": 4}, "pilot commands")
    require(len(set(batch["selectors"])) == 7 and digest(canon(batch["selectors"])) == checks["case_list_sha256"]
            == "fb7c360a5a52be823cf7372c5dfd9ad0fe292cea29f66235332a20b015836b3e",
            "pilot selectors")
    require(set(batch["successful_builds"]) == {"pilot", "qualified"}, "Lake project selection")
    for part, spec in batch["successful_builds"].items():
        descriptor(spec["original_receipt"])
        descriptor(spec["original_manifest"])
        require(pin(spec["receipt_sha256"]) and set(spec["local_outputs"]) == {"stdout_sha256", "stderr_sha256"}
                and all(pin(h) for h in spec["local_outputs"].values()), "pilot evidence")
        require(spec["observed_build_passed"] is True and spec["retained_artifact_bytes"] is False
                and spec["proof_credit"] is False, "pilot scope")
        modules = spec["module_order"]
        root = "LegalPilot" if part == "pilot" else "LegalQualified"
        require(modules == [root + "." + m for m in ["Prelude", "Candidate0000", "Candidate0001"]] + [root],
                "pilot module order")
        outputs = spec["artifact_digests"]
        require(set(outputs) == {".lake/build/lib/lean/" + m.replace(".", "/") + ".olean" for m in modules}
                and all(pin(v) for v in outputs.values()), "pilot output inventory")
        contents = {}
        for path, name in spec["project"].items():
            raw = bundle.get(name)
            require(name == ("lean/" if path.endswith(".lean") else "project/") + digest(raw)
                    + (Path(path).suffix or ".txt"), "pilot file identity")
            contents[path] = raw
        required = {m.replace(".", "/") + ".lean" for m in modules}
        require(set(contents) == required | {"lean-toolchain", "lakefile.toml", part + "-inputs.json"}
                and contents["lean-toolchain"].decode().strip() == doc["toolchain"], "pilot input inventory")
        rows = parse(contents[part + "-inputs.json"])
        require(len(rows) == 2 and digest(canon(rows)) == spec["input_sha256"], "pilot original inputs")
        for i, (row, witness) in enumerate(zip(rows, spec["candidates"], strict=True)):
            if part == "qualified":
                require(digest(canon(row["interpretation"])) == witness["interpretation_sha256"],
                        "qualified interpretation")
                row = row["candidate"]
            module = modules[i+1]
            check_input(row["source_text"].encode(), row)
            require(row["source_sha256"] == witness["source_sha256"] and witness["status"] == "supported"
                    and row["candidate_id"] == witness["candidate_id"] and module == witness["module"]
                    and witness["canonical_ir_sha256"] == digest(canon(row["canonical_ir"]))
                    and witness["lean_sha256"] == digest(contents[module.replace(".", "/") + ".lean"]),
                    "candidate, IR and emitted source")


def project_inputs(bundle, row, projects, sources):
    actual = {module.replace(".", "/") + ".lean": key for module, key in sources.items()}
    files = {n: bundle.lean(h) for n, h in actual.items()}
    for name, h in row["project"].items():
        require(name not in files, "file collision")
        files[name] = projects[h]
    manifest = parse(files.pop("corpus-manifest.json"))
    require(manifest["record_cid"] == row["preparation_id"] and manifest["preparation_only"] is True
            and manifest["proof_authority"] is manifest["admitted"] is manifest["source_semantics_verified"] is False,
            "project preparation")
    actual.update(row["project"])
    actual.pop("corpus-manifest.json")
    require(actual == manifest["file_sha256"], "project inventory")
    for ordinal, ref in enumerate(manifest["components"]):
        name = ref["manifest_file"]
        inp = ref["input_bindings_file"]
        require(type(ref["ordinal"]) is int and ordinal == ref["ordinal"]
                and ref["manifest_sha256"] == actual[name] and ref["input_bindings_sha256"] == actual[inp],
                "component references")
        unit, binding = parse(files[name]), parse(files[inp])
        require(unit["record_cid"] == ref["original_preparation_cid"]
                and binding["component_pin"]["component_cid"] == ref["component_cid"]
                and unit["source_semantics_verified"] is unit["proof_authority"] is unit["admitted"] is False,
                "component identity")
    if bundle.originals is not None:
        doc = {"manifest": manifest, "files": [[n, b.decode()] for n, b in sorted(files.items())]}
        require(digest(canon(doc)) == row["preparation_sha256"], "original preparation commitment")


def build_inputs(bundle, row, projects, producer_roles, toolchain):
    original = row["original_cache"]
    cache = bundle.cache(original["sha256"], original, row["transport"])
    require(cache["schema"] == "legal-corpus-parent-direct-lean-cache/v1"
            and cache["profile"] == "verified-parent-source-bound-olean-per-module/v1"
            and cache["record_cid"] == row["cache_id"] and cache["qualified"] is row["observed_build_passed"]
            and cache["formalized"] is cache["training_gold_qualified"] is cache["evaluation_gold_qualified"] is False,
            "original cache identity and scope")
    contract = cache["execution_contract"]
    require(contract["toolchain"] == toolchain
            and contract["environment"] == {"LEAN_NUM_THREADS": "1", "LEAN_PATH": "compiled"}
            and sorted(contract["owner_pins"].values()) == sorted(producer_roles.values())
            and sorted(contract["binary_sha256"].values()) == [
                "79fb1d26fa5a39385d59fdc48a711a14b0710ca6480271acce99b4d177cea085",
                "f80f50cbab5322e35bcb0bf88937e22e9d908b5e4e336e83ddfc30eb1506aacf"], "compiler contract")
    facts = {f["module"]: f for f in cache["module_facts"]}
    fresh, reused = set(row["fresh"]), set(row["reused"])
    sources, artifacts = row["sources"], row["artifacts"]
    require(len(facts) == len(cache["module_facts"]) and set(facts) == set(sources)
            and not fresh & reused and fresh | reused <= set(facts)
            and len(row["fresh"]) == len(fresh) and len(row["reused"]) == len(reused),
            "module accounting")
    project_inputs(bundle, row, projects, sources)
    if row["negative_input"] is None:
        require(fresh | reused == set(artifacts) == set(facts), "compiled module coverage")
    else:
        require(len(fresh) == 1 and set(artifacts) == reused and pin(row["fault_request_digest"]),
                "refused donor")
        source = bundle.lean(sources[next(iter(fresh))])
        require(bundle.lean(row["negative_input"]) == source + b"\n#check lir15IntentionalUnknownForFailedDonor\n",
                "failed input")
    new, old = set(), set()
    for name, f in facts.items():
        raw = bundle.lean(sources[name])
        recipe = f["recipe"]
        require(f["source"].encode() == raw and recipe["source_sha256"] == digest(raw)
                and recipe["contract_cid"] == contract["record_cid"]
                and recipe["module"] == name and recipe["imports"] == f["imports"], "source and recipe")
        out = f["output"]
        if out is None:
            require(name not in artifacts, "missing output")
            continue
        require(name in artifacts, "extra output")
        obj = bundle.object("compiled", artifacts[name], ".olean.DATA")
        require(out["module"] == name and out["kernel_checked"] is True
                and out["artifact_sha256"] == artifacts[name] and out["source_sha256"] == sources[name]
                and obj.startswith(b"olean\x02") and type(out["artifact_bytes"]) is int
                and out["artifact_bytes"] == len(obj), "object and source pairing")
        require(all(i in artifacts for i in f["imports"])
                and out["import_artifact_sha256"] == {i: artifacts[i] for i in f["imports"]}, "import artifacts")
        require(not any(out["theorem_axiom_dependencies"].values()), "reported dependencies")
        (old if name in reused else new).update(out["theorem_axiom_dependencies"])
    require(sorted(new) == sorted(row["fresh_theorems"]) and sorted(old) == sorted(row["reused_theorems"]),
            "theorem occurrences")
    return facts


def check_batch(doc, bundle, key, batch):
    trials(doc, key, batch, 5)
    require(digest(canon(CASES)) == batch["checks"]["case_list_sha256"], "installed selectors")
    require(batch["checks"]["attestation_sha256"] == batch["attestation_sha256"], "observation identity")
    equal(batch["checks"]["commands"], {"probe": 28, "compile": 87}, "direct Lean commands")
    expected = {
        "installed-parent-cold": (13, 0), "installed-parent-warm": (0, 13),
        "installed-parent-affected": (6, 7), "installed-parent-clean": (13, 0),
        "installed-parent-cold-for-warm-refusals": (6, 0), "warm-real-physical-closing-refusal": (0, 6),
        "failed-donor-cold": (10, 0), "failed-donor-affected": (1, 6),
    }
    predecessors = {"installed-parent-warm": "installed-parent-cold",
                    "installed-parent-affected": "installed-parent-warm",
                    "warm-real-physical-closing-refusal": "installed-parent-cold-for-warm-refusals",
                    "failed-donor-affected": "failed-donor-cold"}
    projects = {h: bundle.project(h, spec) for h, spec in batch["projects"].items()}
    data = batch["observed"]
    require(set(projects) == {v for row in data.values() for v in row["project"].values()}, "project coverage")
    totals = Counter()
    counts = Counter()
    required = set()
    for family in ("fol", "tdfol"):
        checked = {}
        for name, (fresh, reused) in expected.items():
            if family == "tdfol" and name.startswith("failed-donor"):
                continue
            label = family + "/" + name
            required.add(label)
            row = data[label]
            diagnostic = name == "failed-donor-affected"
            drift = name == "warm-real-physical-closing-refusal"
            ok = not (diagnostic or drift)
            test = CASE_NAMES[2 if name.startswith("failed-donor") else 1 if "refusal" in name else 0]
            require(row["test"] == CASE_PREFIX + test + "[" + family + "]", "case identity")
            descriptor(row["original_build"])
            if fresh:
                descriptor(row["original_observations"], git=False)
            else:
                equal(row["original_observations"], {"bytes": 0, "sha256": digest(b"")}, "warm observations")
            duration(row["observed_seconds"])
            require(row["observation"] == name and row["family"] == family
                    and row["observed_build_passed"] is ok and row["closing_source_changed"] is drift
                    and row["first_failed_control_diagnostic"] is diagnostic
                    and (row["negative_input"] is not None) is diagnostic,
                    "positive and refusal classifications")
            equal([row["compiler_calls"], len(row["fresh"]), len(row["reused"]), row["probes"]],
                  [fresh, fresh, reused, 2], "expected incremental work")
            observed = build_inputs(bundle, row, projects, batch["producer_roles"], doc["toolchain"])
            checked[name] = observed
            totals.update(native_calls=fresh, probes=2, reused_modules=reused, qualified=int(ok), refused=int(not ok),
                          fresh_theorems=len(row["fresh_theorems"]), reused_theorems=len(row["reused_theorems"]))
            counts.update(lean=len(row["sources"]) + int(diagnostic), olean=len(row["artifacts"]), cache=1)
            if name in predecessors:
                old = predecessors[name]
                require(row["previous_id"] == data[family + "/" + old]["cache_id"], "donor identity")
                for module in row["reused"]:
                    equal(observed[module]["output"], checked[old][module]["output"], "changed reused output")
            else:
                require(row["previous_id"] is None, "unexpected donor")
        cold = data[family + "/installed-parent-cold"]
        warm = data[family + "/installed-parent-warm"]
        equal(cold["original_cache"], warm["original_cache"], "cold and warm bytes")
        for kind in ("sources", "artifacts"):
            equal(data[family + "/installed-parent-affected"][kind], data[family + "/installed-parent-clean"][kind],
                  "affected and clean bytes")
    require(set(data) == required and len({r["test"] for r in data.values()}) == 5, "fourteen builds")
    equal(dict(totals), batch["totals"], "batch totals")
    equal(dict(counts), batch["retained"], "retained totals")
    equal(dict(totals), dict(native_calls=87, probes=28, reused_modules=58, qualified=11, refused=3,
                             fresh_theorems=60, reused_theorems=33), "observed totals")


def check_controls(bundle, tab):
    require(tab["status"] == "software fixtures only" and tab["proof_credit"] is tab["qualified_runs"] is False,
            "control scope")
    groups = {"lean": tab["sources"], "olean": tab["test_outputs"], "cache": tab["cache_refs"]}
    counts = {k: Counter() for k in groups}
    for entry in tab["occurrences"].values():
        require(pin(entry["junit"]) and entry["results"]
                and set(entry["results"]) <= {"passed", "skipped", "failure", "error"}
                and all(type(n) is int and n > 0 for n in entry["results"].values()), "software evidence")
        seen = {}
        for kind, h, qty in entry["occurrences"]:
            require(kind in counts and pin(h) and type(qty) is int and qty > 0 and (kind, h) not in seen,
                    "fixture occurrence")
            counts[kind][h] += qty
            seen[kind, h] = qty
        summary = Counter()
        for (kind, _), qty in seen.items():
            summary[kind] += qty
        equal(dict(summary), entry["records"], "fixture totals")
    equal({k: dict(v) for k, v in counts.items()}, groups, "fixture population")
    equal([len(groups[k]) for k in ("lean", "olean", "cache")],
          [tab["distinct_sources"], tab["distinct_test_outputs"], tab["distinct_payloads"]], "unique counts")
    for h in groups["lean"]:
        bundle.lean(h).decode()
    for h in groups["olean"]:
        payload = bundle.object("testbytes", h, ".DATA")
        require(payload.startswith((b"authored-fake-", b"substituted ")), "control object marker")
    require(set(tab["records"]) == set(groups["cache"]), "fixture references")
    counts, states = Counter(), Counter()
    malformed = missing = total = broken = 0
    for key, row in tab["records"].items():
        kind = row["kind"]
        if kind == "non-json-refusal":
            broken += 1
            sample = bundle.object("refusal", key, ".DATA")
            require(sample == b"external publication" and row["original"] == identity(sample), "refusal bytes")
            continue
        cache = bundle.cache(key, row["original"], row["transport"], control=True)
        require(cache["schema"] == kind, "control schema")
        equal(len(cache["module_facts"]), row["module_count"], "control module count")
        states["flagged-true" if cache["qualified"] else "flagged-false"] += 1
        counts[kind] += 1
        for fact in cache["module_facts"]:
            total += 1
            h = fact["recipe"]["source_sha256"]
            require(h in groups["lean"] and bundle.lean(h) == fact["source"].encode(), "control source")
            output = fact["output"]
            if output is None:
                missing += 1
                continue
            if type(output["artifact_bytes"]) is not int:
                malformed += 1
            require(output["artifact_sha256"] in groups["olean"] and output["source_sha256"] == h
                    and output["module"] == fact["module"], "missing test fixture")
    require(broken == 1, "deliberate malformed record")
    equal(dict(counts), tab["schemas"], "schema totals")
    equal(dict(states), tab["original_flags"], "control flags")
    equal([total, missing, malformed, len(bundle.bindings)],
          [tab["unique_cache_facts"], tab["absent_fact_outputs"], tab["malformed_artifact_sizes"],
           tab["binding_count"]], "control anomalies")


def verify(directory, anchor, private=None, replay=None):
    raw = read(directory / "index.json", 8 << 20)
    require(pin(anchor) and digest(raw) == anchor, "index pin")
    doc = parse(raw)
    require(set(doc) == set("schema toolchain status legal_approval proof_credit owner_map_published "
                            "training_data_approved controls containers observations pilots sources private_token_count".split()),
            "index fields")
    require(doc["schema"] == "legal-lake-incremental-replay-snapshots/v1"
            and doc["toolchain"] == "leanprover/lean4:v4.34.1"
            and doc["status"] == "drafts-and-tests-only" and all(doc[k] is False for k in (
                "legal_approval", "proof_credit", "training_data_approved", "owner_map_published")), "status")
    require(set(doc["containers"]) == {"drafts.zip", "controls.zip"}, "container names")
    files = {}
    for zip_name, group in doc["containers"].items():
        body = read(directory / zip_name, 48 << 20)
        equal(identity(body), group["archive"], "ZIP identity")
        require(len(group["members"]) <= 2200, "member count")
        data = inspect_zip(body, group["members"])
        require(not files.keys() & data.keys(), "ambiguous member")
        for name in data:
            folder = name.split("/", 1)[0]
            require(folder in ({"lean", "cache", "compiled", "project"} if zip_name == "drafts.zip"
                               else {"testbytes", "testcache", "binding", "refusal"}), "archive classification")
        files.update(data)
    secrets = parse(read(private, 48 << 20)) if private else None
    if private is not None:
        require(type(secrets) is dict and len(secrets) == doc["private_token_count"], "owner map count")
    bundle = Bundle(files, secrets)
    groups = doc["observations"]
    pilots = doc["pilots"]
    require(set(groups) == PARENT_RUNS and set(pilots) == PILOT_RUNS
            and set(doc["sources"]) == PARENT_RUNS | PILOT_RUNS, "native runs")
    for key, batch in pilots.items():
        check_pilot(doc, bundle, key, batch)
    for key, batch in groups.items():
        check_batch(doc, bundle, key, batch)
    if replay:
        key, base = replay
        require(key in doc["sources"], "unknown source set")
        selected = (groups if key in groups else pilots)[key]["checks"]["role_count"]
        if key in groups:
            refs = groups[key]["producer_roles"]
        else:
            refs = {}
            for part in pilots[key]["successful_builds"].values():
                for path, value in part["producer_roles"].items():
                    require(refs.setdefault(path, value) == value, "inconsistent pilot owners")
        source_history(doc["sources"][key], selected, Path(base), refs)
        print("Reconstructed %d pinned inputs in memory for %s." % (selected, key))
    check_controls(bundle, doc["controls"])
    require(set(files) == bundle.used, "unaccounted payload")
    equal(len(bundle.tokens), doc["private_token_count"], "private token count")
    if private:
        require(set(secrets) == bundle.tokens, "private dictionary mismatch")
        print("The local dictionary reconstructed the original caches, bindings and project commitments.")
    counts = Counter(n.partition("/")[0] for n in files)
    print("Verified %d different Lean texts, %d compiler objects and %d masked native cache records."
          % (counts["lean"], counts["compiled"], counts["cache"]))
    print("Kept %d software cache inputs and %d simulated objects separate."
          % (counts["testcache"] + counts["refusal"], counts["testbytes"]))
    print("No compiler or model ran. Archive verification gives no legal approval or proof credit.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("sha256", help="independently pinned digest of index.json")
    parser.add_argument("--owner-map", type=Path, help="optional local restoration data, never distributed")
    parser.add_argument("--replay-base", nargs=2, metavar=("RUN", "DIRECTORY"),
                        help="verify source reconstruction using the named run and its original checkout")
    args = parser.parse_args()
    try:
        verify(Path(__file__).resolve().parent, args.sha256, args.owner_map, args.replay_base)
    except (ValueError, OSError, zipfile.BadZipFile) as error:
        parser.error(f"archive verification failed ({error})")
    except (KeyError, TypeError, IndexError, RecursionError, OverflowError):
        parser.error("malformed archive record")
