"""Offline byte-study controls with optional integration against the recovered profile."""

import json
import os
import socket
import struct
import unittest
from copy import deepcopy
from unittest.mock import patch

from scripts import autoformalization_civic as civic
from scripts import autoformalization_exchange as exchange


class CodecTests(unittest.TestCase):
    def test_exact_end_marker_and_unfinished_bytes_are_preserved(self):
        self.assertEqual(civic._sequences(struct.pack("<HB", 2, 1) + b"\xffx", 1), [(b"\xffx", 1)])
        self.assertEqual(
            civic._sequences(struct.pack("<HB", 1280, 0) + b"x" * 1280, 1), [(b"x" * 1280, 0)]
        )

    def test_incomplete_short_outputs_and_extra_material_are_rejected(self):
        for value in (
            b"",
            b"\0",
            struct.pack("<HB", 1, 0) + b"x",
            struct.pack("<HB", 1, 2) + b"x",
            struct.pack("<HB", 1280, 1) + b"x" * 1280,
            struct.pack("<HB", 4, 1) + b"x",
            struct.pack("<HB", 1, 1) + b"xy",
        ):
            with self.subTest(size=len(value)), self.assertRaises(ValueError):
                civic._sequences(value, 1)

    def test_shared_source_or_rule_connects_whole_paragraphs_transitively(self):
        rows = [
            dict(paragraph="p1", wording="alpha", wire="first"),
            dict(paragraph="p2", wording="alpha", wire="second"),
            dict(paragraph="p3", wording="beta", wire="second"),
        ]
        assigned, count = civic._components(rows)
        self.assertEqual(count, 1)
        self.assertEqual(len({tuple(v) for v in assigned.values()}), 1)
        self.assertEqual(assigned["p1"][1], civic.av.sha(b"CR1/v1\0p1\0p2\0p3"))


class LocalData:
    """Apply test mutations in memory over the verified archive reader."""

    def __init__(self, contents):
        self.contents = contents
        self.documents = {}
        self.byte_changes = {}

    def read(self, role, member):
        key = role, member
        if key in self.byte_changes:
            return self.byte_changes[key]
        return self.contents.read(role, member)

    def document(self, role, member):
        key = role, member
        return self.documents.get(key, json.loads(self.read(role, member)))

    def rows(self, role, member):
        return self.document(role, member)

    def changed(self, role, member):
        value = deepcopy(self.document(role, member))
        self.documents[role, member] = value
        return value


@unittest.skipUnless(
    os.environ.get("AUTOFORMALIZATION_EXCHANGE_ARCHIVES"),
    "optional local recovery directory required",
)
class LocalStudyTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        table = exchange.catalog.load()
        roles = exchange.resolve(
            exchange.av.parse(exchange.DEFAULT.read_bytes()), table["releases"]
        )
        cls.roles = {k: roles[k] for k in civic.ROLES}
        cls.contents, _ = exchange.bundle._open(
            table,
            cls.roles,
            os.environ["AUTOFORMALIZATION_EXCHANGE_ARCHIVES"],
            False,
            contents=exchange.Contents,
        )
        cls.headers = {k: cls.contents.document(k, "index.json") for k in cls.roles}

    def setUp(self):
        self.data = LocalData(self.contents)

    def check(self, roles=None, headers=None):
        with patch.object(socket, "socket", side_effect=AssertionError("network forbidden")):
            return civic.check(roles or self.roles, headers or self.headers, self.data)

    def test_full_local_studies_and_failed_probe_accounting(self):
        result = self.check()
        self.assertEqual(result["source"]["certificate_rows"], dict(fit=8573, internal=2375))
        self.assertEqual(result["rounds"]["1"]["individual_judgments"], 4518)
        self.assertEqual(result["rounds"]["2"]["resumed_parents"], 9)
        self.assertEqual(result["rounds"]["2"]["additional_optimizer_updates"], 55296)
        self.assertEqual(
            result["rounds"]["2"]["failed_attempts"], dict(cuda_probes=1, refused_evaluations=1)
        )
        self.assertEqual(max(result["rounds"]["1"]["fit_bilateral"]), 36)
        self.assertEqual(max(result["rounds"]["2"]["fit_bilateral"]), 84)
        self.assertEqual(set(result["rounds"]["2"]["internal_bilateral"]), {0})
        for key in (
            "model_loaded",
            "lean_executed",
            "legal_authority",
            "semantic_acceptance",
            "heldout_evaluated",
            "training_authorized",
        ):
            self.assertIs(result[key], False)
        json.dumps(result, allow_nan=False)

    def test_incomplete_roles_and_wrong_publication_generation(self):
        wrong = deepcopy(self.roles)
        wrong.pop("judgment2")
        with self.assertRaisesRegex(ValueError, "incomplete civic"):
            self.check(roles=wrong)
        wrong = deepcopy(self.headers)
        wrong["packed2"]["proof"]["index"] = self.roles["judgment1"]["index"]
        with self.assertRaisesRegex(ValueError, "judgment publication"):
            self.check(headers=wrong)

    def test_source_component_certificate_cannot_be_relabelled(self):
        doc = self.data.changed("judgment1", "source/allocation.json.gz")
        first = next(iter(doc["paragraphs"]))
        doc["paragraphs"][first][1] = "0" * 64
        with self.assertRaisesRegex(ValueError, "paragraph components"):
            self.check()

    def test_native_certificate_omission_is_not_rewarded(self):
        self.data.changed("judgment1", "source/internal.json.gz")["proofs"].pop()
        with self.assertRaisesRegex(ValueError, "proof lessons"):
            self.check()

    def test_changed_native_score_and_missing_eos_are_rejected(self):
        key = "packed1", "results/Read.tsv.gz"
        self.data.byte_changes[key] = self.data.read(*key) + b"0\t0\t0\t0\t0\n"
        with self.assertRaisesRegex(ValueError, "native score mismatch"):
            self.check()
        self.data.byte_changes.clear()
        name = self.headers["packed1"]["checkpoints"][0][:-12]
        key = "packed1", "samples/" + name + "-direct.bin.gz"
        body = bytearray(self.data.read(*key))
        body[2] = 2
        self.data.byte_changes[key] = bytes(body)
        with self.assertRaisesRegex(ValueError, "length or EOS"):
            self.check()

    def test_compiler_object_and_receipt_are_bound_to_the_native_run(self):
        doc = self.data.changed("packed1", "results/lean.json.gz")
        doc["reports"][0]["inputs"]["IPFSLogic/Native.olean"] = "0" * 64
        with self.assertRaisesRegex(ValueError, "compiled input"):
            self.check()
        self.data.documents.clear()
        self.data.changed("packed1", "observations/Read.json")["receipt"] = "0" * 64
        with self.assertRaisesRegex(ValueError, "native call"):
            self.check()

    def test_program_numeric_and_resume_provenance(self):
        for role, member, field in (
            ("packed1", "fit/plan.json", "code"),
            ("packed1", "results/numeric.json.gz", "fit"),
        ):
            self.data.documents.clear()
            self.data.changed(role, member)[field] = "0" * 64
            with self.subTest(field=field), self.assertRaises(ValueError):
                self.check()
        self.data.documents.clear()
        doc = self.data.changed("packed2", "results/train.json.gz")
        doc["programs"][0][0]["resume"]["sha256"] = "0" * 64
        with self.assertRaisesRegex(ValueError, "resume checkpoint"):
            self.check()

    def test_cumulative_step_labels_do_not_inflate_additional_updates(self):
        doc = self.data.changed("packed2", "results/train.json.gz")
        doc["optimizer_updates"] = 9 * 8192
        with self.assertRaisesRegex(ValueError, "incremental update"):
            self.check()

    def test_failed_probe_and_output_changes_cannot_be_promoted(self):
        doc = self.data.changed("packed2", "results/prior-attempt.json")
        doc["success"] = True
        with self.assertRaisesRegex(ValueError, "failed civic attempt"):
            self.check()
        self.data.documents.clear()
        doc = self.data.changed("packed2", "results/evaluation-refusal.json")
        first = next(iter(doc["files"]))
        doc["files"][first] = "0" * 64
        with self.assertRaisesRegex(ValueError, "repair changed outputs"):
            self.check()

    def test_metadata_repair_must_not_change_decoder_behavior(self):
        doc = self.data.changed("packed2", "previous/decode-plan.json")
        doc["directions"] += " changed"
        with self.assertRaisesRegex(ValueError, "repair changed behavior"):
            self.check()


if __name__ == "__main__":
    unittest.main()
