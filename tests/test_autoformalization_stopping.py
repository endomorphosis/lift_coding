"""Synthetic integrity controls and an explicit offline selected-archive check."""

import copy
import os
import tempfile
import unittest
from pathlib import Path

from scripts import autoformalization_exchange as exchange
from scripts import autoformalization_stopping as stopping


class BytesData:
    def __init__(self, files):
        self.files = files
        self.members = {
            role: {name: (len(raw), stopping.av.sha(raw)) for name, raw in entries.items()}
            for role, entries in files.items()
        }

    def read(self, role, name):
        return self.files[role][name]


def encoded(value):
    return stopping.av.encode(value)


class InventoryTests(unittest.TestCase):
    def setUp(self):
        self.directory = tempfile.TemporaryDirectory()
        self.addCleanup(self.directory.cleanup)
        self.root = Path(self.directory.name)
        self.data = BytesData({"feedback": {"body.bin": b"data, not executable code"}})
        self.data.folders = {"feedback": self.root}
        self.meta = dict(
            schema="uslm-pilot-file-inventory/v1",
            release="example-v1",
            repository="Publicus/autoformalization-artifacts",
            scope={"admitted": False},
            inventory={
                "body.bin": dict(bytes=25, sha256=stopping.av.sha(b"data, not executable code"))
            },
            bytes=25,
            prior_parts=[],
        )
        # Use the actual byte length rather than a character count.
        self.meta["inventory"]["body.bin"]["bytes"] = len(self.data.read("feedback", "body.bin"))
        self.meta["bytes"] = self.meta["inventory"]["body.bin"]["bytes"]
        self.pin = dict(
            repo_type="dataset", repo_id=self.meta["repository"], prefix="releases/example-v1"
        )
        self.sync()

    def sync(self):
        self.data.files["feedback"]["index.json"] = encoded(self.meta)
        self.data.members["feedback"] = {
            name: (len(raw), stopping.av.sha(raw))
            for name, raw in self.data.files["feedback"].items()
        }
        for name, raw in self.data.files["feedback"].items():
            path = self.root / name
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_bytes(raw)
        self.pin.update(
            index=stopping.av.sha(encoded(self.meta)),
            files=len(self.data.members["feedback"]),
            bytes=sum(v[0] for v in self.data.members["feedback"].values()),
        )

    def add_part(self, **changes):
        part = dict(
            schema="uslm-pilot-cache-part/v1",
            release="example-v1",
            scope=copy.deepcopy(self.meta["scope"]),
            inventory=copy.deepcopy(self.meta["inventory"]),
        )
        part.update(changes)
        body = encoded(part)
        self.data.files["feedback"]["parts/cache-01.json"] = body
        self.meta["prior_parts"] = [
            dict(path="parts/cache-01.json", bytes=len(body), sha256=stopping.av.sha(body))
        ]
        self.sync()

    def check(self):
        return stopping._pilot("feedback", self.pin, self.data)

    def test_complete_inventory_and_cache_part(self):
        self.add_part()
        self.assertEqual(self.check()["release"], "example-v1")

    def test_cache_part_scope_cannot_be_transplanted(self):
        self.add_part(scope={"admitted": True})
        with self.assertRaisesRegex(ValueError, "scope"):
            self.check()

    def test_duplicate_cache_part_is_refused(self):
        self.add_part()
        self.meta["prior_parts"] *= 2
        self.sync()
        with self.assertRaisesRegex(ValueError, "duplicate"):
            self.check()

    def test_cache_part_cannot_invent_an_entry(self):
        self.add_part(inventory={"other.bin": self.meta["inventory"]["body.bin"]})
        with self.assertRaisesRegex(ValueError, "unlisted"):
            self.check()

    def test_index_inventory_byte_pin_is_checked(self):
        self.meta["inventory"]["body.bin"]["sha256"] = "0" * 64
        self.sync()
        with self.assertRaisesRegex(ValueError, "byte pin"):
            self.check()

    def test_extra_file_is_not_silently_ignored(self):
        (self.root / "extra.txt").write_text("unexpected")
        with self.assertRaisesRegex(ValueError, "unlisted"):
            self.check()

    def test_redirected_member_is_refused(self):
        path = self.root / "body.bin"
        path.unlink()
        path.symlink_to(self.root / "index.json")
        with self.assertRaisesRegex(ValueError, "redirected"):
            self.check()

    def test_path_traversal_is_refused(self):
        self.meta["inventory"]["../escape.bin"] = self.meta["inventory"].pop("body.bin")
        self.sync()
        with self.assertRaisesRegex(ValueError, "member name"):
            self.check()

    def test_bool_is_not_a_byte_count(self):
        with self.assertRaises(ValueError):
            stopping._descriptor(dict(bytes=True, sha256="0" * 64))


def verdict(index=0, *, unsupported=False):
    row = dict(
        model="mapped-0",
        denominator="conditional",
        i=index,
        id=str(index),
        kind="unsupported" if unsupported else "exact",
        source_bytes=2,
        application_bytes=0 if unsupported else 7,
    )
    row.update(dict.fromkeys(stopping.METRICS, not unsupported))
    row["wrong_despite_reverse"] = False
    return row


class VerdictTests(unittest.TestCase):
    def test_recount_retains_unsupported_denominator(self):
        rows = [verdict()] + [verdict(i, unsupported=True) for i in range(1, 25)]
        data = BytesData(
            {
                "stopping": {
                    "evaluation/mapped-0-verdicts.jsonl": b"".join(encoded(row) for row in rows)
                }
            }
        )
        cohort = dict(
            size=25,
            outcome={"exact": 1, "unsupported": 24},
            eligible_input=1,
            generated=1,
            returned=1,
            exact_program=1,
            exact_reverse=1,
            inverse_projected=1,
            reverse_recovered=1,
            verified_pair=1,
            wrong_despite_reverse=0,
            source_bytes=50,
            application_bytes=7,
        )
        raw = data.read("stopping", "evaluation/mapped-0-verdicts.jsonl")
        measured = {
            "mapped-0": dict(
                cohorts={"conditional": cohort},
                results=dict(bytes=len(raw), sha256=stopping.av.sha(raw)),
            )
        }
        report = stopping._measure(data, "stopping", "evaluation/", measured, {"conditional": 25})
        self.assertEqual(
            report["mapped-0"],
            dict(total=25, generated=1, returned=1, verified_pair=1, unsupported=24),
        )

    def test_duplicate_verdict_is_refused(self):
        with self.assertRaisesRegex(ValueError, "duplicate"):
            stopping._cohorts([verdict(), verdict()], "mapped-0")

    def test_integer_success_is_not_boolean_evidence(self):
        row = verdict()
        row["verified_pair"] = 1
        with self.assertRaisesRegex(ValueError, "untyped"):
            stopping._cohorts([row], "mapped-0")

    def test_joint_success_requires_both_directions(self):
        row = verdict()
        row["exact_reverse"] = False
        with self.assertRaisesRegex(ValueError, "inconsistent"):
            stopping._cohorts([row], "mapped-0")


class ScopeTests(unittest.TestCase):
    def test_projected_receipt_cannot_claim_full_native_evidence(self):
        value = dict(
            admission=False,
            full_receipt=True,
            projection_of=dict(bytes=10, sha256="1" * 64),
            summary={},
        )
        with self.assertRaisesRegex(ValueError, "authority"):
            stopping._projection(value)

    def test_false_authority_flag_is_type_strict(self):
        with self.assertRaises(ValueError):
            stopping._false({"admitted": 0}, "admitted")

    def test_selected_model_profile_has_exact_parameter_count(self):
        scope = dict.fromkeys(
            (
                "admission",
                "authority",
                "gold",
                "legal_review",
                "pretrained",
                "promotion",
                "proof_reward",
            ),
            False,
        )
        scope["parameter_count"] = 20231
        headers = {k: {"scope": copy.deepcopy(scope)} for k in ("stopping", "stoppingmodel")}
        with self.assertRaisesRegex(ValueError, "model size"):
            stopping._stopping({}, None, headers)

    def test_feedback_donor_must_join_the_selected_historical_pair(self):
        data = BytesData({"stoppingmodel": {"stopping/mapped/192/model.json": b"opaque weights"}})
        scope = dict(
            admitted=False,
            eligible_for_legal_use=False,
            promoted=False,
            proof_authority=False,
            statutory_training=False,
            family=stopping.STOP_FAMILY,
            private_lean_extension=True,
            training_source="fictional TRAIN only",
            historical_donor=dict(
                data="9" * 40,
                weights="2" * 40,
                release="earlier",
                sha256=stopping.av.sha(b"opaque weights"),
            ),
        )
        headers = {
            "stopping": {"release": "earlier"},
            "feedback": dict(scope=copy.deepcopy(scope)),
            "feedbackmodel": dict(
                scope=copy.deepcopy(scope),
                release="later",
                repository="Publicus/legal-ir-autoencoder",
            ),
        }
        headers["feedback"]["scope"]["companion"] = dict(
            release="later", repository="Publicus/legal-ir-autoencoder", revision="3" * 40
        )
        roles = {
            "stopping": {"revision": "1" * 40},
            "stoppingmodel": {"revision": "2" * 40},
            "feedbackmodel": {"revision": "3" * 40},
        }
        with self.assertRaisesRegex(ValueError, "historical stopping donor"):
            stopping._feedback(roles, data, headers)


class GenerationAndSubsetTests(unittest.TestCase):
    def generation(self, **changes):
        row = dict(
            id=0,
            generation=dict(
                target_access=False, teacher_forcing=False, ended=False, status="incomplete"
            ),
        )
        row["generation"].update(changes)
        body = encoded(row)
        return BytesData(
            {
                "stopping": {
                    "generation/mapped-0/encode.jsonl": body,
                    "generation/mapped-0/decode.jsonl": body,
                }
            }
        )

    def test_incomplete_generation_stays_in_the_denominator(self):
        result = stopping._generation(self.generation(), "mapped-0", 1)
        self.assertEqual(result["encode"], dict(rows=1, status={"incomplete": 1}))

    def test_generation_must_not_access_the_target(self):
        with self.assertRaisesRegex(ValueError, "authority"):
            stopping._generation(self.generation(target_access=True), "mapped-0", 1)

    def test_generation_population_cannot_be_shortened(self):
        with self.assertRaisesRegex(ValueError, "population"):
            stopping._generation(self.generation(), "mapped-0", 2)

    def test_unissued_generation_remains_a_counted_row(self):
        raw = encoded(dict(id=0, generation=None))
        data = BytesData(
            {
                "stopping": {
                    f"generation/mapped-0/{side}.jsonl": raw for side in ("encode", "decode")
                }
            }
        )
        result = stopping._generation(data, "mapped-0", 1)
        self.assertEqual(result["decode"], dict(rows=1, status={"not_issued": 1}))

    def test_subset_must_include_its_local_dependency(self):
        data = BytesData(
            {
                "feedback": {
                    "lean/IPFSLogic/USCode/TrailingCondition.lean": b"import IPFSLogic.Missing\n"
                }
            }
        )
        with self.assertRaisesRegex(ValueError, "import omitted"):
            stopping._lean_subset({}, data)

    def test_subset_comparison_never_qualifies_the_whole_library(self):
        data = BytesData(
            {
                "feedback": {
                    "lean/IPFSLogic/USCode/TrailingCondition.lean": b"import IPFSLogic.Core\n",
                    "lean/IPFSLogic/Core.lean": b"namespace IPFSLogic.Core\nend IPFSLogic.Core\n",
                }
            }
        )
        result = stopping._lean_subset({}, data)
        self.assertTrue(result["local_import_closure"])
        self.assertFalse(result["compared_to_library26"])
        self.assertFalse(result["whole_library_qualified"])


@unittest.skipUnless(
    os.environ.get("AUTOFORMALIZATION_EXCHANGE_ARCHIVES"), "explicit local pinned archives required"
)
class SelectedArchiveTests(unittest.TestCase):
    def test_selected_four_pilots_offline(self):
        table = exchange.catalog.load()
        pins = exchange.resolve(exchange.av.parse(exchange.DEFAULT.read_bytes()), table["releases"])
        roles = {k: pins[k] for k in (*stopping.ROLES, "lean26")}
        data, _ = exchange.bundle._open(
            table, roles, os.environ["AUTOFORMALIZATION_EXCHANGE_ARCHIVES"], False
        )
        result = stopping.check(roles, data)
        self.assertEqual(result["roles"], 4)
        self.assertEqual(result["feedback"]["cache_parts"], 3)
        self.assertEqual(result["stopping"]["parameter_count"], 20230)
        self.assertFalse(result["model_loaded"])
        self.assertFalse(result["legal_authority"])


if __name__ == "__main__":
    unittest.main()
