"""Offline controls for publication identity, native logs and historical proof caches."""

import os
import subprocess
import sys
import tempfile
import unittest
from copy import deepcopy
from pathlib import Path
from unittest.mock import patch

from scripts import autoformalization_exchange as exchange
from scripts import autoformalization_library as library
from scripts import autoformalization_witnesses as witnesses

av = exchange.av


class ExchangeTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.selection = av.parse(exchange.DEFAULT.read_bytes())
        cls.table = exchange.catalog.load()
        cls.roles = exchange.resolve(cls.selection, cls.table["releases"])
        cls.sources = av.parse(library.SOURCES.read_bytes())

    def test_profile_preview_keeps_physical_and_logical_totals_separate(self):
        with patch.object(exchange.catalog, "fetch_many", side_effect=AssertionError):
            r = exchange.recover(self.selection, self.table)
            with self.assertRaisesRegex(ValueError, "recovery directory"):
                exchange.recover(self.selection, self.table, download=True)
        self.assertEqual([len(r["roles"]), r["files"], r["bytes"]], [18, 3611, 442246000])
        self.assertEqual([r["distinct_files"], r["distinct_bytes"]], [1524, 267025186])
        for k in ("packed1", "packed2"):
            self.assertEqual(r["roles"][k]["files"], 2)
        for k in (
            "training_authorized",
            "model_loaded",
            "heldout_evaluated",
            "formalized",
            "legal_authority",
            "semantic_acceptance",
            "lean_executed",
            "full_profile_parity",
            "files_checked",
            "checkout_fixture_checked",
        ):
            self.assertIs(r[k], False)
        self.assertNotIn("checks", r)
        self.assertNotIn("lean23", r["roles"])

    def test_reject_mispaired_controls_before_io(self):
        for edit in (
            lambda s: s.update(schema="autoformalization-bundle/v1"),
            lambda s: s.update(source="0" * 40),
            lambda s: s.update(manifest="b" * 64),
            lambda s: s["roles"].pop("inventory"),
            lambda s: s["roles"]["packed2"].update(s["roles"]["packed1"]),
            lambda s: s["roles"]["judgment1"].update(s["roles"]["packed1"]),
            lambda s: s["roles"]["feedbackmodel"].update(receipt="0" * 64),
            lambda s: s["roles"]["lean24"].update(index="a" * 64),
            lambda s: s["roles"]["ancestor"].update(index="a" * 64),
            lambda s: s["roles"]["split"].update(revision="9" * 40),
            lambda s: s["predecessor"].update(s["roles"]["lean24"]),
        ):
            s = deepcopy(self.selection)
            edit(s)
            with (
                self.subTest(edit=edit),
                patch.object(exchange.catalog, "fetch_many", side_effect=AssertionError),
                self.assertRaises(ValueError),
            ):
                exchange.recover(s, self.table, ".", download=True)

    def test_no_network_fallback_or_overwrite(self):
        with tempfile.TemporaryDirectory() as tmp:
            target = Path(tmp) / "output.json"
            cli = [sys.executable, "-BIS", exchange.__file__, "--out", str(target)]
            opts = dict(capture_output=True, cwd=tmp, env={"HOME": tmp}, timeout=30)
            subprocess.run(cli, **opts, check=True)
            raw = target.read_bytes()
            self.assertEqual(subprocess.run(cli, **opts).returncode, 1)
            self.assertEqual(raw, target.read_bytes())
            with patch.object(exchange.catalog, "build_opener", side_effect=AssertionError):
                with self.assertRaisesRegex(ValueError, "incomplete release"):
                    exchange.recover(self.selection, self.table, Path(tmp) / "empty")

    def test_git_sources_exact_delta_and_separate_fixture(self):
        groups = library.sources(self.sources, self.roles, self.table["releases"])
        self.assertEqual([len(groups[k]) for k in ("24", "25", "26")], [456, 487, 502])
        self.assertNotIn(library.FIXTURE, groups["26"])
        self.assertNotIn(".gitignore", groups["26"])
        self.assertEqual(len(self.sources["changed"]), 6)
        self.assertEqual(len(self.sources["added"]), 15)

    def test_report_cannot_change_a_validated_release_or_checkout(self):
        pin = self.roles["packed2"]
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp).resolve()
            release = root / pin["repo_type"] / pin["repo_id"] / pin["revision"] / pin["prefix"]
            release.mkdir(parents=True)
            for directory, source, dest in (
                (root, None, release / "extra"),
                (None, root, root / "report"),
            ):
                with self.assertRaisesRegex(ValueError, "overlaps"):
                    exchange.recover(
                        self.selection, self.table, directory, datasets_source=source, out=dest
                    )
                self.assertFalse(dest.exists())

    def test_changed_git_tree_or_missing_path_diff_is_refused(self):
        for edit in (
            lambda s: s["libraries"]["26"].update(tree="a" * 40),
            lambda s: s["libraries"]["25"].update(sha256="b" * 64),
            lambda s: s["libraries"]["24"]["source"].update(lift_coding="f" * 40),
            lambda s: s["added"].pop(),
            lambda s: s["changed"].reverse(),
            lambda s: s["external_fixture"]["identity"].__setitem__(0, 0),
            lambda s: s.update(paragraphs_sha256="a" * 64),
        ):
            m = deepcopy(self.sources)
            edit(m)
            with self.subTest(edit=edit), self.assertRaises(ValueError):
                library.sources(m, self.roles, self.table["releases"])

    def test_blob_reassembly_rejects_duplicates_unused_bytes_and_misbound_modules(self):
        obj = dict(name="A.olean", bytes=1, sha256=av.sha(b"x"))

        def assemble(seq, blob=b"x", source="A.lean"):
            return library._objects({"cache/group0.bin.gz": seq}, [source], lambda path: blob)

        self.assertEqual(assemble([obj]), {"A.olean": obj["sha256"]})
        for rows, body, name in (
            ([obj], b"y", "A.lean"),
            ([obj], b"xy", "A.lean"),
            ([obj, obj], b"xx", "A.lean"),
            ([dict(obj, bytes=True)], b"x", "A.lean"),
            ([dict(obj, bytes=2)], b"x", "A.lean"),
            ([obj], b"x", "B.lean"),
        ):
            with self.subTest(rows=rows), self.assertRaises(ValueError):
                assemble(rows, body, name)

    def test_axiom_check_is_ordered_complete_and_exact(self):
        source = b"#print axioms One\n#print axioms Two\n"
        names = ["One", "Two"]
        out = "".join(f"'{name}' does not depend on any axioms\n" for name in names)
        row = dict(
            inputs={"Axioms.lean": av.sha(source)},
            products={},
            observation=dict(command=["lean", "-j1", "Axioms.lean"], stdout=out),
        )

        def check(r, expected):
            library._axioms(r, "Axioms.lean", source, {}, expected)

        check(row, names)
        for edit in (
            lambda r: r["observation"].update(stdout=out.replace("Two", "One")),
            lambda r: r["observation"].update(stdout=out + "unexpected\n"),
            lambda r: r["observation"].update(stdout="'One' depends on axioms: [sorryAx]\n"),
            lambda r: r["observation"]["command"].pop(),
            lambda r: r["inputs"].update(other="0" * 64),
            lambda r: r.update(products={"One.olean": "0" * 64}),
        ):
            changed = deepcopy(row)
            edit(changed)
            with self.assertRaises(ValueError):
                check(changed, names)
        with self.assertRaises(ValueError):
            check(row, names[::-1])
        with self.assertRaises(ValueError):
            library._queries(source + source)

    def test_nonempty_bytecode_alone_cannot_identify_a_lean_tree(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp) / library.PACKAGE
            root.mkdir(parents=True)
            (root / "lakefile.toml").write_text("different")
            groups = library.sources(self.sources, self.roles, self.table["releases"])
            with self.assertRaisesRegex(ValueError, "selected IPFSLogic"):
                library.checkout(tmp, groups, self.sources)

    def test_marker_inversion_keeps_open_rows(self):
        self.assertEqual(
            witnesses._inverse(b"MC1\t(1) \tA\tmay\tact\tor\twait"), b"(1) A may act or wait."
        )
        for token in (b"open/structure", b"open/quotationOrIdiom"):
            self.assertEqual(witnesses._inverse(token), b"open/invalidTerm")
        for token in (b"MC1", b"MC1\t1\t2\t3\t4\t5", b"open", b"open/structure\tdata"):
            with self.assertRaises(ValueError):
                witnesses._inverse(token)

    def test_transitive_witness_imports_are_not_flattened_to_direct_dependencies(self):
        sources = {
            "Tool.lean": b"import IPFSLogic.First\nimport IPFSLogic.Other\n",
            "IPFSLogic/First.lean": b"import IPFSLogic.Inner.Core\n",
            "IPFSLogic/Other.lean": b"import IPFSLogic.Inner.Core\n",
            "IPFSLogic/Inner/Core.lean": b"",
        }
        self.assertEqual(
            witnesses._dependencies("Tool.lean", sources.__getitem__),
            {"IPFSLogic/First.olean", "IPFSLogic/Other.olean", "IPFSLogic/Inner/Core.olean"},
        )
        sources["Tool.lean"] = b"import IPFSLogic.First IPFSLogic.Other\n"
        with self.assertRaises(ValueError):
            witnesses._dependencies("Tool.lean", sources.__getitem__)


@unittest.skipUnless(
    os.environ.get("AUTOFORMALIZATION_EXCHANGE_ARCHIVES"),
    "optional local recovery directory required",
)
class NativeHistoryTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        table = exchange.catalog.load()
        selection = av.parse(exchange.DEFAULT.read_bytes())
        pins = exchange.resolve(selection, table["releases"])
        cls.inventory = library.sources(
            av.parse(library.SOURCES.read_bytes()), pins, table["releases"]
        )
        root = os.environ["AUTOFORMALIZATION_EXCHANGE_ARCHIVES"]
        cls.data, _ = exchange.bundle._open(
            table, {k: pins[k] for k in ("lean26", "inventory")}, root, False
        )
        cls.meta = cls.data.document("lean26", "index.json")
        cls.tape = cls.data.document("lean26", library.OBSERVATIONS)
        cls.bindings = cls.data.document("lean26", library.BINDINGS)

    def test_process_cleanup_and_output_pin(self):
        row = self.tape["build"]["reports"][0]
        library._clean(row)
        for edit in (
            lambda r: r.update(exit=False),
            lambda r: r["observation"].update(returncode=False),
            lambda r: r["observation"].update(output_truncated=True),
            lambda r: r["observation"].update(stderr="warning"),
            lambda r: r["observation"].update(stdout="mismatched"),
            lambda r: r["observation"]["native_lifecycle"].update(remaining_group_members=[123]),
            lambda r: r["observation"]["resource_observation"].update(observed_trigger="timeout"),
        ):
            r = deepcopy(row)
            edit(r)
            with self.assertRaises(ValueError):
                library._clean(r)

    def test_receipt_omission_duplicate_or_mismatched_toolchain(self):
        order = self.bindings["config"]["order"]
        library._jobs(self.meta, self.tape, order)
        for edit in (
            lambda r: r["audit"].update(external_calls=True),
            lambda r: r["examples"].update(workspace_empty=False),
            lambda r: r["build"]["reports"].pop(),
            lambda r: r["build"]["reports"][0].update(receipt=r["build"]["reports"][1]["receipt"]),
            lambda r: r["fixtures"].update(elf={}),
            lambda r: r["parity"].update(ids=r["fixtures"]["ids"]),
        ):
            tape = deepcopy(self.tape)
            edit(tape)
            with self.assertRaises(ValueError):
                library._jobs(self.meta, tape, order)

    def test_path_aliases_do_not_grant_credit_to_withheld_proofs(self):
        rows = self.data.rows("inventory", "paths.json.gz")

        def check(values):
            return library._history(values, self.inventory["25"], self.data.members["inventory"])

        report = check(rows)
        self.assertEqual(
            [
                report["historical_paths"],
                report["historical_objects"],
                report["withheld_paths"],
                report["withheld_objects"],
            ],
            [700, 43, 6, 2],
        )
        for role in ("withheld", "library", "historical"):
            reduced = rows.copy()
            reduced.remove(next(r for r in rows if r["role"] == role))
            with self.assertRaises(ValueError):
                check(reduced)
        with self.assertRaises(ValueError):
            check(rows + [rows[0]])
        modified = deepcopy(rows)
        next(r for r in modified if r["role"] == "withheld")["role"] = "historical"
        with self.assertRaises(ValueError):
            check(modified)
