"""Offline, deterministic controls for the paired U.S. Code study. No Hub or Torch calls."""

import gzip
import subprocess
import sys
import tempfile
import unittest
from copy import deepcopy
from pathlib import Path
from unittest.mock import patch

from scripts import autoformalization_cohort as study

av = study.av


class SelectionTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.catalog = study.catalog.load()
        cls.reference = av.parse(study.DEFAULT.read_bytes())
        cls.roles = study.resolve(cls.reference, cls.catalog["releases"])

    def setUp(self):
        self.s = deepcopy(self.reference)

    def test_clean_shell_needs_no_environment_or_model(self):
        with tempfile.TemporaryDirectory() as tmp:
            p = subprocess.run(
                [sys.executable, "-BIS", study.__file__],
                cwd=tmp,
                env={"HOME": tmp},
                check=True,
                capture_output=True,
                timeout=30,
            )
        self.assertFalse(p.stderr)
        row = av.parse(p.stdout)
        self.assertEqual(row["roles"], self.roles)
        self.assertEqual(len(self.roles), 9)
        for k in (
            "files_checked",
            "model_loaded",
            "legal_authority",
            "training_authorized",
            "lean_executed",
        ):
            self.assertIs(row[k], False)

    def test_scope_selects_both_matched_runs_but_no_historical_weights(self):
        for task in study.TASKS:
            item = self.roles["model_" + task]
            self.assertEqual(item["repo"], "Publicus/legal-ir-autoencoder")
            self.assertTrue(item["name"].endswith("split-v" + str(self.s["version"])))
        self.assertNotEqual(self.roles["current"]["revision"], self.roles["map"]["revision"])

    def test_missing_role_is_refused(self):
        del self.s["roles"]["spans"]
        with self.assertRaisesRegex(ValueError, "incomplete study"):
            study.resolve(self.s, self.catalog["releases"])

    def test_reused_role_is_refused(self):
        self.s["roles"]["contrast"] = self.s["roles"]["passive"]
        with self.assertRaisesRegex(ValueError, "reused release"):
            study.resolve(self.s, self.catalog["releases"])

    def test_pin_mismatch_is_refused_before_any_download(self):
        for kind in ("index", "receipt"):
            q = deepcopy(self.s)
            q["roles"]["model_classes"][kind] = "1" * 64
            with patch.object(study.catalog, "fetch") as f, self.assertRaises(ValueError):
                study.recover(q, self.catalog, ".", download=True)
            f.assert_not_called()

    def test_optional_network_is_off_by_default(self):
        with tempfile.TemporaryDirectory() as d, patch.object(study.catalog, "build_opener") as p:
            with self.assertRaisesRegex(ValueError, "missing or redirected file"):
                study.recover(self.s, self.catalog, d)
            p.assert_not_called()
            self.assertFalse(list(Path(d).iterdir()))
        with self.assertRaisesRegex(ValueError, "directory required"):
            study.recover(self.s, self.catalog, download=True)

    def test_metadata_rejects_dependency_cycle_in_roles(self):
        q = self.s["roles"]
        q["classes"], q["model_classes"] = q["model_classes"], q["classes"]
        with self.assertRaisesRegex(ValueError, "repository mismatch"):
            study.resolve(self.s, self.catalog["releases"])

    def test_unrecognized_version_and_extra_flags(self):
        for bad in (True, 9, 10.0, None):
            with self.subTest(bad=bad), self.assertRaises(ValueError):
                study.resolve(dict(self.s, version=bad), self.catalog["releases"])
        with self.assertRaises(ValueError):
            study.resolve(dict(self.s, admitted=True), self.catalog["releases"])

    def _fixture(self):
        src = self.s["source"]
        product = "hf:justicedao/ipfs_uscode@" + src + "#manifest-sha256:" + self.s["manifest"]
        pins = self.roles
        q = {k: dict(formalized=False, semantic_acceptance=False, source=src) for k in pins}
        q["current"].update(
            schema="ipfs-uscode-training-cache-map/v" + str(self.s["version"]),
            split=self.s["split"],
            previous=pins["map"]["index"],
            span_archive=pins["spans"]["index"],
            revisions=dict(map=pins["map"]["revision"], evidence=pins["spans"]["revision"]),
            role_reassignment=False,
            automatic_admission=False,
            training_qualified=False,
            graph_text_replaced=False,
        )
        for name in study.EVIDENCE:
            q[name].update(
                source=product,
                release=product,
                partition="same",
                inventory="list",
                manifest=self.s["manifest"],
                lookup=pins["lookup"]["index"],
            )
        q["map"].update(corpus_revision=src, training_authorized=False)
        q["spans"]["previous"] = {
            k: {f: pins[k][f] for f in ("repo", "revision", "path", "index")}
            for k in study.EVIDENCE
        }
        for task in study.TASKS:
            q["model_" + task].update(
                schema="ipfs-uscode-paired-decoder-snapshots/v2",
                profile="v" + str(self.s["version"]) + "-" + task,
                review_hold=False,
                proof_revision=pins["current"]["revision"],
                proof_index=pins["current"]["index"],
                split=self.s["split"],
                permission_to_deploy=False,
                legal_authority=False,
                reserve_scored=False,
                heldout_evaluated=False,
                source_complete=False,
                full_legal_text_decoded=False,
            )
        study.validate_release(self.s, self.roles, q)
        return q

    def test_split_revision_and_review_hold(self):
        for field, bad in (
            ("split", "wrong"),
            ("proof_revision", self.roles["map"]["revision"]),
            ("review_hold", True),
            ("review_hold", 0),
            ("profile", "v9-passive"),
            ("legal_authority", True),
            ("reserve_scored", "false"),
            ("formalized", 0),
        ):
            q = self._fixture()
            q["model_passive"][field] = bad
            with self.subTest(field=field), self.assertRaises(ValueError):
                study.validate_release(self.s, self.roles, q)

    def test_quarantined_model_receipt_cannot_replace_current(self):
        name = "hub/model/ipfs-uscode-passive-gb10-split-v9"
        r = self.catalog["releases"][name]
        (digest,) = [x[2] for x in r["files"] if x[0] == "index.json"]
        self.s["roles"]["model_passive"] = dict(
            name=name, receipt=r["receipt_sha256"], index=digest
        )
        with (
            patch.object(study.catalog, "fetch") as f,
            self.assertRaisesRegex(ValueError, "wrong model series"),
        ):
            study.recover(self.s, self.catalog, ".", download=True)
        f.assert_not_called()

    def test_map_and_task_reversal(self):
        for a, b in (("current", "map"), ("model_classes", "model_passive")):
            s = deepcopy(self.s)
            roles = s["roles"]
            roles[a], roles[b] = roles[b], roles[a]
            with self.assertRaisesRegex(ValueError, "series"):
                study.resolve(s, self.catalog["releases"])

    def test_changed_previous_evidence(self):
        for role in study.EVIDENCE:
            q = self._fixture()
            q["spans"]["previous"][role]["index"] = "0" * 64
            with self.subTest(role=role), self.assertRaises(ValueError):
                study.validate_release(self.s, self.roles, q)

    def test_different_source_or_lookup_or_partition(self):
        for name, key in (
            ("classes", "release"),
            ("passive", "lookup"),
            ("contrast", "partition"),
            ("lookup", "inventory"),
            ("current", "previous"),
            ("spans", "source"),
        ):
            q = self._fixture()
            q[name][key] = "other"
            with self.subTest(name=name), self.assertRaises(ValueError):
                study.validate_release(self.s, self.roles, q)


class InputTests(unittest.TestCase):
    def test_reject_duplicate_json_and_changed_archive_bytes(self):
        with tempfile.TemporaryDirectory() as t:
            p = Path(t) / "index.json.gz"
            body = gzip.compress(b'{"x":0,"x":1}')
            p.write_bytes(body)
            f = study.Contents(
                {"n": {"files": [[p.name, len(body), av.sha(body), ""]]}},
                {"current": {"name": "n"}},
                {"current": Path(t)},
            )
            with self.assertRaisesRegex(ValueError, "duplicate JSON"):
                f.document("current", p.name)
            p.write_bytes(b"z" * len(body))
            with self.assertRaisesRegex(ValueError, "changed"):
                f.read("current", p.name)

    def test_oversized_expansion(self):
        with tempfile.TemporaryDirectory() as t, patch.object(study, "LIMIT", 90):
            p = Path(t) / "x.gzip"
            body = gzip.compress(b"q" * 91)
            p.write_bytes(body)
            f = study.Contents(
                {"n": {"files": [[p.name, len(body), av.sha(body), ""]]}},
                {"current": {"name": "n"}},
                {"current": Path(t)},
            )
            with self.assertRaisesRegex(ValueError, "oversized"):
                f.read("current", p.name)

    def test_duplicate_or_disordered_split(self):
        part = dict(
            classes=dict(fit=[0], development=[1], reserved=[2]),
            passive=dict(fit=[3], development=[4], reserved=[5]),
        )
        study.check_split(part)
        for bad in ([True], [False], [2], [3, 3], [8, 6], [], [-1], [5]):
            p = deepcopy(part)
            p["passive"]["fit"] = bad
            with self.subTest(bad=bad), self.assertRaises(ValueError):
                study.check_split(p)

    def test_duplicate_proof_rank(self):
        class Data:
            members = {k: ["a/checked.jsonl.gz"] for k in ("classes", "passive", "contrast")}

            def read(self, *_):
                return b'{"rank":0}\n'

        with self.assertRaisesRegex(ValueError, "duplicate proof"):
            study._proofs(Data())

    def test_feature_hash_and_choice_preservation(self):
        rows = [
            dict(id="r", source="s", target="prefix readallIn"),
            dict(id="r2", source="s2", target="t"),
        ]
        pin = av.sha(study._canonical(rows))
        claim = dict(choice="allIn")
        x = dict(
            id="r",
            target=rows[0]["target"],
            rejected=["prefix readallOut", "prefix readinPossible"],
            reward=1.0,
        )
        study._validate_choices("classes", rows, x, {}, claim, pin)
        for bad in (
            dict(reward=True),
            dict(id="n"),
            dict(rejected=["readallOut", "prefix readinPossible"]),
            dict(rejected=[x["target"], "prefix readinPossible"]),
        ):
            with self.subTest(bad=bad), self.assertRaises(ValueError):
                study._validate_choices("classes", rows, x | bad, {}, claim, pin)
        rows[1]["target"] = "different"
        with self.assertRaisesRegex(ValueError, "features"):
            study._validate_choices("classes", rows, x, {}, claim, pin)

    def test_passive_ternary_codes_and_separation_lemmas(self):
        spec = dict(
            terms=["short", "explicit"],
            relations=["a", "b"],
            cues=["c"],
            polarities=["positive", "negated"],
        )
        base = "label code0 code0 "
        rev = "cue code0 code0 code0 quantpositive"
        target = base + "code0 signpositive proofshort"
        rows = [dict(id="r/encode/0", target=target), dict(target=rev)]
        pin = av.sha(
            study._canonical(
                [
                    dict(rows[0], target="labela signpositive proofshort"),
                    dict(rows[1], target="cuec quantpositive"),
                ]
            )
        )
        rivals = [base + "code1 signpositive proofshort", base + "code0 signnegated proofshort"]
        item = dict(id=rows[0]["id"], target=target, rejected=rivals, reward=1.0)
        goals = [f"IndexedPowers.Rank9.separation{i}" for i in range(2)]
        claim = dict(
            rank=9,
            mention=dict(relation="a", polarity="positive", key="r"),
            goals=goals,
            rivals=[
                dict(relation="b", polarity="positive", lemma=goals[0], changed="relation"),
                dict(relation="a", polarity="negated", lemma=goals[1], changed="polarity"),
            ],
        )
        study._validate_choices("passive", rows, item, spec, claim, pin)
        for change in (
            "code0 signnegated proofexplicit",
            "code1 signnegated proofshort",
            "code2 signnegated proofshort",
            "code9 signnegated proofshort",
        ):
            bad = dict(item, rejected=[rivals[0], base + change])
            with self.subTest(change=change), self.assertRaises(ValueError):
                study._validate_choices("passive", rows, bad, spec, claim, pin)
        with self.assertRaisesRegex(ValueError, "separation"):
            study._validate_choices("passive", rows, item, spec, dict(claim, goals=goals[:1]), pin)

    def test_original_span_proof_and_new_group(self):
        proof = dict(
            rank=7, role="fit", binding="b", goals=["proof"], source_span_id="s", text_sha256="h"
        )
        co = dict(rank=7, source_span_id="s", source_text_sha256="h", entry_cid="e")
        old = dict(
            coordinate=co,
            task="classes",
            role="fit",
            evidence="classes",
            component=9,
            proof_record=av.sha(study._canonical(proof)),
            goals=["proof"],
            span=[1, 3, 1, 4],
            has_scope_prefix=True,
            binding="b",
        )
        pos = dict(rank=7, row=dict(old, component=4, previous_component=9))
        span = dict(
            source_text_sha256="h",
            coordinate_sha256=av.sha(study._canonical(old) + b"\n"),
            entry_cid="e",
            task="classes",
            rank=7,
            has_scope_prefix=True,
            role="fit",
            binding="b",
            span=old["span"],
        )
        pairs = [dict(id="s/" + d, direction=d) for d in ("encode", "decode")]

        def check(p=pos, z=span, t=proof, ab=pairs):
            return study._fit_row("classes", p, old, 4, z, ("classes", t), ab)

        self.assertEqual(check(), ["proof"])
        for k, v in (
            ("coordinate_sha256", "other"),
            ("has_scope_prefix", 1),
            ("binding", "other"),
            ("role", "development"),
            ("entry_cid", "other"),
            ("span", [1, 3, 1, 3]),
        ):
            with self.subTest(k=k), self.assertRaises(ValueError):
                check(z=dict(span, **{k: v}))
        with self.assertRaises(ValueError):
            check(ab=pairs[::-1])
        with self.assertRaises(ValueError):
            check(t=dict(proof, rank=6))
        with self.assertRaises(ValueError):
            check(p=dict(pos, row=dict(pos["row"], component=9)))
