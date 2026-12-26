"""Offline metadata regressions; fixtures contain no recovered code or model tensors."""

import copy
import hashlib
import math
import unittest

from scripts import autoformalization_dispatch as dispatch


def digest(value):
    return hashlib.sha256(value.encode()).hexdigest()


class MemoryData:
    def __init__(self):
        self.documents = {}
        self.bodies = {}
        self.headers = {}

    def put(self, role, path, value):
        self.documents[role, path] = value
        return self.put_bytes(role, path, dispatch._encoded(value))

    def put_bytes(self, role, path, body):
        self.bodies[role, path] = body
        result = dict(bytes=len(body), sha256=hashlib.sha256(body).hexdigest())
        self.headers.setdefault(role, {"files": {}})["files"][path] = result
        return result

    def read(self, role, path):
        return self.bodies[role, path]

    def document(self, role, path):
        return self.documents[role, path]


def score_fixture(panel=None):
    panel = panel or dict(windows=1, terms=1, slots=16, control_slots=1, states=2, available=1)
    record = dict(weights=digest("weights"), step=240)
    tally = dict(
        windows=1,
        terms=1,
        states=2,
        available=1,
        withheld=1,
        proposed=1,
        abstained=1,
        paid=1,
        unpaid=0,
        full=1,
        exact=1,
        control_slots=1,
        forward=1,
        reverse=1,
    )
    score = dict(
        identity=record["weights"],
        step=240,
        left=[0] * panel["slots"],
        right=[0] * panel["slots"],
        picks="01",
        reconstructed=dict(tally=tally, rating=[1, 1]),
    )
    score.update({key: 0.0 for key in dispatch.METRICS})
    cycle = dict(
        ledger=digest("cycle"),
        tally=dict(windows=1, terms=1, complete=1, all_legs=1, entire_forward=1, entire_inverse=1),
    )
    numeric = dict(
        comparisons=panel["states"] + 2 * panel["slots"],
        differences=[],
        gap=0.0,
        error=0.0,
        metrics={key: 0.0 for key in dispatch.METRICS},
    )
    return score, record, panel, cycle, numeric


def assignment_fixture():
    data = MemoryData()
    facts = [
        [i, "row", 0, 0, "metadata", "sha256:" + digest(str(i)), "span", "a", "b", "c"]
        for i in (91, 203)
    ]
    decisions = dict(ledger=[[91, "assigned", "fit"], [203, "assigned", "develop"]])
    data.put("split", "facts.json.gz", dict(rows=facts))
    data.put("split", "decisions.json.gz", decisions)
    flags = {
        key: False
        for key in (
            "authority_to_train",
            "challenge_material_exported",
            "earlier_roles_modified",
            "formalized",
            "heldout_evaluated",
            "legal_equivalence",
            "model_execution",
            "training_execution",
        )
    }
    data.put(
        "split",
        "split.json",
        dict(
            flags,
            source_partition="train",
            assignment=data.headers["split"]["files"]["decisions.json.gz"]["sha256"],
            decision_input=data.headers["split"]["files"]["facts.json.gz"]["sha256"],
        ),
    )
    data.headers["split"].update(authority=False, training=False, heldout_evaluated=False)
    return data


def program_fixture():
    data = MemoryData()
    role = "dispatchmodel"
    for path in ("source/fit-gate.json", "source/fit.json.gz", "source/develop.json.gz"):
        data.put(role, path, {})
    for phase in ("fit", "eval"):
        data.put_bytes(role, phase + "/experiment.py.txt", b"fixture-only\n")
    saved, groups, history, warm = {}, [], [], {}
    for seed in dispatch.SEEDS:
        path = f"seed{seed}-costed-240.safetensors"
        desc = data.put_bytes(role, "prior/" + path, path.encode())
        data.headers.setdefault("ancestor", {"files": {}})["files"]["checkpoints/" + path] = desc
        warm[str(seed)] = desc["sha256"]
        history.append(
            [
                {},
                {},
                dict(
                    seed=seed,
                    arm="costed",
                    final=digest(path),
                    checkpoints=[dict(weights=digest(path))],
                ),
            ]
        )
        group = []
        for arm in dispatch.ARMS:
            checkpoints = []
            for step in dispatch.STAGES:
                name = f"seed{seed}-{arm}-{step}.safetensors"
                desc = data.put_bytes(role, "checkpoints/" + name, name.encode())
                weights = digest(f"{seed}-initial" if step == 0 else name)
                record = dict(desc, path=name, weights=weights, step=step, optimizer=step != 0)
                checkpoints.append(record)
                saved[name] = dict(record, seed=seed, arm=arm)
            group.append(
                dict(
                    seed=seed,
                    arm=arm,
                    steps=240,
                    reward_steps=0 if arm == "supervised" else 240,
                    initial=checkpoints[0]["weights"],
                    final=checkpoints[-1]["weights"],
                    checkpoints=checkpoints,
                )
            )
        groups.append(group)
    data.put(role, "prior/fit.json.gz", dict(programs=history))
    data.headers["ancestor"]["files"]["fit.json.gz"] = data.headers[role]["files"][
        "prior/fit.json.gz"
    ]
    files = data.headers[role]["files"]
    source = digest("source")[:40]
    plan = dict(
        schema="definition-review-optimization/v1",
        source=source,
        code=files["fit/experiment.py.txt"]["sha256"],
        evidence=files["source/fit-gate.json"]["sha256"],
        panel=files["source/fit.json.gz"]["sha256"],
        seeds=dispatch.SEEDS[:],
        arms=dispatch.ARMS[:],
        snapshots=dispatch.STAGES[:],
        steps=240,
        parameters=9063,
        warm=warm,
        legal_authority=False,
        training_qualified=False,
    )
    data.put(role, "fit/plan.json", plan)
    replay = dict(
        schema="definition-review-locked/v1",
        source=source,
        code=files["eval/experiment.py.txt"]["sha256"],
        evidence=plan["evidence"],
        panel=plan["panel"],
        develop=files["source/develop.json.gz"]["sha256"],
        seeds=dispatch.SEEDS[:],
        arms=dispatch.ARMS[:],
        edits=["lexicon", "proof", "all", "rules"],
        parameters=9063,
        warm=copy.deepcopy(warm),
        parameter_updates=0,
        legal_authority=False,
        trained=digest("fit original"),
        files=[
            {k: v for k, v in saved[n].items() if k not in ("seed", "arm")} for n in sorted(saved)
        ],
    )
    data.put(role, "eval/plan.json", replay)
    panels = {
        key: dict(windows=1, terms=1, slots=16, control_slots=1, states=2, available=1)
        for key in ("fit", "develop")
    }
    observed, cycles, comparisons = [], {}, {}
    for name in sorted(saved):
        record = saved[name]
        q = {k: record[k] for k in ("path", "sha256", "weights", "step", "seed", "arm")}
        q.update(learned={}, edits={})
        cycles[name], comparisons[name] = {}, {}
        modes = {"learned": record}
        if record["step"] == 240:
            for mode in dispatch.MODES:
                path = mode + "-" + name
                desc = data.put_bytes(role, "policies/" + path, path.encode())
                edit = dict(desc, path=path, weights=digest(path), step=240, optimizer=False)
                q["edits"][mode] = dict(receipt=edit, panels={})
                modes[mode] = edit
        for mode, ref in modes.items():
            for phase in panels:
                score, _, _, cycle, numeric = score_fixture(panels[phase])
                score.update(identity=ref["weights"], step=ref["step"])
                target = q["learned"] if mode == "learned" else q["edits"][mode]["panels"]
                target[phase] = score
                label = mode + "-" + phase
                cycles[name][label], comparisons[name][label] = cycle, numeric
        observed.append(q)
    data.put(role, "cycles.json.gz", cycles)
    flags = {
        k: False
        for k in (
            "admitted",
            "formalized",
            "heldout_source",
            "legal_authority",
            "proof_authority",
            "reserve_scored",
            "semantic_acceptance",
            "development_used_for_gradients",
            "training_qualified",
        )
    }
    common = dict(
        flags,
        model_execution=True,
        external_calls=0,
        network_guard=dict(socket_denial_verified=True),
        owner_closed=True,
        head=source,
    )
    reports = dict(
        fit=dict(
            common,
            job="fit",
            plan=files["fit/plan.json"]["sha256"],
            proof=plan["evidence"],
            panel=plan["panel"],
            training_execution=True,
            weights_modified=True,
            optimizer_updates=2160,
            reward_updates=1440,
            programs=groups,
        ),
        eval=dict(
            common,
            job="eval",
            plan=files["eval/plan.json"]["sha256"],
            proof=plan["evidence"],
            panel=plan["panel"],
            training_execution=False,
            weights_modified=True,
            trained_weights_modified=False,
            separate_copy_edited=True,
            optimizer_updates=0,
            reward_updates=0,
            programs=observed,
        ),
        numeric=dict(
            common,
            job="numeric",
            fit=digest("fit original"),
            wide=digest("eval original"),
            training_execution=False,
            weights_modified=False,
            results=comparisons,
        ),
    )
    jobs = {}
    for phase, report in reports.items():
        desc = data.put(role, phase + ".json.gz", report)
        jobs[phase] = dict(
            job=phase,
            exit=0,
            source_unchanged=True,
            released=True,
            success=True,
            gpu=phase != "numeric",
            report=digest(phase + " original"),
            body=desc["sha256"],
            closeout=digest(phase + " closeout"),
        )
    data.headers[role].update(jobs=jobs, parameters=9063)
    return data, panels


class DispatchTests(unittest.TestCase):
    def test_window_coverage_separates_constructed_and_unselected_source_cases(self):
        def entry(i, terms):
            return [i, "cid", 0, 10, "hash", terms]

        cases = [entry(0, 0), entry(1, 1), entry(2, 0), entry(3, 2)]
        part = dict(edition="e", role="fit", labels=["a"], ledger=[entry(1, [0]), entry(3, [1, 2])])
        audit = dict(edition="e", panels=dict(views=4, links=1), source={})

        def check(p):
            obs = dict(windows=len(p["ledger"]), coverage=audit["panels"])
            return dispatch._windows(p, audit, obs, cases)

        self.assertEqual(check(part), dict(views=4, windows=2, without_window=2, terms=3))
        for rows in (
            [entry(1, [0])],
            [entry(1, [0]), entry(1, [0])],
            [entry(0, [0]), entry(3, [1])],
            [entry(1, []), entry(3, [1])],
            [entry(True, [0]), entry(3, [1])],
            list(reversed(part["ledger"])),
        ):
            with self.assertRaises(ValueError):
                check(dict(part, ledger=rows))
        with self.assertRaises(ValueError):
            check(dict(part, role="constructed"))
        with self.assertRaises(ValueError):
            check(dict(part, labels=[]))

    def test_native_inventory_rejects_an_omitted_member(self):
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
        proof = {p: {"sha256": digest(p)} for p in paths}
        model = {"native/" + p: copy.deepcopy(v) for p, v in proof.items()}
        model["native/index.json"] = {"sha256": digest("index")}
        headers = {"dispatch": {"files": proof}, "dispatchmodel": {"files": model}}
        dispatch._native_copies(headers)
        del model["native/projection/develop/answers.bin.gz"]
        with self.assertRaisesRegex(ValueError, "native inventory"):
            dispatch._native_copies(headers)

    def test_valid_scores_cover_all_declared_positions(self):
        self.assertEqual(dispatch._score(*score_fixture()), 34)

    def test_score_rejects_wrong_parent(self):
        values = score_fixture()
        values[0]["identity"] = digest("another checkpoint")
        with self.assertRaisesRegex(ValueError, "parent"):
            dispatch._score(*values)

    def test_score_rejects_omitted_slot_or_decision(self):
        for field in ("left", "picks"):
            with self.subTest(field=field):
                values = score_fixture()
                values[0][field] = values[0][field][:-1]
                with self.assertRaises(ValueError):
                    dispatch._score(*values)

    def test_boolean_counts_do_not_receive_numeric_credit(self):
        values = score_fixture()
        values[0]["reconstructed"]["tally"]["windows"] = True
        with self.assertRaisesRegex(ValueError, "tally"):
            dispatch._score(*values)

    def test_cycle_and_score_cannot_disagree(self):
        values = score_fixture()
        values[3]["tally"]["complete"] = 0
        with self.assertRaisesRegex(ValueError, "cycle"):
            dispatch._score(*values)

    def test_numeric_nonfinite_or_extra_metric_is_rejected(self):
        for change in (
            lambda n: n["metrics"].update(loss=math.nan),
            lambda n: n["metrics"].update(unsupported=0.0),
        ):
            values = score_fixture()
            change(values[4])
            with self.assertRaises(ValueError):
                dispatch._score(*values)

    def test_assignment_uses_global_facts_and_record_identity(self):
        data = assignment_fixture()
        _, records = dispatch._assignment(data.headers, data)
        self.assertEqual(records["sha256:" + digest("91")], {"fit"})
        self.assertEqual(records["sha256:" + digest("203")], {"develop"})

    def test_duplicate_or_boolean_assignment_rank_is_rejected(self):
        for replacement in (True, 91):
            data = assignment_fixture()
            data.documents["split", "decisions.json.gz"]["ledger"][1][0] = replacement
            with self.assertRaisesRegex(ValueError, "assignment row"):
                dispatch._assignment(data.headers, data)

    def test_allocation_does_not_authorize_training(self):
        data = assignment_fixture()
        data.documents["split", "split.json"]["authority_to_train"] = True
        with self.assertRaisesRegex(ValueError, "scope"):
            dispatch._assignment(data.headers, data)

    def test_source_variants_are_not_relabelled_byte_identical(self):
        data = MemoryData()
        for role, body in (("dispatch", b"example\n\n"), ("lean26", b"example\n")):
            data.put_bytes(role, "IPFSLogic/Sample.lean", body)
        self.assertEqual(
            dispatch._variants(data.headers["dispatch"], data.headers["lean26"], data),
            dict(identical=0, terminal_lf=1),
        )
        data.put_bytes("lean26", "IPFSLogic/Sample.lean", b"different\n")
        with self.assertRaisesRegex(ValueError, "source differs"):
            dispatch._variants(data.headers["dispatch"], data.headers["lean26"], data)

    def test_complete_program_rosters_and_distinct_job_identities(self):
        data, panels = program_fixture()
        result = dispatch._programs(data.headers, data, panels)
        self.assertEqual((result["base_checkpoints"], result["edited_copies"]), (27, 36))
        self.assertEqual(result["score_panels"], 126)
        self.assertNotEqual(
            data.headers["dispatchmodel"]["jobs"]["fit"]["body"],
            data.headers["dispatchmodel"]["jobs"]["fit"]["report"],
        )

    def test_program_rejects_changed_fitting_parent(self):
        data, panels = program_fixture()
        data.documents["dispatchmodel", "eval/plan.json"]["trained"] = digest("stale fit")
        with self.assertRaisesRegex(ValueError, "fitting parent"):
            dispatch._programs(data.headers, data, panels)

    def test_program_rejects_missing_checkpoint_or_edited_policy(self):
        for mutate in (
            lambda d: d.documents["dispatchmodel", "fit.json.gz"]["programs"][0][0][
                "checkpoints"
            ].pop(),
            lambda d: next(
                q
                for q in d.documents["dispatchmodel", "eval.json.gz"]["programs"]
                if q["step"] == 240
            )["edits"].pop("rules"),
        ):
            data, panels = program_fixture()
            mutate(data)
            with self.assertRaises(ValueError):
                dispatch._programs(data.headers, data, panels)

    def test_program_rejects_edited_score_bound_to_base_weights(self):
        data, panels = program_fixture()
        program = next(
            q
            for q in data.documents["dispatchmodel", "eval.json.gz"]["programs"]
            if q["step"] == 240
        )
        program["edits"]["rules"]["panels"]["develop"]["identity"] = program["weights"]
        with self.assertRaisesRegex(ValueError, "score parent"):
            dispatch._programs(data.headers, data, panels)

    def test_program_rejects_development_updates_or_legal_claim(self):
        for field in ("optimizer_updates", "legal_authority"):
            data, panels = program_fixture()
            data.documents["dispatchmodel", "eval.json.gz"][field] = True
            with self.assertRaises(ValueError):
                dispatch._programs(data.headers, data, panels)

    def test_parent_manifest_and_embedded_copy_are_both_checked(self):
        role = dict(
            repo_type="dataset",
            repo_id="Publicus/example",
            revision="a" * 40,
            manifest_sha256=digest("manifest"),
        )
        dispatch._parent(copy.deepcopy(role), role)
        stale = dict(role, manifest_sha256=digest("stale"))
        with self.assertRaisesRegex(ValueError, "parent"):
            dispatch._parent(stale, role)
        headers = {
            "a": {"files": {"x": {"sha256": digest("a")}}},
            "b": {"files": {"x": {"sha256": digest("b")}}},
        }
        with self.assertRaisesRegex(ValueError, "embedded"):
            dispatch._copy(headers, "a", "b", "x", "x")


if __name__ == "__main__":
    unittest.main()
