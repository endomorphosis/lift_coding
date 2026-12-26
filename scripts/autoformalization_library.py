"""Check historical Git identities, proof observations and their saved inputs as data."""

from __future__ import annotations

import hashlib
import re
from collections import Counter
from pathlib import Path

if __package__:
    from . import autoformalization_bundle as bundle
    from . import autoformalization_witnesses as witnesses
else:
    import autoformalization_bundle as bundle
    import autoformalization_witnesses as witnesses

av = bundle.av
require = av.require
same = bundle.same
SOURCES = bundle.DEFAULT.with_name("autoformalization-exchange-sources.json")
VERSIONS = range(24, 27)
PACKAGE = "ipfs_datasets_py/logic/autoformal/lean/"
FIXTURE = "tests/unit/logic/autoformal/fixtures/StoppingFeedback.lean"
# The Git package contains this one additional tracked file at all three pins.
# It is outside the proof archives, the compiler source set and its file count.
IGNORE = b".lake/\nlake-manifest.json\n*.olean\n*.ilean\n*.trace\n"
IGNORE_BLOB = "8b3a8f3ff6bebbb91f838d9fd4fe38bfe4b15668"
DATASETS = "ipfs_datasets_py"
LIFT = "lift_coding"
BINDINGS = "proofs/bindings.json.gz"
OBSERVATIONS = "proofs/observations.json.gz"
AXIOM = re.compile(r"^#print axioms ([a-zA-Z0-9_.]+)$", re.MULTILINE)


def _git_tree(members):
    """Reconstruct the ordinary, non-executable Git tree, including directory sort order."""
    tree = {}
    for path, (_, _, blob) in members.items():
        folders = path.split("/")
        cursor = tree
        for part in folders[:-1]:
            cursor = cursor.setdefault(part, {})
        cursor[folders[-1]] = bytes.fromhex(blob)

    def identity(node):
        entries = []
        for name, item in node.items():
            folder = isinstance(item, dict)
            key = name.encode("utf-8")
            oid = identity(item) if folder else item
            mode = b"40000 " if folder else b"100644 "
            entries.append((key + (b"/" if folder else b""), mode + key + b"\0" + oid))
        raw = b"".join(entry for _, entry in sorted(entries))
        return hashlib.sha1(f"tree {len(raw)}\0".encode() + raw, usedforsecurity=False).digest()

    return identity(tree).hex()


def sources(manifest, roles, releases):
    """Recompute all three source inventories directly from physical archive receipts."""
    previous = av.parse(bundle.SOURCES.read_bytes())
    require(
        set(manifest)
        == {
            "schema",
            "libraries",
            "inventory_sha256",
            "paragraphs_sha256",
            "added",
            "changed",
            "external_fixture",
        }
        and manifest["schema"] == "ipfslogic-history-and-dispatch/v1"
        and set(manifest["libraries"]) == {str(v) for v in VERSIONS}
        and manifest["paragraphs_sha256"] == previous["paragraphs_sha256"]
        and av.HASH.fullmatch(manifest["inventory_sha256"]),
        "source history contract",
    )
    inventories = {}
    for v in VERSIONS:
        version = str(v)
        record = manifest["libraries"][version]
        files = releases[roles[f"lean{v}"]["name"]]["files"]
        members = {path: desc for path, *desc in files}
        selected = {path: members[path] for path in bundle._sources(members)}
        require(
            set(record) == {"source", "files", "local_cases", "sha256", "tested_git", "tree"}
            and set(record["source"]) == {DATASETS, LIFT, "hallucinate_app"}
            and all(
                av.OID.fullmatch(oid) for oid in [*record["source"].values(), record["tested_git"]]
            )
            and type(record["local_cases"]) is int
            and record["local_cases"] > 0
            and record["files"] == len(selected)
            and record["sha256"] == av.sha(av.encode(selected))
            and record["tree"]
            == _git_tree({**selected, ".gitignore": [len(IGNORE), av.sha(IGNORE), IGNORE_BLOB]}),
            f"wrong package tree for 0.{v}",
        )
        if v < 26:
            base = previous["libraries"][version]
            same({k: record[k] for k in base}, base, "earlier source pin changed")
        else:
            same(
                manifest["external_fixture"],
                dict(path=FIXTURE, identity=members[FIXTURE]),
                "stopping fixture outside the package",
            )
        inventories[version] = selected
    before, after = inventories["25"], inventories["26"]
    require(before.keys() < after.keys(), "dropped source path")
    same(sorted(after.keys() - before.keys()), manifest["added"], "wrong added sources")
    same(
        sorted(p for p in before if before[p] != after[p]),
        manifest["changed"],
        "wrong changed sources",
    )
    return inventories


def checkout(root, inventories, manifest):
    root = Path(root).expanduser().absolute()
    v, count = bundle.check_checkout(root / PACKAGE, inventories, manifest["paragraphs_sha256"])
    bundle.catalog._existing(
        root / PACKAGE / ".gitignore",
        dict(bytes=len(IGNORE), sha256=av.sha(IGNORE), git_blob_sha1=IGNORE_BLOB),
    )
    if v == "26":
        size, sha, blob = manifest["external_fixture"]["identity"]
        bundle.catalog._existing(root / FIXTURE, dict(bytes=size, sha256=sha, git_blob_sha1=blob))
    return v, count


def _history(rows, package, members):
    """Count path aliases separately. Keep absent historical objects explicitly withheld."""
    seen = set()
    library, held, old = {}, {}, {}
    totals = Counter()
    for row in rows:
        repo, role, p = row["repo"], row["role"], row["path"]
        require(
            set(row) == {"repo", "role", "path", "bytes", "sha256", "git_blob_sha1"}
            and repo in (DATASETS, LIFT)
            and role in ("library", "historical", "withheld")
            and (repo, p) not in seen
            and p.endswith(".lean")
            and all(bundle.catalog.SEGMENT.fullmatch(part) for part in p.split("/"))
            and (role == "library") == p.startswith(PACKAGE)
            and (
                repo == DATASETS
                or (
                    role == "historical"
                    and p.startswith(
                        (
                            "artifacts/legal-scope-family-20261011-01/",
                            "artifacts/legal-formal-output-20261011-01/",
                        )
                    )
                )
            )
            and av.OID.fullmatch(row["git_blob_sha1"])
            and av.HASH.fullmatch(row["sha256"])
            and type(row["bytes"]) is int
            and row["bytes"] > 0,
            "invalid historical source path",
        )
        seen.add((repo, p))
        totals[(role, repo)] += 1
        desc = [row["bytes"], row["sha256"]]
        blob = row["git_blob_sha1"]
        if role == "library":
            library[p.removeprefix(PACKAGE)] = [*desc, blob]
        else:
            bank = held if role == "withheld" else old
            same(bank.setdefault(blob, desc), desc, "inconsistent object alias")
    same(library, {p: m for p, m in package.items() if p.endswith(".lean")}, "0.25 path inventory")
    require(not held.keys() & old.keys(), "withheld object also present")
    same(
        {p: v for p, v in members.items() if p.startswith("objects/")},
        {f"objects/{oid}.lean": v for oid, v in old.items()},
        "historical blob roster",
    )
    same(
        [
            totals[("library", DATASETS)],
            totals[("historical", DATASETS)],
            totals[("historical", LIFT)],
            totals[("withheld", DATASETS)],
            len(old),
            len(held),
        ],
        [485, 636, 64, 6, 43, 2],
        "historical scope changed",
    )
    return dict(
        paths=len(seen),
        library_paths=len(library),
        historical_paths=sum(n for (k, _), n in totals.items() if k == "historical"),
        historical_objects=len(old),
        withheld_paths=totals[("withheld", DATASETS)],
        withheld_objects=len(held),
        historical_proofs_checked=False,
    )


def _inventory(roles, headers, data, manifest, inventories):
    meta = headers["inventory"]
    bundle._false(meta, "historical_checked", "legal_authority")
    pin = roles["lean25"]
    same(
        meta["library"],
        dict(revision=pin["revision"], prefix=pin["prefix"], index_sha256=pin["index"]),
        "inventory 0.25 parent",
    )
    same(
        meta["source_git"],
        {k: headers["lean25"]["source_git"][k] for k in (DATASETS, LIFT)},
        "historical Git commits",
    )
    require(
        bundle._hash(meta, "library-index.json.gz") == pin["index"]
        and bundle._hash(meta, "paths.json.gz") == manifest["inventory_sha256"],
        "historical metadata",
    )
    report = _history(
        data.rows("inventory", "paths.json.gz"), inventories["25"], data.members["inventory"]
    )
    for member in data.members["inventory"]:
        if member.startswith("objects/"):
            b = data.read("inventory", member)
            blob = hashlib.sha1(f"blob {len(b)}\0".encode() + b, usedforsecurity=False).hexdigest()
            require(member == f"objects/{blob}.lean", "historical Git blob mismatch")
    return report


def _objects(groups, sources, read):
    """Re-slice the bounded, concatenated .olean products without loading them."""
    objects = {}
    same(
        sorted(groups), sorted(f"cache/group{i}.bin.gz" for i in range(len(groups))), "cache groups"
    )
    for path, rows in groups.items():
        blob = memoryview(read(path))
        cursor = 0
        require(rows, "empty object group")
        for row in rows:
            name = row["name"]
            n = row["bytes"]
            require(
                set(row) == {"name", "bytes", "sha256"}
                and name not in objects
                and type(n) is int
                and 0 < n <= len(blob) - cursor
                and av.sha(blob[cursor : cursor + n]) == row["sha256"],
                "missing, duplicate or corrupt Lean object",
            )
            objects[name] = row["sha256"]
            cursor += n
        require(cursor == len(blob), "trailing bytes in Lean object group")
    require(
        set(objects) == {p.removesuffix(".lean") + ".olean" for p in sources}, "object coverage"
    )
    return objects


def _clean(row):
    obs = row["observation"]
    life = obs["native_lifecycle"]
    resource = obs["resource_observation"]
    bundle._false(
        obs,
        "cancelled",
        "output_truncated",
        "resource_exhausted",
        "timed_out",
        "unavailable",
        "workspace_limit_exceeded",
        "process_tree_terminated",
    )
    require(
        all(type(x) is int and x == 0 for x in (row["exit"], obs["returncode"]))
        and av.HASH.fullmatch(row["receipt"])
        and row["cleanup"] is True
        and obs["runtime"] == "native"
        and obs["interface_version"] == "bounded-tool-runner/v1"
        and obs["termination_reason"] == "completed"
        and obs["workspace_cleaned"] is True
        and obs["error"] == obs["stderr"] == ""
        and obs["command"][:2] == ["lean", "-j1"]
        and row["stdout"] == av.sha(obs["stdout"].encode())
        and all(
            life[k] is True
            for k in (
                "cleanup_confirmed",
                "descendant_tracking_complete",
                "group_scan_complete",
                "leader_reaped",
            )
        )
        and life["observation_errors"]
        == life["remaining_group_members"]
        == life["remaining_tracked_descendants"]
        == []
        and resource["dispatched"] is True
        and resource["observed_trigger"] == "completed"
        and resource["signal_number"] is None,
        "native process incomplete",
    )


def _jobs(meta, tape, order):
    keys = {
        "build": [*order, "Axioms"],
        "audit": ["Axioms"],
        "fixtures": ["Axioms"],
        "parity": ["Matrix", "Records"],
        "witnesses": None,
    }
    if meta["version"] == "0.26.0":
        keys["examples"] = ["Axioms", "Cold", "Warm", "References", "Review"]
    require(set(tape) == set(meta["observations"]) == set(keys), "native job inventory")
    jobs = {}
    receipts = set()
    for tag, labels in keys.items():
        job = tape[tag]
        ids = job["ids"]
        claimed = meta["observations"][tag]
        require(
            job["elf"] == meta["elf"]
            and job["compiler"] == meta["compiler"]
            and job["retention"] == "released"
            and len(ids) == 2
            and all(av.HASH.fullmatch(x) for x in ids)
            and all(
                job[k] is True
                for k in (
                    "guarded",
                    "success",
                    "workspace_empty",
                    "source_unchanged",
                    "resource_released",
                )
            )
            and all(type(job[k]) is int and job[k] == 0 for k in ("exit", "external_calls")),
            "native job incomplete",
        )
        if tag == "examples":
            same(ids[0], claimed["result"], "new example job identity")
        else:
            same(ids, claimed, "native job identity")
        steps = job["reports"]
        if labels is not None:
            same([r["checked"] for r in steps], labels, "native call order")
        for row in steps:
            _clean(row)
            require(row["receipt"] not in receipts, "duplicated process receipt")
            receipts.add(row["receipt"])
        jobs[tag] = steps
    same(
        len(receipts) - len(jobs["witnesses"]),
        meta["witness_cache"]["native_current"],
        "native call count",
    )
    return jobs


def _process(row, args, inputs, products, stdout):
    same(row["observation"]["command"], ["lean", "-j1", *args], "different Lean command")
    same(row["inputs"], inputs, "different Lean inputs")
    same(row["products"], products, "different Lean outputs")
    same(row["observation"]["stdout"], stdout, "different Lean stdout")


def _queries(raw):
    text = raw.decode("utf-8")
    labels = AXIOM.findall(text)
    require(
        labels and len(labels) == len(set(labels)) == text.count("#print axioms"),
        "unexpected axiom query roster",
    )
    return labels


def _axioms(step, name, raw, objects, expected):
    queries = _queries(raw)
    same(queries, expected, "axiom order or identity")
    stdout = "".join(f"'{label}' does not depend on any axioms\n" for label in queries)
    _process(step, [name], {**objects, name: av.sha(raw)}, {}, stdout)


def _suite(data, role, meta):
    roster = data.document(role, "local/roster.json.gz")
    cases = roster["tests"]
    receipt = roster["receipt"]
    nested = sum(receipt["nested_checks"].values())
    require(
        len(cases) == len(set(cases)) == meta["local_suite_cases"] == receipt["tests"]
        and len(cases) + nested == receipt["junit_reported"]
        and receipt["junit"] == meta["local_junit"]
        and receipt["native_pytest_cases"] is False
        and receipt["loader_checks"] == sum("test_lean_logic_library_" in t for t in cases),
        "local suite roster or prior test receipt",
    )
    return dict(
        cases=len(cases),
        nested=nested,
        deselected=receipt["deselected"],
        loader_checks=receipt["loader_checks"],
        native_pytest_cases=False,
    )


def _parity(meta, jobs, read, objects):
    tool = "InspectModality.lean"
    for row, n, (mode, output) in zip(
        jobs, meta["parity_rows"], [("pairs", "observed"), ("terms", "choices")], strict=True
    ):
        before = read(f"{mode}.bin.gz")
        after = read(f"{output}.bin.gz")
        require(
            type(n) is int and n > 0 and before.count(b"\0") == after.count(b"\0") == n - 1,
            "modality input/output length",
        )
        dest = f"{output}.bin"
        _process(
            row,
            ["--run", tool, mode, "input.bin", dest],
            {**objects, tool: av.sha(read("Tools/" + tool)), "input.bin": av.sha(before)},
            {dest: av.sha(after)},
            "complete\n",
        )


def _build(data, role, meta, binding, inventory, tape):
    def read(path):
        return data.read(role, path)

    cfg = binding["config"]
    order = cfg["order"]
    modules = cfg["modules"]
    stats = meta["stats"]
    require(
        set(order) == set(modules) == set(cfg["sources"])
        and len(order) == len(set(order)) == stats["modules"],
        "module configuration",
    )
    sources = {k: modules[k].replace(".", "/") + ".lean" for k in order}
    same(binding["sha256"], {p: m[1] for p, m in inventory.items()}, "compiled source identities")
    same(cfg["sources"], {k: inventory[p][1] for k, p in sources.items()}, "module identities")
    loader = set(sources.values()) | {
        "Tests/Axioms.lean",
        "Tests/Objects.lean",
        "lakefile.toml",
        "lean-toolchain",
    }
    same(binding["loader"], [[p, *inventory[p][:2]] for p in sorted(loader)], "loader inventory")
    require(
        meta["compiler"] == "leanprover/lean4:v4.34.1"
        and meta["compile_command0_normalized"] == "lean"
        and set(meta["elf"]) == {"lean", "lake"}
        and all(av.HASH.fullmatch(v) for v in meta["elf"].values())
        and read("lean-toolchain") == f"{meta['compiler']}\n".encode(),
        "Lean toolchain",
    )
    groups = binding["objects"]
    require(
        set(groups) == {p for p in meta["files"] if p.startswith("cache/")}, "unbound cache files"
    )
    objects = _objects(groups, sources.values(), read)
    jobs = _jobs(meta, tape, order)
    prior = {}
    for token, job in zip(order, jobs["build"][:-1], strict=True):
        path = sources[token]
        dest = path.removesuffix(".lean") + ".olean"
        _process(
            job, ["-o", dest, path], {**prior, path: inventory[path][1]}, {dest: objects[dest]}, ""
        )
        prior[dest] = objects[dest]
    audit = binding["inventory"]
    proofs = cfg["theorems"]
    require(
        len(audit) == stats["queries"]
        and len(proofs) == stats["theorems"]
        and set(proofs) <= set(audit),
        "theorem and audit populations",
    )
    _axioms(jobs["build"][-1], "Axioms.lean", read("ProofList.lean"), prior, proofs)
    _axioms(jobs["audit"][0], "Axioms.lean", read("Tests/Axioms.lean"), prior, audit)
    fixtures = []
    suites = binding["suites"]
    require(
        len(suites) == len({s for s, _ in suites}) and ["Catalog", 40] in suites, "fixture suites"
    )
    for name, count in suites:
        names = _queries(read(f"Tests/{name}.lean"))
        same(len(names), count, "fixture query count")
        fixtures.extend(names)
    require(
        not set(fixtures).intersection(audit) and len(fixtures) == meta["fixture_queries"],
        "fixture overlap or omissions",
    )
    _axioms(jobs["fixtures"][0], "RuleChecks.lean", read("RuleChecks.lean"), prior, fixtures)
    _parity(meta, jobs["parity"], read, prior)
    details = dict(
        objects=len(prior),
        current_commands=meta["witness_cache"]["native_current"],
        audited_queries=len(audit),
        fixture_queries=len(fixtures),
        fixture_suites=len(suites),
        distinct_audit_and_fixture_names=len(audit) + len(fixtures),
        catalog_queries=40,
        parity_rows=meta["parity_rows"],
        suite=_suite(data, role, meta),
    )
    return details, objects, jobs


def _examples(roles, meta, data, jobs, objects):
    claim = meta["observations"]["examples"]
    bundle._false(claim, "legal_authority")
    fixture = data.read("lean26", FIXTURE)
    names = _queries(fixture)
    _axioms(jobs[0], "StoppingFeedback.lean", fixture, objects, names)
    same(len(names), claim["checks"], "external fixture count")
    same(len(jobs), claim["commands"], "example command count")

    def digest(key):
        return bundle._hash(meta, "exchange/" + key + ".gz")

    same(digest("dispatch-index.json"), roles["dispatch"]["index"], "dispatch experiment pin")
    products = {}
    for r in jobs[1:]:
        case = r["checked"]
        msg = "complete\n"
        if case in ("Cold", "Warm"):
            tool = "InspectModal.lean"
            source = case.lower() + ".tsv"
            extra = {"selected.tsv": source}
            mode = ["until-kernel-prices"]
            output = case.lower() + "Observed"
            msg = f"until-kernel-prices 1 {meta['files']['exchange/' + source + '.gz']['bytes']}\n"
        elif case == "References":
            tool = "InspectDefinitionReferences.lean"
            extra = {name + ".bin": name + ".bin" for name in ("views", "address", "spill", "long")}
            mode = []
            output = "retrieval"
        else:
            require(case == "Review", "unknown example")
            tool = "InspectDefinitionDispatch.lean"
            extra = {"views.bin": "constructed.bin", "addresses.bin": "where.bin"}
            mode = []
            output = "packets"
        ins = {**objects, tool: bundle._hash(meta, "Tools/" + tool)}
        ins.update({k: digest(p) for k, p in extra.items()})
        dest = output + ".bin"
        products[output] = digest(dest)
        _process(r, ["--run", tool, *mode, *extra, dest], ins, {dest: products[output]}, msg)
    same(products, claim["products"], "example products")
    audit = data.document("lean26", "exchange/audit.json.gz")
    bundle._false(audit, "legal_review", "heldout", "model_executed")
    require(
        audit["role"] == "constructed"
        and audit["synthetic_signs"] is True
        and audit["expected"] == digest("packets.bin") == digest("answers.bin")
        and audit["addresses"] == digest("where.bin")
        and audit["payload"] == digest("constructed.bin")
        and audit["tool"] == bundle._hash(meta, "Tools/InspectDefinitionDispatch.lean"),
        "constructed example scope or output",
    )
    return dict(stopping_queries=len(names), constructed_panel=audit["panels"], legal_review=False)


def _parents(roles, headers, data):
    current = headers["lean26"]
    anchor = roles["lean24"]
    same(
        current["witness_ancestor"],
        dict(
            index_sha256=anchor["index"],
            name=anchor["name"].split("/")[-1],
            revision=anchor["revision"],
        ),
        "historical witness origin",
    )
    for child, parents in (("lean25", [24]), ("lean26", [24, 25])):
        for v in parents:
            doc = headers[child]
            prior = f"lean{v}"
            base = f"proofs/library-v{v}-"
            require(
                bundle._hash(doc, base + "index.json.gz") == roles[prior]["index"]
                and bundle._hash(doc, base + "bindings.json.gz")
                == bundle._hash(headers[prior], BINDINGS),
                "embedded parent archive",
            )
    saved = data.document("lean26", "proofs/library-v25-replaced.json.gz")
    same(
        saved,
        {
            p: data.read("lean25", p).decode("utf-8")
            for p in (
                "IPFSLogic/USCode/ConditionNames.lean",
                "Tests/Modal.lean",
                "Tools/InspectModal.lean",
            )
        },
        "replaced 0.25 source bytes",
    )


def check(selection, roles, headers, data, manifest, inventories):
    versions = bundle._libraries(selection, roles, headers, versions=VERSIONS)
    _parents(roles, headers, data)
    history = _inventory(roles, headers, data, manifest, inventories)
    caches = {}
    previous = None
    historical = None
    for v in VERSIONS:
        role = f"lean{v}"
        meta = headers[role]
        record = manifest["libraries"][str(v)]
        require(
            meta["source_git"] == record["source"]
            and meta["tested_git"] == record["tested_git"]
            and meta["source_root"] == PACKAGE
            and meta["local_suite_cases"] == record["local_cases"],
            "library Git or test source mismatch",
        )
        binding = data.document(role, BINDINGS)
        tape = data.document(role, OBSERVATIONS)
        if previous is not None:
            require(
                set(previous["inventory"]) <= set(binding["inventory"])
                and set(previous["config"]["theorems"]) <= set(binding["config"]["theorems"])
                and len(previous["inventory"]) == meta["stats"]["existing_queries"],
                "dropped historical query",
            )
            text = data.read(role, "IPFSLogic/Constitution/Transcription.lean").decode("utf-8")
            same(
                av.sha(bundle._transcription(text)),
                manifest["paragraphs_sha256"],
                "constitutional paragraph tape changed",
            )
            same(tape["witnesses"], historical, "different historical witness jobs")
        else:
            historical = tape["witnesses"]
        details, caches[role], jobs = _build(data, role, meta, binding, inventories[str(v)], tape)
        versions[str(v)].update(details, tree=record["tree"], tested_git=record["tested_git"])
        previous = binding
    extra = _examples(roles, headers["lean26"], data, jobs["examples"], caches["lean26"])
    replay = witnesses.check(data, headers, caches, historical["reports"])
    return dict(
        versions=versions,
        source_inventory=history,
        historical_witnesses=replay,
        examples=extra,
        lean_executed=False,
        full_profile_parity=False,
        legal_authority=False,
    )
