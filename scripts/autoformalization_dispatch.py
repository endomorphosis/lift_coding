"""Join recorded V58 dispatch proofs, source roles and model evidence without execution."""

from __future__ import annotations

import json
import math
import sys
from collections import defaultdict
from pathlib import Path

if __package__:
    from . import autoformalization_bundle as bundle
else:
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    import autoformalization_bundle as bundle

require = bundle.require
same = bundle.same
av = bundle.av
SEEDS = [1729, 2718, 3141]
ARMS = ["supervised", "binary", "costed"]
STAGES = [0, 40, 240]
MODES = ["all", "lexicon", "proof", "rules"]
METRICS = {"loss", "ce", "proof_nll", "forward", "reverse", "binary", "points", "decisions"}
SERIES = {
    "lean26": ("dataset", "logic-library-v26", "ipfslogic-published-native-proof-cache/v1"),
    "split": ("dataset", "training-integrity-v20", "physical-passage-integrity/v20"),
    "prices": ("dataset", "logic-definition-prices-v1", "definition-proof-payments/v1"),
    "ancestor": ("model", "logic-definition-cycles-gb10-v1", "definition-cycle-fit/v1"),
    "dispatch": ("dataset", "logic-definition-dispatch-v1", "definition-multi-agent-returns/v1"),
    "dispatchmodel": (
        "model",
        "logic-definition-dispatch-gb10-v1",
        "definition-review-fit-archive/v1",
    ),
}


def _false(meta, *fields):
    require(all(meta[k] is False for k in fields), "dispatch scope changed")


def _int(value, minimum=0):
    return type(value) is int and value >= minimum


def _digest(value):
    return type(value) is str and av.HASH.fullmatch(value) is not None


def _cid(value):
    return type(value) is str and value.startswith("sha256:") and _digest(value[7:])


def _hash(meta, path):
    result = meta["files"][path]["sha256"]
    require(_digest(result), "invalid dispatch member digest")
    return result


def _encoded(value):
    return (
        json.dumps(
            value, sort_keys=True, separators=(",", ":"), ensure_ascii=False, allow_nan=False
        )
        + "\n"
    ).encode()


def _parent(parent, role):
    same(
        parent,
        {k: role[k] for k in ("repo_type", "repo_id", "revision", "manifest_sha256")},
        "dispatch parent changed",
    )


def _copy(headers, source, target, left, right):
    require(
        _hash(headers[source], left) == _hash(headers[target], right),
        "dispatch embedded member changed",
    )


def _native_copies(headers):
    paths = (
        ["prior.json.gz"]
        + [
            f"panels/{phase}/{name}.gz"
            for phase in ("fit", "develop")
            for name in ("audit.json", "where.bin", "results.bin")
        ]
        + [
            f"projection/{phase}/{name}.gz"
            for phase in ("constructed", "fit", "develop")
            for name in ("audit.json", "where.bin", "answers.bin")
        ]
    )
    same(
        sorted(p for p in headers["dispatchmodel"]["files"] if p.startswith("native/")),
        sorted(["native/index.json"] + ["native/" + p for p in paths]),
        "dispatch native inventory changed",
    )
    for path in paths:
        _copy(headers, "dispatchmodel", "dispatch", "native/" + path, path)


def _identities(roles, headers, data):
    for key, (kind, suffix, schema) in SERIES.items():
        role = roles[key]
        repo = (
            "Publicus/legal-ir-autoencoder"
            if kind == "model"
            else "Publicus/autoformalization-artifacts"
        )
        require(
            role["name"] == f"hub/{kind}/ipfs-uscode-{suffix}"
            and role["repo_type"] == kind
            and role["repo_id"] == repo
            and headers[key]["schema"] == schema,
            "wrong dispatch role",
        )
        require(
            _digest(role["index"])
            and _digest(role["receipt"])
            and _digest(role["manifest_sha256"])
            and type(role["revision"]) is str
            and av.OID.fullmatch(role["revision"]),
            "invalid dispatch identity",
        )
        require(av.sha(data.read(key, "index.json")) == role["index"], "dispatch index changed")
        same(data.document(key, "index.json"), headers[key], "dispatch header changed")
    proof, model = headers["dispatch"], headers["dispatchmodel"]
    require(headers["lean26"]["version"] == "0.26.0", "wrong dispatch library")
    require(
        proof["compiler"] == headers["lean26"]["compiler"] == "leanprover/lean4:v4.34.1"
        and proof["elf"] == headers["lean26"]["elf"],
        "dispatch compiler changed",
    )
    _false(
        proof,
        "formalized",
        "heldout_source",
        "legal_authority",
        "model_execution",
        "semantic_acceptance",
        "source_legal_labels",
        "training",
    )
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
        and proof["synthetic_reports"] is True,
        "dispatch study limits changed",
    )
    _parent(model["supervision"], roles["dispatch"])
    _parent(model["parent"], roles["ancestor"])
    require(
        model["proof_index"] == roles["dispatch"]["index"] == _hash(model, "native/index.json")
        and model["prior_index"] == roles["ancestor"]["index"] == _hash(model, "prior/index.json")
        and proof["prior"] == roles["prices"]["revision"]
        and _hash(proof, "prior.json.gz") == roles["prices"]["index"],
        "dispatch predecessor changed",
    )
    same(data.document("dispatchmodel", "native/index.json"), proof, "native index changed")
    same(
        data.document("dispatchmodel", "prior/index.json"),
        headers["ancestor"],
        "ancestor index changed",
    )
    same(data.document("dispatch", "prior.json.gz"), headers["prices"], "price index changed")
    _native_copies(headers)
    require(
        _hash(headers["lean26"], "exchange/dispatch-index.json.gz") == roles["dispatch"]["index"],
        "library dispatch anchor changed",
    )
    for left, right in (
        ("audit.json", "audit.json"),
        ("where.bin", "where.bin"),
        ("answers.bin", "answers.bin"),
    ):
        _copy(
            headers,
            "lean26",
            "dispatch",
            "exchange/" + left + ".gz",
            "projection/constructed/" + right + ".gz",
        )
    return _variants(proof, headers["lean26"], data)


def _variants(proof, library, data):
    variants = dict(identical=0, terminal_lf=0)
    for path in proof["files"]:
        if path.startswith("IPFSLogic/") and path.endswith(".lean"):
            if _hash(proof, path) == _hash(library, path):
                variants["identical"] += 1
            else:
                a, b = data.read("dispatch", path), data.read("lean26", path)
                require(b == a.rstrip(b"\n") + b"\n", "library dispatch source differs")
                variants["terminal_lf"] += 1
    return variants


def _assignment(headers, data):
    meta = headers["split"]
    _false(meta, "authority", "training", "heldout_evaluated")
    allocation = data.document("split", "split.json")
    _false(
        allocation,
        "authority_to_train",
        "challenge_material_exported",
        "earlier_roles_modified",
        "formalized",
        "heldout_evaluated",
        "legal_equivalence",
        "model_execution",
        "training_execution",
    )
    require(
        allocation["source_partition"] == "train"
        and allocation["assignment"] == _hash(meta, "decisions.json.gz")
        and allocation["decision_input"] == _hash(meta, "facts.json.gz"),
        "dispatch allocation changed",
    )
    facts = data.document("split", "facts.json.gz")["rows"]
    decisions = data.document("split", "decisions.json.gz")["ledger"]
    require(type(facts) is type(decisions) is list, "invalid dispatch assignment tables")
    assigned, ranks = {}, set()
    for row in decisions:
        require(
            type(row) is list and len(row) == 3 and _int(row[0]) and row[0] not in ranks,
            "invalid dispatch assignment row",
        )
        ranks.add(row[0])
        require(row[1] in ("assigned", "excluded", "duplicate_of"), "invalid allocation decision")
        if row[1] == "assigned":
            require(
                type(row[2]) is str and row[2] in ("fit", "develop", "challenge"),
                "invalid assigned role",
            )
            assigned[row[0]] = row[2]
    records, seen = defaultdict(set), set()
    for row in facts:
        require(
            type(row) is list
            and len(row) == 10
            and _int(row[0])
            and row[0] not in seen
            and _cid(row[5]),
            "invalid dispatch fact",
        )
        seen.add(row[0])
        if row[0] in assigned:
            records[row[5]].add(assigned[row[0]])
    require(seen == ranks, "dispatch facts and allocation differ")
    return allocation, records


def _windows(part, audit, obs, cases):
    """Bind every eligible source rank and keep the constructed population separate."""
    ledger = part["ledger"]
    coverage = audit["panels"]
    same(coverage, obs["coverage"], "dispatch projection population")
    same(len(ledger), obs["windows"], "dispatch window count")
    same(len(part["labels"]), coverage["links"], "dispatch link count")
    require(
        part["edition"] == audit["edition"]
        and _int(coverage["views"])
        and all(
            type(r) is list
            and len(r) == 6
            and _int(r[0])
            and r[0] < coverage["views"]
            and type(r[5]) is list
            and r[5]
            for r in ledger
        ),
        "invalid projected window",
    )
    ranks = [r[0] for r in ledger]
    same(ranks, sorted(set(ranks)), "duplicate or unordered dispatch windows")
    if part["role"] == "constructed":
        require(cases is None and audit["source"] is None, "constructed evidence gained a source")
    else:
        same(len(cases), coverage["views"], "dispatch source population")
        same(ranks, [r[0] for r in cases if r[5]], "omitted or extra eligible source window")
    return dict(
        views=coverage["views"],
        windows=len(ranks),
        without_window=coverage["views"] - len(ranks),
        terms=sum(len(r[5]) for r in ledger),
    )


def _panels(headers, data):
    proof, model = headers["dispatch"], headers["dispatchmodel"]
    allocation, assigned = _assignment(headers, data)
    same(
        proof["groups"],
        {"poolart": "constructed", "pooldev": "develop", "poolfitprice": "fit"},
        "dispatch proof groups changed",
    )
    panels, records, stats = {}, {}, {}
    features = data.read("dispatchmodel", "fit/features.py.txt")
    require(features.endswith(b"\n"), "dispatch feature copy changed")
    for phase in ("fit", "develop"):
        old = data.document("dispatch", f"panels/{phase}/audit.json.gz")
        cases = old["requests"]["cases"]
        require(type(cases) is list, "invalid dispatch cases")
        records[phase] = set()
        for rank, row in enumerate(cases):
            require(
                type(row) is list
                and len(row) == 7
                and type(row[0]) is int
                and row[0] == rank
                and _cid(row[1])
                and _int(row[2])
                and _int(row[3])
                and row[3] >= row[2]
                and _digest(row[4])
                and _int(row[5]),
                "invalid dispatch panel case",
            )
            require(assigned.get(row[1]) == {phase}, "dispatch source role changed")
            records[phase].add(row[1])
        require(
            old["role"] == phase
            and old["heldout"] is old["legal_review"] is False
            and old["synthetic_signs"] is True
            and old["training_allowed"] is (phase == "fit"),
            "dispatch panel protection changed",
        )
        source = data.document("dispatchmodel", f"source/{phase}.json.gz")
        gate = data.document("dispatchmodel", f"source/{phase}-gate.json")
        atoms = ["constructed", "fit"] if phase == "fit" else ["develop"]
        require(
            source["schema"] == "definition-review-input/v1"
            and source["role"] == phase
            and type(source["parts"]) is list
            and [p["role"] for p in source["parts"]] == atoms,
            "dispatch model roles changed",
        )
        same(
            source["rows"],
            [x for p in source["parts"] for x in p["ledger"]],
            "dispatch windows omitted or reordered",
        )
        require(
            gate["schema"] == "definition-review-prices/v1"
            and gate["role"] == phase
            and gate["heldout"] is gate["legal_facts"] is False
            and gate["synthetic_reports"] is gate["scoped_candidates_only"] is True
            and set(gate["sources"]) == set(atoms)
            and gate["library"] == proof["ids"][proof["proofs"][0]][0]
            and gate["tool"] == proof["reader"]
            and gate["actions"] == av.sha(features[:-1])
            and gate["panel"] == _hash(model, f"source/{phase}.json.gz"),
            "dispatch gate changed",
        )
        states = available = 0
        by_origin = {}
        for part in source["parts"]:
            atom = part["role"]
            require(
                set(part) == {"role", "edition", "labels", "ledger"}
                and type(part["ledger"]) is type(part["labels"]) is list,
                "invalid dispatch source part",
            )
            audit = data.document("dispatch", f"projection/{atom}/audit.json.gz")
            obs = proof["observations"][atom]
            require(
                audit["schema"] == "definition-review-cohort/v1"
                and audit["role"] == atom
                and audit["heldout"] is audit["legal_review"] is audit["model_executed"] is False
                and audit["optimizer_eligible"] is (atom != "develop")
                and audit["synthetic_signs"] is True
                and av.sha(_encoded(part)) == obs["deck"],
                "dispatch projection changed",
            )
            by_origin[atom] = _windows(part, audit, obs, None if atom == "constructed" else cases)
            if atom != "constructed":
                previous = data.document("dispatch", f"panels/{atom}/audit.json.gz")
                same(
                    audit["source"],
                    dict(
                        edition=allocation["edition"],
                        mapping=previous["prior"]["roster"],
                        material=previous["payload"],
                        assignment=_hash(headers["split"], "decisions.json.gz"),
                        selector=_hash(headers["split"], "provenance.json"),
                    ),
                    "dispatch source assignment changed",
                )
                require(audit["payload"] == previous["payload"], "dispatch material changed")
                for row in part["ledger"]:
                    require(
                        type(row) is list
                        and len(row) == 6
                        and _int(row[0])
                        and row[0] < len(cases)
                        and type(row[5]) is list,
                        "invalid dispatch window",
                    )
                    same(row[1:5], cases[row[0]][1:5], "dispatch window address changed")
                    require(len(row[5]) == cases[row[0]][5], "dispatch reading omitted")
            job = next(k for k, v in proof["groups"].items() if v == atom)
            ids = proof["ids"][job]
            ref = dict(
                address=_hash(proof, f"projection/{atom}/where.bin.gz"),
                text=audit["payload"],
                answer=_hash(proof, f"projection/{atom}/answers.bin.gz"),
                closeout=ids[1],
                edition=audit["edition"],
                native=ids[0],
                views=obs["coverage"]["views"],
                links=obs["coverage"]["links"],
                windows=obs["windows"],
                quotes=obs["coverage"]["quotes"],
                projection=obs["deck"],
                summary=proof["audit"][atom],
            )
            require(
                ref["summary"] == _hash(proof, f"projection/{atom}/audit.json.gz")
                and ref["address"] == audit["addresses"]
                and ref["answer"] == audit["expected"],
                "dispatch native result changed",
            )
            same(ref, gate["sources"][atom], "dispatch gate source changed")
            states += obs["scenarios"]["questions"]
            available += obs["scenarios"]["payable"]
        rows = source["rows"]
        require(
            all(
                type(x) is list
                and len(x) == 6
                and _int(x[0])
                and _cid(x[1])
                and _int(x[2])
                and _int(x[3])
                and x[3] >= x[2]
                and _digest(x[4])
                and type(x[5]) is list
                for x in rows
            ),
            "invalid dispatch input rows",
        )
        terms = [t for x in rows for t in x[5]]
        require(
            all(
                type(t) is list
                and len(t) == 10
                and type(t[6]) is type(t[7]) is list
                and len(t[7]) == 8
                and all(type(v) is int and v in (-1, 1) for v in t[7])
                and all(_int(v) and v < 16 for v in t[6])
                for t in terms
            ),
            "invalid dispatch lexical controls",
        )
        panels[phase] = dict(
            windows=len(rows),
            by_origin=by_origin,
            terms=sum(len(x[5]) for x in rows),
            slots=16 * len({tuple(t[7]) for t in terms}),
            control_slots=sum(len(t[6]) for t in terms),
            states=states,
            available=available,
        )
        stats[phase] = dict(views=len(cases), records=len(records[phase]))
    require(not records["fit"].intersection(records["develop"]), "shared dispatch source record")
    require(
        _int(model["fit"])
        and _int(model["develop"])
        and model["fit"] == panels["fit"]["windows"]
        and model["develop"] == panels["develop"]["windows"],
        "dispatch window totals changed",
    )
    same(
        model["protocol_scenarios"],
        [panels[k]["states"] for k in ("fit", "develop")],
        "dispatch scenario total changed",
    )
    return panels, stats


def _file(meta, path, record):
    same(
        [record["sha256"], record["bytes"]],
        [meta["files"][path]["sha256"], meta["files"][path]["bytes"]],
        "dispatch checkpoint file changed",
    )
    require(_digest(record["weights"]) and _int(record["bytes"], 1), "invalid checkpoint identity")


def _score(score, record, panel, cycle, numeric):
    require(
        score["identity"] == record["weights"]
        and type(score["step"]) is int
        and score["step"] == record["step"],
        "dispatch score parent changed",
    )
    for side in ("left", "right"):
        require(
            type(score[side]) is list
            and len(score[side]) == panel["slots"]
            and all(_int(x) and x < 16 for x in score[side]),
            "dispatch lexical score coverage changed",
        )
    require(
        type(score["picks"]) is str
        and len(score["picks"]) == panel["states"]
        and all(x in "0123456" for x in score["picks"]),
        "dispatch proof score coverage changed",
    )
    require(
        all(type(score[k]) is float and math.isfinite(score[k]) for k in METRICS),
        "invalid dispatch score",
    )
    tally = score["reconstructed"]["tally"]
    require(type(tally) is dict and all(_int(x) for x in tally.values()), "invalid dispatch tally")
    same(
        [tally[k] for k in ("windows", "terms", "states", "available", "withheld")],
        [
            panel["windows"],
            panel["terms"],
            panel["states"],
            panel["available"],
            panel["states"] - panel["available"],
        ],
        "dispatch score scope changed",
    )
    require(tally["control_slots"] == panel["control_slots"], "dispatch control tally changed")
    require(
        tally["proposed"] + tally["abstained"] == tally["states"]
        and tally["paid"] + tally["unpaid"] == tally["proposed"]
        and tally["full"] <= tally["paid"] <= tally["available"]
        and tally["exact"] <= tally["windows"],
        "inconsistent dispatch payment tally",
    )
    rating = score["reconstructed"]["rating"]
    require(
        type(rating) is list
        and len(rating) == 2
        and _int(rating[0])
        and _int(rating[1], 1)
        and rating[0] <= rating[1],
        "invalid dispatch rating",
    )
    require(_digest(cycle["ledger"]), "invalid dispatch cycle ledger digest")
    ct = cycle["tally"]
    require(
        all(_int(x) for x in ct.values())
        and ct["windows"] == panel["windows"]
        and ct["terms"] == panel["terms"]
        and ct["complete"] <= ct["windows"]
        and ct["all_legs"] <= ct["terms"]
        and ct["complete"] == tally["exact"]
        and ct["entire_forward"] == tally["forward"]
        and ct["entire_inverse"] == tally["reverse"],
        "dispatch cycle scope changed",
    )
    n = panel["states"] + 2 * panel["slots"]
    require(
        type(numeric["comparisons"]) is int
        and numeric["comparisons"] == n
        and numeric["differences"] == []
        and type(numeric["gap"]) is float
        and numeric["gap"] == 0.0
        and set(numeric["metrics"]) == METRICS,
        "dispatch numeric scope changed",
    )
    errors = numeric["metrics"]
    require(
        all(type(x) is float and math.isfinite(x) and 0 <= x < 1e-4 for x in errors.values())
        and errors["decisions"] == 0.0
        and type(numeric["error"]) is float
        and numeric["error"] == max(errors.values()),
        "dispatch numeric disagreement",
    )
    return n


def _programs(headers, data, panels):
    meta = headers["dispatchmodel"]
    plan, replay = (data.document("dispatchmodel", p + "/plan.json") for p in ("fit", "eval"))
    reports = {
        k: data.document("dispatchmodel", k + ".json.gz") for k in ("fit", "eval", "numeric")
    }
    fit, wide, numeric = (reports[k] for k in ("fit", "eval", "numeric"))
    for key, run in reports.items():
        job = meta["jobs"][key]
        require(
            type(job["exit"]) is int
            and job["exit"] == 0
            and job["source_unchanged"] is job["released"] is job["success"] is True
            and job["gpu"] is (key != "numeric")
            and job["job"] == run["job"]
            and job["body"] == _hash(meta, key + ".json.gz")
            and _digest(job["report"])
            and _digest(job["closeout"]),
            "unfinished dispatch job",
        )
        _false(
            run,
            "admitted",
            "formalized",
            "heldout_source",
            "legal_authority",
            "proof_authority",
            "reserve_scored",
            "semantic_acceptance",
        )
        require(
            run["model_execution"] is True
            and run["external_calls"] == 0
            and run["network_guard"]["socket_denial_verified"] is True,
            "dispatch execution scope changed",
        )
        if key != "numeric":
            design = plan if key == "fit" else replay
            _false(run, "development_used_for_gradients", "training_qualified")
            require(
                run["owner_closed"] is True
                and run["plan"] == _hash(meta, key + "/plan.json")
                and design["code"] == _hash(meta, key + "/experiment.py.txt")
                and run["proof"] == design["evidence"] == _hash(meta, "source/fit-gate.json")
                and run["panel"] == design["panel"] == _hash(meta, "source/fit.json.gz"),
                "dispatch program inputs changed",
            )
    require(
        plan["schema"] == "definition-review-optimization/v1"
        and replay["schema"] == "definition-review-locked/v1"
        and plan["source"] == replay["source"] == fit["head"] == wide["head"] == numeric["head"]
        and type(plan["source"]) is str
        and av.OID.fullmatch(plan["source"])
        and replay["trained"] == numeric["fit"] == meta["jobs"]["fit"]["report"]
        and numeric["wide"] == meta["jobs"]["eval"]["report"]
        and replay["develop"] == _hash(meta, "source/develop.json.gz"),
        "dispatch fitting parent changed",
    )
    _false(plan, "training_qualified", "legal_authority")
    _false(replay, "legal_authority")
    _false(numeric, "training_execution", "weights_modified")
    require(
        fit["training_execution"] is fit["weights_modified"] is True
        and wide["training_execution"] is wide["trained_weights_modified"] is False
        and wide["separate_copy_edited"] is True
        and wide["weights_modified"] is True
        and type(replay["parameter_updates"]) is int
        and replay["parameter_updates"] == 0
        and type(wide["optimizer_updates"]) is type(wide["reward_updates"]) is int
        and wide["optimizer_updates"] == wide["reward_updates"] == 0,
        "dispatch evaluation modified training",
    )
    same(
        [plan[k] for k in ("seeds", "arms", "snapshots")],
        [SEEDS, ARMS, STAGES],
        "dispatch plan changed",
    )
    same([replay[k] for k in ("seeds", "arms")], [SEEDS, ARMS], "dispatch replay changed")
    same(sorted(replay["edits"]), sorted(MODES), "dispatch edit modes changed")
    require(
        type(plan["steps"]) is int
        and plan["steps"] == 240
        and type(meta["parameters"]) is int
        and meta["parameters"] == plan["parameters"] == replay["parameters"] == 9063,
        "dispatch architecture changed",
    )
    same(plan["warm"], replay["warm"], "dispatch warm start changed")
    _copy(headers, "dispatchmodel", "ancestor", "prior/fit.json.gz", "fit.json.gz")
    history = data.document("dispatchmodel", "prior/fit.json.gz")
    require(len(history["programs"]) == len(SEEDS), "dispatch ancestor roster changed")
    for seed, group in zip(SEEDS, history["programs"], strict=True):
        old = group[2]
        path = f"seed{seed}-costed-240.safetensors"
        _copy(headers, "dispatchmodel", "ancestor", "prior/" + path, "checkpoints/" + path)
        require(
            old["seed"] == seed
            and old["arm"] == "costed"
            and old["checkpoints"][-1]["weights"] == old["final"]
            and plan["warm"][str(seed)] == _hash(meta, "prior/" + path),
            "dispatch warm ancestor changed",
        )
    saved, updates, rewards = {}, 0, 0
    require(len(fit["programs"]) == len(SEEDS), "missing dispatch seed")
    for seed, group in zip(SEEDS, fit["programs"], strict=True):
        require(len(group) == len(ARMS), "missing dispatch arm")
        for arm, program in zip(ARMS, group, strict=True):
            same(
                [program[k] for k in ("seed", "arm", "steps", "reward_steps")],
                [seed, arm, 240, 0 if arm == "supervised" else 240],
                "dispatch arm changed",
            )
            require(
                program["initial"] == group[0]["initial"]
                and len(program["checkpoints"]) == len(STAGES),
                "dispatch initial state changed",
            )
            for step, record in zip(STAGES, program["checkpoints"], strict=True):
                name = f"seed{seed}-{arm}-{step}.safetensors"
                require(
                    record["path"] == name
                    and type(record["step"]) is int
                    and record["step"] == step
                    and record["optimizer"] is (step != 0),
                    "dispatch stage changed",
                )
                _file(meta, "checkpoints/" + name, record)
                saved[name] = dict(record, seed=seed, arm=arm)
            require(
                program["initial"] == program["checkpoints"][0]["weights"]
                and program["final"] == program["checkpoints"][-1]["weights"],
                "dispatch final state changed",
            )
            updates += program["steps"]
            rewards += program["reward_steps"]
    same(
        [fit["optimizer_updates"], fit["reward_updates"]],
        [updates, rewards],
        "dispatch update totals",
    )
    same(
        replay["files"],
        [{k: v for k, v in saved[n].items() if k not in ("seed", "arm")} for n in sorted(saved)],
        "dispatch replay file roster changed",
    )
    require(len(wide["programs"]) == len(saved), "dispatch scores missing")
    cycles = data.document("dispatchmodel", "cycles.json.gz")
    same(sorted(cycles), sorted(saved), "dispatch cycle roster changed")
    same(sorted(numeric["results"]), sorted(saved), "dispatch numeric roster changed")
    copies, compared, scores = set(), 0, 0
    for name, q in zip(sorted(saved), wide["programs"], strict=True):
        ref = saved[name]
        same(
            [q[k] for k in ("path", "sha256", "weights", "step", "seed", "arm")],
            [ref[k] for k in ("path", "sha256", "weights", "step", "seed", "arm")],
            "dispatch score checkpoint changed",
        )
        require(
            set(q["edits"]) == (set(MODES) if ref["step"] == 240 else set()),
            "dispatch edited roster changed",
        )
        modes = {"learned": (q["learned"], ref)}
        for mode, item in q["edits"].items():
            record = item["receipt"]
            path = mode + "-" + name
            require(
                record["path"] == path
                and record["optimizer"] is False
                and type(record["step"]) is int
                and record["step"] == 240
                and record["weights"] != ref["weights"],
                "dispatch edited parent changed",
            )
            _file(meta, "policies/" + path, record)
            copies.add("policies/" + path)
            modes[mode] = (item["panels"], record)
        labels = sorted(mode + "-" + role for mode in modes for role in panels)
        same(sorted(cycles[name]), labels, "dispatch cycle score roster changed")
        same(sorted(numeric["results"][name]), labels, "dispatch numeric score roster changed")
        for mode, (values, record) in modes.items():
            same(sorted(values), sorted(panels), "dispatch score roles changed")
            for role, panel in panels.items():
                label = mode + "-" + role
                compared += _score(
                    values[role],
                    record,
                    panel,
                    cycles[name][label],
                    numeric["results"][name][label],
                )
                scores += 1
    expected = {"checkpoints/" + name for name in saved} | copies
    same(
        sorted(
            p for p in meta["files"] if p.endswith(".safetensors") and not p.startswith("prior/")
        ),
        sorted(expected),
        "dispatch weight inventory changed",
    )
    return dict(
        base_checkpoints=len(saved),
        edited_copies=len(copies),
        score_panels=scores,
        recorded_numeric_comparisons=compared,
        recorded_optimizer_updates=updates,
        recorded_reward_updates=rewards,
    )


def check(roles, headers, data):
    """Check recorded identities and coverage, without reconstructing text or running models."""
    variants = _identities(roles, headers, data)
    panels, source = _panels(headers, data)
    run = _programs(headers, data, panels)
    return dict(
        source_roles=source,
        panels=panels,
        source_variants_against_v26=variants,
        run=run,
        recorded_evidence_only=True,
        source_text_reconstructed=False,
        predictions_recomputed=False,
        tensors_checked=False,
        numeric_replays=0,
        lean_executed=False,
        model_loaded=False,
        training_authorized=False,
        heldout_evaluated=False,
        legal_authority=False,
        semantic_acceptance=False,
        formalized=False,
        full_profile_parity=False,
    )
