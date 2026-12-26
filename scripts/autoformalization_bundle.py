#!/usr/bin/env python3
"""Recover related US Code, IPFSLogic and Constitution releases and check their lineage."""

from __future__ import annotations

import argparse
import json
import re
import sys
import zlib
from collections import Counter, defaultdict
from pathlib import Path

if __package__:
    from . import autoformalization_cohort as cohort
else:
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    import autoformalization_cohort as cohort

catalog = cohort.catalog
av = catalog.av
require = av.require
same = cohort._same
DEFAULT = catalog.DEFAULT_CATALOG.with_name("autoformalization-bundle.json")
SOURCES = DEFAULT.with_name("autoformalization-lean-sources.json")
LIBRARIES = range(20, 25)
SERIES = {
    **{f"lean{v}": f"logic-library-v{v}" for v in LIBRARIES},
    "tape": "clause-tape-v3",
    "templates": "clause-templates-v4",
    "sites": "definition-sites-v1",
    "references": "definition-references-v1",
    "split": "training-integrity-v20",
    "grammar": "grammar-gb10-v20-v22",
    "proofs": "constitutional-proof-paths-v1",
    "policy": "constitution-proof-policy-gb10-v1",
    "readout": "constitutional-weight-readout-v1",
}
SCHEMAS = {
    **{f"lean{v}": "ipfslogic-published-native-proof-cache/v1" for v in LIBRARIES},
    "tape": "lean-clause-sites/v3",
    "templates": "typed-clause-decks/v4",
    "sites": "definition-site-candidates/v1",
    "references": "definition-reference-candidates/v1",
    "split": "physical-passage-integrity/v20",
    "grammar": "ipfs-uscode-ap1-bilateral/v1",
    "proofs": "constitutional-proof-paths/v1",
    "policy": "constitutional-signed-proof-policy/v1",
    "readout": "constitutional-weight-readout/v1",
}


def _pin(role, suffix, pin, releases):
    kind = "model" if role in ("grammar", "policy") else "dataset"
    return _identity(role, f"hub/{kind}/ipfs-uscode-{suffix}", pin, releases)


def _identity(role, name, pin, releases):
    """Match an independently selected release name, repository and receipt."""
    kind = name.split("/")[1]
    repo = {
        "model": "Publicus/legal-ir-autoencoder",
        "dataset": "Publicus/autoformalization-artifacts",
    }[kind]
    require(pin["name"] == name, f"wrong generation for {role}")
    entry = releases[name]
    receipt = catalog._receipt(name, entry)
    require((entry["repo_type"], entry["repo_id"]) == (kind, repo), "wrong repository")
    (index,) = [f[2] for f in entry["files"] if f[0] == "index.json"]
    same(
        pin,
        dict(name=name, receipt=entry["receipt_sha256"], index=index, revision=entry["revision"]),
        f"release identity changed for {role}",
    )
    return dict(
        **pin,
        repo_type=kind,
        repo_id=repo,
        manifest_sha256=entry["manifest_sha256"],
        link=catalog.url(entry),
        prefix=entry["prefix"],
        files=len(receipt["files"]),
        bytes=receipt["verified_bytes"],
    )


def resolve(selection, releases):
    """The preceding library supplies an index anchor only. Never fetch it implicitly."""
    require(
        set(selection) == {"schema", "roles", "source", "manifest", "predecessor"}
        and selection["schema"] == "autoformalization-bundle/v1"
        and set(selection["roles"]) == set(SERIES),
        "incomplete or unknown bundle",
    )
    earlier = av.parse(cohort.DEFAULT.read_bytes())
    require(
        selection["source"] == earlier["source"] and selection["manifest"] == earlier["manifest"],
        "GraphRAG edition changed",
    )
    _pin("lean19", "logic-library-v19", selection["predecessor"], releases)
    return {
        role: _pin(role, suffix, selection["roles"][role], releases)
        for role, suffix in SERIES.items()
    }


def _inventory(root, members, *, partial=False):
    """Reject leftovers, redirections and undeclared subdirectories inside a release."""
    directories = {str(p) for f in members for p in Path(f).parents}
    found = set()

    def visit(folder):
        for child in folder.iterdir():
            name = child.relative_to(root).as_posix()
            require(not child.is_symlink(), f"redirected member {name}")
            if child.is_dir():
                require(name in directories, f"unlisted directory {name}")
                visit(child)
            else:
                require(name in members and child.is_file(), f"unlisted member {name}")
                found.add(name)

    require(root.resolve() == root, "redirected release root")
    if root.exists():
        visit(root)
    require(partial or found == set(members), "incomplete release directory")


def _payloads(data, role, pin, *, schema=None, packed=()):
    """Compare each stored and expanded member with the archived inner index."""
    meta = data.document(role, "index.json")
    members = data.members[role]
    require(
        members["index.json"][1] == pin["index"] and meta["schema"] == (schema or SCHEMAS[role]),
        f"wrong index for {role}",
    )
    files = meta["files"]
    require(
        not {"index.json", "USAGE.md"}.intersection(files)
        and set(members) == set(files) | {"index.json", "USAGE.md"},
        f"inner inventory differs for {role}",
    )
    require(set(packed) <= files.keys(), "missing precompressed member")
    for path, desc in {**files, "USAGE.md": meta["documentation"]}.items():
        body = data.read(role, path)
        size, sha256 = members[path]
        # Early indexes describe a few already compressed input streams. Their
        # inner identity is the verified stored stream, even after bounded expansion.
        packed_input = path in packed
        same(
            desc,
            dict(
                path=path,
                bytes=size if packed_input else len(body),
                sha256=sha256 if packed_input else av.sha(body),
                stored_bytes=size,
                stored_sha256=sha256,
            ),
            f"inner member differs for {role}/{path}",
        )
    return meta


def _sources(files):
    return {
        p
        for p in files
        if p in {"lakefile.toml", "lean-toolchain", "IPFSLogic.lean"}
        or (p.endswith(".lean") and p.startswith(("IPFSLogic/", "Tests/", "Tools/")))
    }


def _source_sets(manifest, roles, releases):
    """Derive the five archived inventories and the subsequent Git-only update."""
    pins = manifest["libraries"]
    require(
        set(manifest) == {"schema", "libraries", "changes_from_24", "paragraphs_sha256"}
        and manifest["schema"] == "autoformalization-lean-sources/v1"
        and set(pins) == {str(i) for i in range(20, 26)}
        and av.HASH.fullmatch(manifest["paragraphs_sha256"]),
        "wrong source lineage",
    )
    inventories = {}
    for v in LIBRARIES:
        files = releases[roles[f"lean{v}"]["name"]]["files"]
        members = {p: info for p, *info in files}
        inventories[str(v)] = {p: members[p] for p in _sources(members)}
    delta = manifest["changes_from_24"]
    require(
        len(delta) == 34
        and _sources(delta) == set(delta)
        and set(delta).intersection(inventories["24"])
        == {"IPFSLogic.lean", "Tests/Axioms.lean", "lakefile.toml"},
        "wrong 0.25 source changes",
    )
    for path, (n, sha, blob) in delta.items():
        require(
            all(catalog.SEGMENT.fullmatch(s) for s in path.split("/"))
            and type(n) is int
            and 0 <= n <= cohort.LIMIT
            and av.HASH.fullmatch(sha)
            and av.OID.fullmatch(blob),
            "invalid 0.25 source descriptor",
        )
    inventories["25"] = inventories["24"] | delta
    for v, members in inventories.items():
        record = pins[v]
        require(
            set(record) == {"files", "source", "sha256"}
            and set(record["source"]) == {"lift_coding", "ipfs_datasets_py", "hallucinate_app"}
            and all(av.OID.fullmatch(s) for s in record["source"].values())
            and record["files"] == len(members)
            and record["sha256"] == av.sha(av.encode(members)),
            f"wrong source set for 0.{v}",
        )
    return inventories


def _transcription(text):
    """Read the literal pairs in the pinned 0.25 transcription without executing Lean."""
    pairs = re.findall(
        r'^  ⟨⟨[^\n]+⟩,"([0-9a-f]{64})",\n    w ("(?:[^"\\\n]|\\.)*")⟩,?$', text, re.M
    )
    require(len(pairs) == 139, "incomplete 0.25 transcription")
    parts = []
    for identity, encoded in pairs:
        paragraph = json.loads(encoded).encode()
        require(av.sha(paragraph) == identity, "different paragraph spelling")
        parts.extend([identity.encode(), paragraph])
    return b"\0".join(parts)


def check_checkout(root, inventories, paragraphs_sha256):
    """Check the pinned subset only. Allow unrelated build output and extra files."""
    root = Path(root).expanduser().absolute()
    require(root.resolve(strict=True) == root, "redirected Lean root")
    package = root / "lakefile.toml"
    require(
        package.resolve(strict=True) == package
        and package.is_file()
        and package.stat().st_size <= cohort.LIMIT,
        "wrong Lean package",
    )
    digest = av.sha(package.read_bytes())
    matches = [v for v, files in inventories.items() if files["lakefile.toml"][1] == digest]
    require(len(matches) == 1, "expected exactly one selected IPFSLogic package")
    version = matches[0]
    members = inventories[version]
    for path in sorted(members):
        size, sha, blob = members[path]
        try:
            catalog._existing(root / path, dict(bytes=size, sha256=sha, git_blob_sha1=blob))
        except (ValueError, OSError) as exc:
            raise ValueError(f"0.{version} checkout differs at {path}") from exc
    if version in ("25", "26"):
        text = (root / "IPFSLogic/Constitution/Transcription.lean").read_text(encoding="utf-8")
        require(av.sha(_transcription(text)) == paragraphs_sha256, "different paragraph tape")
    return version, len(members)


def _false(doc, *fields):
    for field in fields:
        require(doc[field] is False, f"unexpected claim for {field}")


def _hash(meta, path):
    return meta["files"][path]["sha256"]


def _libraries(selection, roles, headers, *, versions=LIBRARIES):
    prior = selection["predecessor"]
    result = {}
    for v in versions:
        role = f"lean{v}"
        item = headers[role]
        _false(
            item,
            "formalized",
            "full_profile_parity",
            "heldout_evaluation",
            "legal_authority",
            "model_training",
            "semantic_acceptance",
        )
        same(
            item["previous_archive"],
            dict(
                name=prior["name"].split("/")[-1],
                revision=prior["revision"],
                index_sha256=prior["index"],
            ),
            "wrong library predecessor",
        )
        files = _sources(item["files"])
        stats = item["stats"]
        require(
            item["version"] == f"0.{v}.0"
            and item["selection"] == selection["source"]
            and _hash(item, f"proofs/library-v{v - 1}-index.json.gz") == prior["index"]
            and len(files) == stats["files"]
            and sum(p.startswith("IPFSLogic/") or p == "IPFSLogic.lean" for p in files)
            == stats["modules"]
            and (not result or stats["prior"] == result[str(v - 1)]["files"]),
            "inconsistent library history",
        )
        source = item["source_git"]
        require(
            set(source) == {"ipfs_datasets_py", "lift_coding", "hallucinate_app"}
            and all(av.OID.fullmatch(commit) for commit in source.values()),
            "missing source pins",
        )
        result[str(v)] = dict(
            files=len(files),
            modules=stats["modules"],
            theorem_inventory=stats["theorems"],
            recorded_local_tests=item["local_suite_cases"],
            source=source,
        )
        prior = roles[role]
    return result


def _differences(meta, library):
    paths = {p for p in meta["files"] if p.startswith("IPFSLogic/") and p.endswith(".lean")}
    missing = paths.difference(library["files"])
    changed = {p for p in paths - missing if _hash(meta, p) != _hash(library, p)}
    return dict(
        identical=len(paths - missing - changed), changed=sorted(changed), absent=sorted(missing)
    )


def _code(selection, roles, headers, data):
    tape, decks, sites, refs = (headers[r] for r in ("tape", "templates", "sites", "references"))
    for meta in (tape, decks, sites, refs):
        require(
            meta["edition"] == selection["source"] and meta["heldout_included"] is True,
            "wrong structural source",
        )
        _false(meta, "formalized", "heldout_evaluated", "legal_authority")
    for meta in (tape, decks):
        _false(meta, "model_selection")
    for meta in (sites, refs):
        _false(
            meta,
            "model_execution",
            "training",
            "training_authority",
            "semantic_acceptance",
            "raw_source_views_included",
        )
    require(
        sites["hypothetical_queries_only"] is True and refs["lexical_only"] is True,
        "unqualified definitions",
    )
    for parent, child, revision, index, copy in (
        ("tape", decks, "prior", "prior_index", "prior/index.json.gz"),
        ("templates", sites, "template_revision", "template_index", "v4.json.gz"),
        ("sites", refs, "site_revision", "site_index", "definitions/index.json.gz"),
    ):
        require(
            child[revision] == roles[parent]["revision"]
            and child[index] == roles[parent]["index"] == _hash(child, copy),
            f"wrong parent for {copy}",
        )

    summary = data.document("tape", "summary.json")
    physical = data.document("templates", "physical.json")
    counts = data.document("sites", "counts.json")
    links = data.document("references", "links.json")
    _false(summary, "proof_authority", "source_meaning_reviewed", "training")
    _false(physical, "legal_decision", "model_use")
    require(
        tape["point"] == decks["point"] == "us/pl/119/102"
        and tape["plan"] == decks["plan"] == physical["screen"] == summary["plan"]
        and tape["entry"] == decks["encoder"]
        and decks["entry"] == physical["script"]
        and physical["revision"] == selection["source"]
        and _hash(refs, "v4.json.gz") == roles["templates"]["index"]
        and _hash(refs, "counts.json") == _hash(sites, "counts.json"),
        "different clause plan or counts",
    )
    for meta in (decks, sites, refs):
        require(
            _hash(meta, "physical.json") == _hash(decks, "physical.json")
            and _hash(meta, "prior/index.json.gz") == roles["tape"]["index"]
            and _hash(meta, "prior/summary.json.gz") == _hash(tape, "summary.json"),
            "changed source addresses",
        )
    shards = [f"c{i:02}" for i in range(80)]
    same(refs["groups"], sites["groups"], "definition groups differ")
    for groups, expected in ((sites["groups"], shards), (refs["ref_groups"], shards[:-1])):
        same(sorted(p for group in groups.values() for p in group), expected, "shard coverage")
    require(sorted(summary["files"]) == sorted(physical["assigned"]) == shards, "missing shard")
    by_role = Counter()
    for shard in shards:
        item = physical["assigned"][shard]
        by_role.update(item["splits"])
        require(item["count"] == sum(item["splits"].values()), "wrong shard size")
        for meta in (decks, sites, refs):
            require(_hash(meta, f"where/{shard}.bin.gz") == item["sha256"], "address drift")
        path = f"sites/{shard}.bin.gz"
        require(_hash(sites, path) == _hash(refs, path), "different definition sites")
    same(
        sorted(p for p in refs["files"] if p.startswith("occurrences/")),
        [f"occurrences/{s}.bin.gz" for s in shards[:-1]],
        "occurrence shard coverage",
    )
    same(by_role, counts["partitions"], "role allocation")
    same(sites["rows"], counts["counts"], "candidate counts")
    same(refs["rows"], links["counts"], "link counts")
    totals = links["counts"]
    require(
        set(by_role) == set(links["roles"]) == {"train", "validation", "holdout", "canary"},
        "missing partition",
    )
    for field, value in totals.items():
        require(value == sum(row[field] for row in links["roles"].values()), f"wrong {field} total")
    for role, row in links["roles"].items():
        require(row["views"] == by_role[role], "reference partition drift")
    require(
        sum(by_role.values())
        == summary["totals"]["screened"]
        == physical["total"]
        == sites["rows"]["passages"]
        == totals["views"]
        == 541565
        and physical["documents"] == counts["documents"] == totals["documents"] == 62931
        and sites["rows"]["alternatives"] == totals["alternatives"]
        and totals["links"]
        == totals["following"] + totals["preceding"]
        == totals["equivalence"] + totals["exclusion"] + totals["inclusion"],
        "incomplete structural coverage",
    )
    return dict(
        point=tape["point"],
        views=totals["views"],
        records=totals["documents"],
        records_by_partition={k: v["documents"] for k, v in links["roles"].items()},
        views_by_partition=dict(by_role),
        candidate_readings=totals["alternatives"],
        lexical_links=totals["links"],
        locations=totals["hits"],
        competing=totals["multiple"],
        structural_only=True,
        includes_holdout=True,
        source_tapes_replayed=False,
    )


def _programs(meta, role, prefix, fit, observed, plan, replay, numeric, fitted):
    """Connect the recorded programs and the numeric comparison to the same jobs."""
    if role == "grammar":
        train_code = prefix + "fit-program.py.txt"
        eval_code = prefix + "frozen-program.py.txt"
        require(
            plan["components"]["features"] == _hash(meta, prefix + "fit-features.py.txt"),
            "wrong features",
        )
        evidence = {k: _hash(meta, f"panels/{k}/accounting.json.gz") for k in ("fit", "develop")}
        wide = meta["receipts"][prefix + "frozen"][0]
    else:
        train_code, eval_code = "fit/experiment.py.txt", "eval/experiment.py.txt"
        evidence = _hash(meta, "source/gate.json")
        wide = meta["jobs"]["eval"]["report"]
    _false(
        numeric,
        "training_execution",
        "weights_modified",
        "admitted",
        "formalized",
        "heldout_source",
        "legal_authority",
        "proof_authority",
        "reserve_scored",
        "semantic_acceptance",
    )
    require(
        av.OID.fullmatch(plan["source"])
        and fit["head"] == plan["source"] == observed["head"] == replay["source"] == numeric["head"]
        and plan["code"] == _hash(meta, train_code)
        and replay["code"] == _hash(meta, eval_code)
        and replay["evidence"] == observed["proof"] == evidence
        and numeric["fit"] == fitted
        and numeric["wide"] == wide,
        "different program or numeric comparison",
    )


def _run(meta, data, role, prefix, panels, proof, fitted):
    """Bind each training arm to its stages, frozen evaluation and separate edits."""
    grammar = role == "grammar"
    stages = [20, 200] if grammar else [40, 320]
    seeds, arms = [1729, 2718, 3141], ["supervised", "binary", "costed"]
    train_file, eval_file = (
        (prefix + "train.json.gz", prefix + "frozen.json.gz")
        if grammar
        else ("fit.json.gz", "eval.json.gz")
    )
    plan_file, replay_file = (
        (prefix + "fit-plan.json", prefix + "frozen-plan.json")
        if grammar
        else ("fit/plan.json", "eval/plan.json")
    )
    fit, observed, plan, replay = (
        data.document(role, f) for f in (train_file, eval_file, plan_file, replay_file)
    )
    numeric = data.document(role, prefix + "numeric.json.gz")
    _programs(meta, role, prefix, fit, observed, plan, replay, numeric, fitted)
    for run in (fit, observed):
        _false(
            run,
            "development_used_for_gradients",
            "heldout_source",
            "reserve_scored",
            "admitted",
            "training_qualified",
            "proof_authority",
            "formalized",
            "semantic_acceptance",
            "legal_authority",
        )
        require(run["owner_closed"] is run["model_execution"] is True, "unfinished study")
    require(
        fit["training_execution"] is fit["weights_modified"] is True
        and observed["training_execution"] is replay["trained"] is False
        and fit["plan"] == _hash(meta, plan_file)
        and observed["plan"] == _hash(meta, replay_file)
        and fit["panel"] == plan["panel"] == panels["fit"]
        and fit["proof"] == plan["evidence"] == proof
        and replay["fitted"] == fitted
        and plan["steps"] == stages[-1]
        and observed["optimizer_updates"] == observed["reward_updates"] == 0,
        "changed training or evaluation inputs",
    )
    same(observed["inputs_used"], panels, "different evaluation panels")
    same([plan["seeds"], plan["arms"], plan["snapshots"]], [seeds, arms, stages], "wrong plan")
    if grammar:
        _false(observed, "weights_modified")
        same(replay["panels"], panels, "different frozen panel plan")
    else:
        require(
            observed["trained_weights_modified"] is False
            and observed["separate_copy_edited"] is True,
            "edited policy parent",
        )
    checkpoints = {}
    edits = set()
    updates = rewards = 0
    for group, seed in zip(fit["programs"], seeds, strict=True):
        for program, arm in zip(group, arms, strict=True):
            same(
                [program["seed"], program["arm"], program["steps"], program["reward_steps"]],
                [seed, arm, stages[-1], 0 if arm == "supervised" else stages[-1]],
                "arm mismatch",
            )
            require(program["initial"] == group[0]["initial"], "unmatched initial weights")
            updates += program["steps"]
            rewards += program["reward_steps"]
            rows = list(program["checkpoints"])
            require(
                len(rows) == len(stages) and program["final"] == rows[-1]["weights"],
                "missing or changed trained state",
            )
            if grammar:
                edit = program["programmed"]
                require(
                    edit["before"] == program["final"]
                    and edit["after"] != edit["before"]
                    and edit["after"] == edit["checkpoint"]["weights"]
                    and edit["changed"] == ["verdict.bias", "verdict.weight"],
                    "different programmed state",
                )
                rows.append(edit["checkpoint"])
            for i, row in enumerate(rows):
                step = stages[min(i, 1)]
                stage = step if i < 2 else "programmed"
                name = f"seed{seed}-{arm}-{stage}.safetensors"
                require(
                    row["path"] == name
                    and type(row["step"]) is int
                    and row["step"] == step
                    and row["optimizer"] is (i < 2)
                    and av.HASH.fullmatch(row["weights"]),
                    "invalid checkpoint stage",
                )
                path = prefix + "checkpoints/" + name
                _check_file(meta, path, row)
                checkpoints[name] = dict(row, seed=seed, arm=arm)
    same([fit["optimizer_updates"], fit["reward_updates"]], [updates, rewards], "update counts")
    same(replay["files"], [checkpoints[k] for k in sorted(checkpoints)], "evaluation roster")
    for name, record in zip(sorted(checkpoints), observed["programs"], strict=True):
        ref = checkpoints[name]
        same(
            [record[k] for k in ("path", "source", "arm", "weights", "step")],
            [name, ref["sha256"], ref["arm"], ref["weights"], ref["step"]],
            "different parent",
        )
        if not grammar:
            edited = record["policy"]
            require(
                edited["optimizer"] is False
                and edited["step"] == ref["step"]
                and edited["path"] == "policy-" + name
                and av.HASH.fullmatch(edited["weights"])
                and edited["weights"] != ref["weights"],
                "changed policy copy",
            )
            path = "policies/" + edited["path"]
            _check_file(meta, path, edited)
            edits.add(path)
    expected = {prefix + "checkpoints/" + name for name in checkpoints} | edits
    require(
        expected
        == {p for p in meta["files"] if p.startswith(prefix) and p.endswith(".safetensors")},
        "unexpected weight files",
    )
    return dict(
        source_commit=plan["source"],
        parameters=plan["parameters"],
        optimizer_snapshots=18,
        edited_copies=len(expected) - 18,
        recorded_optimizer_updates=updates,
        recorded_reward_updates=rewards,
        training_plan=fit["plan"],
        evaluation_plan=observed["plan"],
    )


def _check_file(meta, path, desc):
    member = meta["files"][path]
    same(
        [desc["sha256"], desc["bytes"]],
        [member["sha256"], member["bytes"]],
        f"checkpoint does not match {path}",
    )


def _panels(split, model, data):
    provenance = data.document("split", "provenance.json")
    allocation = data.document("split", "split.json")
    _false(split, "authority", "training", "heldout_evaluated")
    _false(
        allocation,
        "authority_to_train",
        "challenge_material_exported",
        "heldout_evaluated",
        "legal_equivalence",
        "training_execution",
        "earlier_roles_modified",
    )
    require(
        model["selected_panels"] == _hash(split, "provenance.json")
        and allocation["assignment"] == provenance["allocation"]
        and allocation["edition"] == provenance["edition"] == model["edition"]
        and allocation["source_partition"] == "train",
        "wrong split provenance",
    )
    counts = allocation["count"]
    same(
        counts,
        dict(fit=7536, develop=975, challenge=916, duplicate=205, excluded=2566),
        "changed training split",
    )
    seen = set()
    panels = {}
    for role in ("fit", "develop"):
        prefix = f"panels/{role}/"
        refs = data.document("grammar", prefix + "references.json.gz")
        require(
            refs["role"] == role
            and refs["allocation"] == allocation["assignment"]
            and refs["edition"] == model["edition"]
            and refs["material"]
            == _hash(model, prefix + "surface.bin.gz")
            == provenance["data"][role]
            and _hash(model, prefix + "references.json.gz") == provenance["data"][role + "Map"]
            and len(refs["entries"])
            == counts[role]
            == refs["occurrences"]
            == len(data.rows("grammar", prefix + "source.json.gz"))
            == sum(
                len(data.rows("grammar", prefix + p + ".json.gz"))
                for p in ("positive", "background")
            ),
            "wrong panel or missing rows",
        )
        current = set()
        for item in refs["entries"]:
            require(
                item["role"] == role
                and item["rank"] == item["source"]["rank"]
                and ("rank", item["rank"]) not in current
                and ("normal", item["normal"]) not in current,
                "duplicate or misplaced example",
            )
            current.update((key, item[key]) for key in ("rank", "normal", "root"))
            current.update((key, item["source"][key]) for key in ("component", "legal_id"))
        require(not seen.intersection(current), "fit and development overlap")
        seen.update(current)
        panels[role] = _hash(model, prefix + "graded.json.gz")
    return counts, panels


def _scale(model, data, count):
    """Check the historical width decision against fit mistakes alone."""
    starts = []
    for v in ("20", "21"):
        fit = data.document("grammar", v + "/train.json.gz")
        starts.append([group[0]["initial"] for group in fit["programs"]])
    same(*starts, "changed initialization")
    misses = 0
    for group in fit["programs"]:
        row = group[2]["history"][-1]
        error = count - row["both"] - row["abstain"]
        require(0 <= error <= count, "invalid fit mistakes")
        misses += error
    require(100 * misses > 3 * count, "insufficient historical scale evidence")
    basis = data.document("grammar", "22/fit-plan.json")["scale_basis"]
    same(
        basis,
        dict(
            decision="fit_exceeds_one_percent",
            misses=misses,
            previous=model["receipts"]["21/train"][0],
        ),
        "scale evidence changed",
    )
    return basis


def _grammar(selection, headers, data):
    split, model = headers["split"], headers["grammar"]
    edition = (
        f"hf:justicedao/ipfs_uscode@{selection['source']}#manifest-sha256:{selection['manifest']}"
    )
    require(
        split["edition"] == model["edition"] == edition and model["model_training"] is True,
        "different study edition",
    )
    _false(model, "semantic_acceptance", "legal_authority", "full_code", "heldout")
    counts, panels = _panels(split, model, data)
    matrix = data.document("grammar", "matrix.json")
    summary = data.document("grammar", "summary.json.gz")
    _false(matrix, "source_meaning_reviewed")
    _false(summary, "formalized", "heldout_evaluated", "semantic_acceptance", "legal_authority")
    require(
        summary["table"] == _hash(model, "matrix.json")
        and model["summary"] == _hash(model, "summary.json.gz"),
        "wrong grammar summary",
    )
    names = sorted(
        p.replace("/checkpoints/", "/") for p in model["files"] if p.endswith(".safetensors")
    )
    same(matrix["models"], names, "different model matrix")
    require(len(names) == 81, "incomplete grammar series")
    runs = {}
    for version in ("20", "21", "22"):
        runs[version] = _run(
            model,
            data,
            "grammar",
            version + "/",
            panels,
            _hash(model, "panels/fit/accounting.json.gz"),
            model["receipts"][version + "/train"][0],
        )
    return dict(
        source_partition="train",
        counts=counts,
        challenge_scored=False,
        historical_scale_basis=_scale(model, data, counts["fit"]),
        runs=runs,
    )


def _components(rows):
    """Keep every connected group of identical texts or targets in one partition."""
    shared = defaultdict(set)
    for row in rows:
        for key in ("wording", "wire"):
            shared[key, row[key]].add(row["paragraph"])
    neighbors = defaultdict(set)
    for group in shared.values():
        for p in group:
            neighbors[p].update(group)
    result = {}
    for p in neighbors:
        if p in result:
            continue
        component, pending = set(), {p}
        while pending:
            q = pending.pop()
            component.add(q)
            pending.update(neighbors[q] - component)
        label = av.sha(("CR1/v1\0" + "\0".join(sorted(component))).encode())
        role = "internal" if int(label, 16) % 5 == 0 else "fit"
        for q in component:
            result[q] = [role, label]
    return result


def _intervals(allocation, paragraphs, ledger):
    """Rebuild the complete ordered CR1 ledger, including repeated paragraph bodies."""
    rows = allocation["rows"]
    parts = paragraphs.split(b"\0")
    by_paragraph = allocation["paragraphs"]
    same(by_paragraph, _components(rows), "different paragraph split")
    require(
        len(parts) == 2 * len(by_paragraph) == 278 and len(rows) == 251,
        "incomplete constitutional input",
    )
    prior = None
    positions = set()
    body = b""
    cursor = 0
    readings = []
    lessons = {"fit": [], "internal": []}
    lookup = []
    for rank, row in enumerate(rows, 1):
        key = row["paragraph"]
        if key != prior:
            require(key not in positions and cursor == len(body), "omitted or repeated paragraph")
            i = 2 * len(positions)
            identity, body = parts[i : i + 2]
            require(av.sha(body) == identity.decode("ascii"), "paragraph digest")
            positions.add(key)
            prior, cursor = key, 0
        begin, end = row["begin"], row["end"]
        require(
            type(row["rank"]) is int
            and rank == row["rank"]
            and row["body"] == av.sha(body)
            and type(begin) is type(end) is int
            and cursor == begin < end <= len(body)
            and row["wording"].encode() == body[begin:end],
            "constitutional interval mismatch",
        )
        cursor = end
        rules = row["wire"].split("\n")
        require(type(row["rules"]) is int and row["rules"] == len(rules), "missing reading")
        for ordinal, rule in enumerate(rules, 1):
            readings.append(
                "\t".join(
                    [
                        "CR1",
                        key,
                        row["body"],
                        str(begin),
                        str(end),
                        str(ordinal),
                        ",".join(row["issues"]),
                        rule,
                        row["wording"],
                    ]
                )
            )
        role = by_paragraph[key][0]
        entry = [row[k] for k in ("wording", "wire", "division", "utility")]
        require(entry not in lessons[role], "duplicate lesson")
        lessons[role].append(entry)
        lookup.extend((role, entry, i) for i in range(len(rules)))
    require(
        positions == set(by_paragraph)
        and cursor == len(body)
        and len(readings) == 410
        and "\0".join(readings).encode() == ledger,
        "incomplete CR1 ledger",
    )
    for group in lessons.values():
        group.sort()
    ordered = [(role, lessons[role].index(entry), i) for role, entry, i in lookup]
    return (
        dict(
            paragraphs=len(positions),
            divisions=len({r["division"] for r in rows}),
            bytes=sum(map(len, parts[1::2])),
            intervals=len(rows),
            proposed_readings=len(readings),
        ),
        lessons,
        ordered,
    )


def _certificates(panels, positions):
    """Map the recorded native decisions to each partition's ordered lesson indices."""
    certs = {"fit": [], "internal": []}
    seen = set()
    for line in b"".join(panels).decode("ascii").splitlines():
        item, mode, case, *rest = line.split("\t")
        index, number = int(item), int(case)
        key = index, mode, number
        require(
            0 <= index < len(positions)
            and mode in ("G", "C")
            and number >= 0
            and key not in seen
            and len(rest) >= 3,
            "invalid native decision",
        )
        seen.add(key)
        role, row, rule = positions[index]
        certs[role].append([row, rule, mode, number, *rest])
    require({i for i, _, _ in seen} == set(range(len(positions))), "uncovered reading")
    for items in certs.values():
        items.sort(key=lambda x: (x[0], x[1], x[2] == "C", x[3]))
    return certs


def _constitution(roles, headers, data):
    proofs, model, readout = (headers[k] for k in ("proofs", "policy", "readout"))
    same(
        model["supervision"],
        {k: roles["proofs"][k] for k in ("repo_type", "repo_id", "revision", "manifest_sha256")},
        "different proof release",
    )
    for meta in (proofs, readout):
        _false(
            meta,
            "facts_authenticated",
            "formalized",
            "heldout_evaluated",
            "legal_authority",
            "model_execution",
            "semantic_acceptance",
            "training",
            "training_authority",
        )
        require(meta["all_combinations_synthetic"] is True, "different case assumptions")
    _false(
        model,
        "all_us_code",
        "free_generation",
        "legal_authority",
        "performance_on_unseen_source",
        "semantic_acceptance",
    )
    require(
        model["training"] is model["previously_inspected"] is model["synthetic_facts"] is True
        and model["source"] == roles["proofs"]["prefix"]
        and model["proof_index"] == roles["proofs"]["index"] == _hash(model, "native/index.json")
        and readout["model_index"]
        == roles["policy"]["index"]
        == _hash(readout, "learning/index.json.gz"),
        "different constitutional study",
    )
    for name, field, copy in (
        ("paragraphs.bin.gz", "edition", "text.bin.gz"),
        ("CR1.bin.gz", "ledger", "CR1.bin.gz"),
    ):
        require(
            proofs[field]
            == readout[field]
            == _hash(proofs, name)
            == _hash(readout, name)
            == _hash(model, "native/" + name)
            == _hash(headers["lean24"], "signed/" + copy),
            "changed constitutional input",
        )
    require(
        proofs["ledger"] == _hash(headers["lean24"], "register/readings.bin.gz"),
        "different register",
    )
    for i in range(9):
        name = f"GatePanel{i}.tsv.gz"
        require(
            _hash(proofs, "examples/" + name)
            == _hash(headers["lean24"], "signed/" + name)
            == _hash(model, "native/examples/" + name),
            "different proof panel",
        )
    for path in (
        "eval.json.gz",
        "source/allocation.json.gz",
        *(p for p in model["files"] if p.startswith("policies/")),
    ):
        require(_hash(model, path) == _hash(readout, "learning/" + path), "readout copy changed")
    gate = data.document("policy", "source/gate.json")
    _false(gate, "training_qualified", "legal_authority")
    require(
        gate["previously_observed_development"] is gate["synthetic_facts"] is True
        and gate["proof_index"]
        == model["proof_index"]
        == data.document("policy", "fit/plan.json")["proof_index"]
        and gate["source_rows"] == _hash(model, "source/allocation.json.gz"),
        "wrong prior exposure or source rows",
    )
    native = dict(compiled="widepriceb", first="proofcasepanel", rest="proofcasepanels")
    same(gate["native"], {k: proofs["ids"][v] for k, v in native.items()}, "native jobs")
    panels = [data.read("proofs", f"examples/GatePanel{i}.tsv.gz") for i in range(9)]
    same(gate["products"], [av.sha(p) for p in panels], "native products")
    coverage, lessons, positions = _intervals(
        data.document("policy", "source/allocation.json.gz"),
        data.read("proofs", "paragraphs.bin.gz"),
        data.read("proofs", "CR1.bin.gz"),
    )
    certificates = _certificates(panels, positions)
    sizes = {role: len(rows) for role, rows in certificates.items()}
    same(sizes, dict(fit=8573, internal=2375), "certificate coverage")
    for role, expected in lessons.items():
        path = f"source/{role}.json.gz"
        lesson = data.document("policy", path)
        _false(
            lesson,
            "authenticated_case",
            "formalized",
            "legal_authority",
            "legal_equivalence",
            "training_qualified",
        )
        require(
            lesson["role"] == role
            and model[role] == len(expected)
            and gate["splits"][role] == _hash(model, path),
            "wrong policy split",
        )
        same(lesson["rows"], expected, "different policy lessons")
        same(lesson["proofs"], certificates[role], "different policy certificates")
    for name in ("fit", "eval", "numeric"):
        job = model["jobs"][name]
        require(
            job["success"] is job["released"] is True
            and job["exit"] == 0
            and job["body"] == _hash(model, name + ".json.gz"),
            "missing policy job",
        )
    run = _run(
        model,
        data,
        "policy",
        "",
        gate["splits"],
        _hash(model, "source/gate.json"),
        model["jobs"]["fit"]["report"],
    )
    return dict(
        **coverage,
        certificate_rows=sizes,
        fit=model["fit"],
        internal=model["internal"],
        synthetic_cases=True,
        previously_inspected=True,
        run=run,
    )


def check(selection, roles, data, manifest):
    headers = {}
    for role, pin in roles.items():
        _inventory(data.folders[role], data.members[role])
        headers[role] = _payloads(data, role, pin)
    library = headers["lean24"]
    for v in LIBRARIES:
        same(
            headers[f"lean{v}"]["source_git"],
            manifest["libraries"][str(v)]["source"],
            "archived Git lineage differs",
        )
    require(
        manifest["paragraphs_sha256"] == headers["proofs"]["edition"],
        "0.25 source and constitutional proof inputs differ",
    )
    for role, meta in headers.items():
        if role not in ("split", "policy"):
            require(
                meta["compiler"] == library["compiler"] == "leanprover/lean4:v4.34.1"
                and meta["elf"] == library["elf"],
                "different Lean toolchain",
            )
    return dict(
        compiler=library["compiler"],
        libraries=_libraries(selection, roles, headers),
        dependencies_against_v24={
            k: _differences(headers[k], library) for k in ("grammar", "references")
        },
        us_code=_code(selection, roles, headers, data),
        grammar=_grammar(selection, headers, data),
        constitution=_constitution(roles, headers, data),
    )


def _report(schema, selection, table, roles):
    names = [pin["name"] for pin in roles.values()]
    releases = table["releases"]
    unique = {tuple(f[1:]) for name in names for f in releases[name]["files"]}
    return dict(
        schema=schema,
        snapshot=table["snapshot"],
        selection=av.sha(av.encode(selection)),
        source=selection["source"],
        manifest=selection["manifest"],
        roles=roles,
        files=sum(pin["files"] for pin in roles.values()),
        bytes=sum(pin["bytes"] for pin in roles.values()),
        distinct_files=len(unique),
        distinct_bytes=sum(row[0] for row in unique),
        files_checked=False,
        checkout_files_checked=0,
        lean_executed=False,
        model_loaded=False,
        training_authorized=False,
        heldout_evaluated=False,
        legal_authority=False,
        semantic_acceptance=False,
        formalized=False,
        full_profile_parity=False,
    )


def _open(table, roles, directory, download, *, contents=cohort.Contents):
    releases = table["releases"]
    names = [pin["name"] for pin in roles.values()]
    root = Path(directory).expanduser().absolute()
    for name in names:
        e = releases[name]
        folder = root / e["repo_type"] / e["repo_id"] / e["revision"] / e["prefix"]
        _inventory(folder, {f[0] for f in e["files"]}, partial=download)
    transfers = catalog.fetch_many(table, names, root, verify_only=not download)
    folders = {k: Path(transfers[r["name"]]["directory"]) for k, r in roles.items()}
    totals = {
        k: sum(r[k] for r in transfers.values())
        for k in ("downloaded", "downloaded_bytes", "copied", "copied_bytes")
    }
    return contents(releases, roles, folders), totals


def recover(selection, table, directory=None, *, download=False, lean_source=None):
    releases = table["releases"]
    roles = resolve(selection, releases)
    sources = av.parse(SOURCES.read_bytes())
    inventories = _source_sets(sources, roles, releases)
    result = _report("autoformalization-bundle-report/v1", selection, table, roles)
    result["source_releases"] = sources["libraries"]
    require(directory is not None or not download, "explicit directory required to fetch")
    if lean_source is not None:
        version, count = check_checkout(lean_source, inventories, sources["paragraphs_sha256"])
        result.update(checkout_version=f"0.{version}.0", checkout_files_checked=count)
    if directory is None:
        return result
    data, totals = _open(table, roles, directory, download)
    checks = check(selection, roles, data, sources)
    return dict(result, files_checked=True, checks=checks, transfers=totals)


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "directory", nargs="?", type=Path, help="Verify a recovery directory offline"
    )
    parser.add_argument("--fetch", action="store_true", help="Fetch missing files anonymously")
    parser.add_argument("--lean-source", type=Path, help="Compare a local 0.20–0.25 Lean package")
    parser.add_argument("--out", type=Path, help="Write a new JSON report")
    options = parser.parse_args(argv)
    try:
        report = recover(
            av.parse(DEFAULT.read_bytes()),
            catalog.load(),
            options.directory,
            download=options.fetch,
            lean_source=options.lean_source,
        )
        if options.out:
            av.write(options.out, av.encode(report))
        else:
            sys.stdout.buffer.write(av.encode(report))
    except (
        KeyError,
        ValueError,
        TypeError,
        IndexError,
        OSError,
        EOFError,
        RecursionError,
        zlib.error,
    ) as exc:
        parser.exit(1, f"bundle: {exc}\n")


if __name__ == "__main__":
    main()
