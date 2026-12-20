"""Offline controls for resuming a matched training experiment."""

import unittest
from copy import deepcopy
from unittest.mock import patch

from scripts import autoformalization_experiment as api

av = api.av


def digest(n):
    return av.sha(str(n).encode())


def row(role, n, group):
    return dict(
        role=role,
        task="passive",
        component=group,
        coordinate=dict(rank=n, source_span_id="uscode-span-" + digest(n)),
    )


class Roles(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.table = api.catalog.load()
        cls.cohort = av.parse(api.cohorts.DEFAULT.read_bytes())
        cls.selection = av.parse(api.DEFAULT.read_bytes())

    def setUp(self):
        self.study = deepcopy(self.selection)

    def validate(self):
        return api.resolve(self.study, self.cohort, self.table["releases"])

    def test_metadata_does_not_open_a_payload(self):
        with patch.object(api.catalog, "fetch", side_effect=AssertionError):
            x = api.recover(self.study, self.cohort, self.table)
            self.assertEqual(sum(z["files"] for z in x["roles"].values()), 107)
            for k in (
                "files_checked",
                "promoted",
                "training_authorized",
                "legal_authority",
                "model_loaded",
                "lean_executed",
            ):
                self.assertIs(x[k], False)

    def test_fetch_requires_an_explicit_directory(self):
        with self.assertRaisesRegex(ValueError, "directory"):
            api.recover(self.study, self.cohort, self.table, download=True)

    def test_reference_swaps_are_detected_without_downloading(self):
        r = self.study["roles"]
        r["development"], r["fit"] = r["fit"], r["development"]
        with self.assertRaisesRegex(ValueError, "role"):
            self.validate()

    def test_role_alias(self):
        r = self.study["roles"]
        r["fit"] = r["model"]
        with self.assertRaises(ValueError):
            self.validate()

    def test_metadata_cannot_request_promotion(self):
        for x in (True, 0, None, "false"):
            with self.subTest(x=x), self.assertRaises(ValueError):
                self.study["promotable"] = x
                self.validate()

    def test_split_and_source_drift(self):
        for k in ("cohort", "split", "source"):
            with self.subTest(k=k), self.assertRaises(ValueError):
                self.study = dict(self.selection, **{k: digest(k)})
                self.validate()

    def test_independent_index_and_revision_checks(self):
        for k in ("revision", "index", "receipt"):
            with self.subTest(k=k), self.assertRaises(ValueError):
                self.study = deepcopy(self.selection)
                self.study["roles"]["model"][k] = digest(k)[
                    : len(self.selection["roles"]["model"][k])
                ]
                self.validate()

    def test_a_different_calculation_cannot_claim_this_profile(self):
        self.study["profile"] = "unrelated/v1"
        with self.assertRaises(ValueError):
            self.validate()

    def test_changed_member(self):
        table = deepcopy(self.table)
        table["releases"][self.study["roles"]["model"]["name"]]["files"][0][2] = digest("corrupt")
        with self.assertRaises(ValueError):
            api.recover(self.study, self.cohort, table)


class SourceIdentity(unittest.TestCase):
    def test_joint_group_inside_one_role(self):
        self.assertEqual(
            api.separation([row("fit", 0, 0), row("fit", 1, 0)], [row("development", 2, 2)]), 2
        )

    def test_shared_outer_section(self):
        with self.assertRaises(ValueError):
            api.separation([row("fit", 0, 0)], [row("development", 1, 0)])

    def test_same_rank_or_span_in_another_group(self):
        a, b = row("fit", 0, 0), row("development", 1, 2)
        for k in a["coordinate"]:
            changed = deepcopy(b)
            changed["coordinate"][k] = a["coordinate"][k]
            with self.subTest(k=k), self.assertRaises(ValueError):
                api.separation([a], [changed])

    def test_reserved(self):
        with self.assertRaises(ValueError):
            api.separation([row("fit", 0, 0)], [row("reserved", 1, 2)])

    def test_boolean_index(self):
        with self.assertRaises(ValueError):
            api.separation([row("fit", False, 0)], [row("development", 1, 2)])

    def test_invalid_span(self):
        x = row("fit", 0, 0)
        x["coordinate"]["source_span_id"] = "uscode-span-corrupt"
        with self.assertRaises(ValueError):
            api.separation([x], [row("development", 1, 2)])


class Models(unittest.TestCase):
    def setUp(self):
        self.inputs = dict(training_receipts=[])
        self.out = []
        for seed in (1729, 2718, 3141):
            group = dict(seed=seed, models=[])
            for arm in ("control", "support", "compact"):
                file = digest((arm, seed))
                state = digest(file)
                group["models"].append(dict(arm=arm, weight_file=file, final_state=state))
                self.out.append(dict(arm=arm, seed=seed, weight_file=file, final=state))
            self.inputs["training_receipts"].append(group)

    def test_complete_match(self):
        self.assertEqual(len(api.match_weights(self.inputs, self.out)), 9)

    def test_mismatched_tensor(self):
        self.out[-1]["final"] = self.out[0]["final"]
        with self.assertRaises(ValueError):
            api.match_weights(self.inputs, self.out)

    def test_matching_but_reused_file(self):
        name = self.out[0]["weight_file"]
        self.inputs["training_receipts"][1]["models"][0]["weight_file"] = self.out[3][
            "weight_file"
        ] = name
        with self.assertRaises(ValueError):
            api.match_weights(self.inputs, self.out)

    def test_wrong_roster(self):
        self.out.pop()
        with self.assertRaises(ValueError):
            api.match_weights(self.inputs, self.out)


class Checkpoint(unittest.TestCase):
    def setUp(self):
        self.states = {}
        self.plan = dict(evidence=digest(7), choices=digest(8), training=digest(9), updates=832)
        self.w = dict(example=[0.5])
        self.state = av.sha(av.encode(self.w)[:-1])
        self.train = dict(
            schema="paired-copy-initialized-cuda/v1",
            final_state_sha256=self.state,
            evidence_sha256=self.plan["evidence"],
            training_pairs_sha256=self.plan["training"],
            choices_sha256=self.plan["choices"],
            evaluation_used_for_updates=False,
            authority=False,
            epoch_checkpoints=[{}, {}],
        )
        for e in [16, 32]:
            self.update(
                e,
                dict(
                    schema="paired-copy-checked-epoch/cuda-v1",
                    epoch=e,
                    updates=e * 26,
                    contract=digest(10),
                    weights=self.w,
                ),
            )

    def update(self, e, state):
        b = av.encode(state)
        self.states[f"trial-epoch-{e}.json.gzip"] = b
        h = av.sha(b)
        self.train["epoch_checkpoints"][e // 16 - 1] = dict(
            epoch=e, sha256=h, bytes=len(b), file=f"epoch-{e:03d}-{h}.json"
        )

    def verify(self):
        api.check_state(
            "trial",
            self.state,
            av.encode(dict(weights=self.w, training=self.train)),
            self.plan,
            lambda _, name: self.states[name],
        )

    def test_correct_links(self):
        self.verify()

    def test_wrong_content_length(self):
        self.train["epoch_checkpoints"][0]["bytes"] += 1
        with self.assertRaises(ValueError):
            self.verify()

    def test_changed_restart_even_with_new_hash(self):
        b = self.states["trial-epoch-32.json.gzip"]
        for edit in (
            dict(contract=digest(11)),
            dict(updates=True),
            dict(weights=dict(example=[0.75])),
        ):
            with self.subTest(edit=edit), self.assertRaises(ValueError):
                self.update(32, av.parse(b) | edit)
                self.verify()

    def test_wrong_evidence(self):
        self.train["evidence_sha256"] = digest(17)
        with self.assertRaises(ValueError):
            self.verify()

    def test_evaluation_training_mix(self):
        self.train["evaluation_used_for_updates"] = True
        with self.assertRaises(ValueError):
            self.verify()
