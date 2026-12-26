"""Offline regression tests for release pins, exact source coverage and study lineage."""

import gzip
import json
import subprocess
import sys
import tempfile
import unittest
from copy import deepcopy
from pathlib import Path
from unittest.mock import patch

from scripts import autoformalization_bundle as bundle

av = bundle.av


class BundleTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.table = bundle.catalog.load()
        cls.selection = av.parse(bundle.DEFAULT.read_bytes())
        cls.manifest = av.parse(bundle.SOURCES.read_bytes())
        cls.roles = bundle.resolve(cls.selection, cls.table["releases"])

    def test_preview_counts_copies_and_requires_no_payloads(self):
        with patch.object(bundle.catalog, "fetch_many", side_effect=AssertionError):
            report = bundle.recover(self.selection, self.table)
            with self.assertRaises(ValueError):
                bundle.recover(self.selection, self.table, download=True)
        self.assertEqual(
            (len(report["roles"]), report["files"], report["bytes"]), (14, 5315, 577760940)
        )
        self.assertEqual((report["distinct_files"], report["distinct_bytes"]), (1721, 309355819))
        self.assertNotIn("checks", report)
        self.assertNotIn("lean19", report["roles"])
        self.assertNotIn("lean25", report["roles"])
        for field in (
            "files_checked",
            "legal_authority",
            "semantic_acceptance",
            "model_loaded",
            "training_authorized",
            "lean_executed",
            "heldout_evaluated",
            "formalized",
        ):
            self.assertIs(report[field], False)

    def test_isolated_cli_leaves_an_existing_report_alone(self):
        with tempfile.TemporaryDirectory() as tmp:
            destination = Path(tmp) / "preview.json"
            command = [sys.executable, "-BIS", bundle.__file__, "--out", str(destination)]
            options = dict(cwd=tmp, env={"HOME": tmp}, capture_output=True, timeout=30)
            first = subprocess.run(command, check=True, **options)
            self.assertFalse(first.stdout or first.stderr)
            original = destination.read_bytes()
            self.assertFalse(av.parse(original)["files_checked"])
            retry = subprocess.run(command, **options)
            self.assertNotEqual(retry.returncode, 0)
            self.assertEqual(original, destination.read_bytes())

    def test_preflight_refuses_changed_series_anchor_edition_and_pin_before_io(self):
        for edit in (
            lambda s: s["roles"].pop("tape"),
            lambda s: s.update(manifest="a" * 64),
            lambda s: s["predecessor"].update(index="0" * 64),
            lambda s: s["roles"]["policy"].update(s["roles"]["grammar"]),
            lambda s: s["roles"]["grammar"].update(receipt="b" * 64),
            lambda s: s["roles"]["proofs"].update(revision="a" * 40),
        ):
            selection = deepcopy(self.selection)
            edit(selection)
            with (
                tempfile.TemporaryDirectory() as tmp,
                patch.object(bundle.catalog, "fetch_many", side_effect=AssertionError),
                self.assertRaises(ValueError),
            ):
                bundle.recover(selection, self.table, tmp, download=True)

    def test_empty_or_dirty_destination_cannot_be_a_complete_archive(self):
        with (
            tempfile.TemporaryDirectory() as tmp,
            patch.object(bundle.catalog, "build_opener", side_effect=AssertionError),
        ):
            root = Path(tmp) / "missing"
            with self.assertRaisesRegex(ValueError, "incomplete release"):
                bundle.recover(self.selection, self.table, root)
            self.assertFalse(root.exists())
            role = self.roles["lean24"]
            folder = root / role["repo_type"] / role["repo_id"] / role["revision"] / role["prefix"]
            (folder / "requests").mkdir(parents=True)
            orphan = folder / "requests/tmp-leftover"
            orphan.touch()
            with self.assertRaisesRegex(ValueError, "unlisted member"):
                bundle.recover(self.selection, self.table, root, download=True)
            self.assertTrue(orphan.exists())
            orphan.unlink()
            (folder / "requests").rmdir()
            (folder / "requests").symlink_to(root, target_is_directory=True)
            with self.assertRaisesRegex(ValueError, "redirected member"):
                bundle.recover(self.selection, self.table, root, download=True)

    def test_six_distinct_library_inventories_and_checked_delta(self):
        m = deepcopy(self.manifest)
        inventories = bundle._source_sets(m, self.roles, self.table["releases"])
        self.assertEqual([len(x) for x in inventories.values()], [382, 398, 411, 437, 456, 487])
        self.assertNotIn("RuleChecks.lean", inventories["24"])
        p = "IPFSLogic/Constitution/Transcription.lean"
        self.assertIn(p, inventories["25"])
        self.assertNotIn(p, inventories["24"])
        m["changes_from_24"][p][1] = "b" * 64
        with self.assertRaisesRegex(ValueError, "wrong source set"):
            bundle._source_sets(m, self.roles, self.table["releases"])
        m["changes_from_24"]["Tools/../bad.lean"] = m["changes_from_24"].pop(p)
        with self.assertRaisesRegex(ValueError, "invalid 0.25"):
            bundle._source_sets(m, self.roles, self.table["releases"])

    def test_supervision_identifies_proof_revision_and_manifest(self):
        for key in ("manifest_sha256", "revision", "repo_type", "repo_id"):
            record = {
                k: self.roles["proofs"][k]
                for k in ("repo_type", "repo_id", "revision", "manifest_sha256")
            }
            record[key] = "different"
            headers = dict(proofs={}, policy=dict(supervision=record), readout={})
            with self.assertRaisesRegex(ValueError, "proof release"):
                bundle._constitution(self.roles, headers, None)

    def test_compressed_payload_must_match_expanded_identity_and_usage(self):
        usage = b"Read only"
        plain = b"payload"
        stored = gzip.compress(plain, mtime=0)

        def description(name, raw, body):
            return dict(
                path=name,
                bytes=len(body),
                sha256=av.sha(body),
                stored_bytes=len(raw),
                stored_sha256=av.sha(raw),
            )

        with tempfile.TemporaryDirectory() as tmp:
            folder = Path(tmp)
            (folder / "USAGE.md").write_bytes(usage)
            (folder / "data.gz").write_bytes(stored)
            meta = dict(
                schema=bundle.SCHEMAS["grammar"],
                files={"data.gz": description("data.gz", stored, plain)},
                documentation=description("USAGE.md", usage, usage),
            )

            def check():
                raw = av.encode(meta)
                (folder / "index.json").write_bytes(raw)
                members = [
                    [p.name, p.stat().st_size, av.sha(p.read_bytes())] for p in folder.iterdir()
                ]
                data = bundle.cohort.Contents(
                    {"a": {"files": members}}, {"grammar": {"name": "a"}}, {"grammar": folder}
                )
                return bundle._payloads(data, "grammar", {"index": av.sha(raw)})

            self.assertEqual(check(), meta)
            meta["files"]["data.gz"]["sha256"] = av.sha(stored)
            with self.assertRaisesRegex(ValueError, "inner member"):
                check()
            del meta["files"]["data.gz"]
            with self.assertRaisesRegex(ValueError, "inner inventory"):
                check()


class ConstitutionTests(unittest.TestCase):
    def test_shared_wording_or_target_is_transitive_across_paragraphs(self):
        rows = [
            dict(paragraph="a", wording="same", wire="1"),
            dict(paragraph="b", wording="same", wire="2"),
            dict(paragraph="c", wording="other", wire="2"),
            dict(paragraph="d", wording="apart", wire="3"),
        ]
        components = bundle._components(rows)
        self.assertEqual(components, bundle._components(list(reversed(rows))))
        self.assertEqual(components["a"], components["b"])
        self.assertEqual(components["b"], components["c"])
        self.assertNotEqual(components["a"], components["d"])
        self.assertEqual(components["a"][1], av.sha(b"CR1/v1\0a\0b\0c"))

    def test_lossless_intervals_reject_missing_or_repeated_readings_and_gaps(self):
        rows, text, readings = [], [], []
        for p in range(139):
            n = 2 if p < 112 else 1
            body = b"ab"[:n]
            digest = av.sha(body)
            text.extend([digest.encode(), body])
            for i, token in enumerate(body.decode()):
                count = 2 if len(rows) < 159 else 1
                rules = [f"rule\t{p}\t{i}\t{j}" for j in range(count)]
                paragraph = f"p{p}"
                row = dict(
                    paragraph=paragraph,
                    begin=i,
                    end=i + 1,
                    body=digest,
                    wording=token,
                    rank=len(rows) + 1,
                    rules=count,
                    wire="\n".join(rules),
                    issues=["test"],
                    division="part",
                    utility=[],
                )
                rows.append(row)
                for j, rule in enumerate(rules, 1):
                    readings.append(
                        f"CR1\t{paragraph}\t{digest}\t{i}\t{i + 1}\t{j}\ttest\t{rule}\t{token}"
                    )
        allocation = dict(rows=rows, paragraphs=bundle._components(rows))
        ledger = "\0".join(readings).encode()
        paragraphs = b"\0".join(text)
        coverage, lessons, positions = bundle._intervals(allocation, paragraphs, ledger)
        self.assertEqual(
            (coverage["paragraphs"], coverage["intervals"], len(positions)), (139, 251, 410)
        )
        self.assertEqual(sum(map(len, lessons.values())), 251)
        for bad in (ledger[:-1], ledger + b"\0" + readings[-1].encode()):
            with self.assertRaises(ValueError):
                bundle._intervals(allocation, paragraphs, bad)
        for change in ({"rank": True}, {"begin": 1}, {"end": 2}, {"rules": 1}):
            wrong = deepcopy(allocation)
            wrong["rows"][0].update(change)
            with self.assertRaises(ValueError):
                bundle._intervals(wrong, paragraphs, ledger)
        allocation["paragraphs"]["p0"][1] = "c" * 64
        with self.assertRaisesRegex(ValueError, "paragraph split"):
            bundle._intervals(allocation, paragraphs, ledger)

    def test_certificates_preserve_lesson_indices_and_refuse_duplicate_or_missing_keys(self):
        lookup = [("internal", 0, 0), ("fit", 12, 1)]
        first = b"0\tG\t0\tU\tU\t-\n"
        second = b"1\tC\t1\tU\tX\t-\n1\tG\t0\tY\tY\tT\n"
        certificates = bundle._certificates([first, second], lookup)
        self.assertEqual(
            certificates["fit"], [[12, 1, "G", 0, "Y", "Y", "T"], [12, 1, "C", 1, "U", "X", "-"]]
        )
        self.assertEqual(certificates["internal"], [[0, 0, "G", 0, "U", "U", "-"]])
        for invalid in ([first], [first, first, second], [first.replace(b"0", b"-1"), second]):
            with self.assertRaises(ValueError):
                bundle._certificates(invalid, lookup)

    def test_transcription_counts_escaped_utf8_and_repeated_bodies(self):
        paragraph = 'a "quotation"\u00a0'.encode()
        digest = av.sha(paragraph)
        line = (
            '  ⟨⟨.preamble,none,1⟩,"'
            + digest
            + '",\n    w '
            + json.dumps(paragraph.decode())
            + "⟩,\n"
        )
        source = line * 139
        self.assertEqual(
            bundle._transcription(source), b"\0".join([digest.encode(), paragraph] * 139)
        )
        for invalid in (source[: -len(line)], source.replace("quotation", "shorter", 1)):
            with self.assertRaises(ValueError):
                bundle._transcription(invalid)


class EvidenceTests(unittest.TestCase):
    def test_numeric_and_source_receipts_must_join_both_programs_and_proof_accounting(self):
        source = "a" * 40
        files = {
            "20/fit-features.py.txt": {"sha256": "features"},
            "20/fit-program.py.txt": {"sha256": "train"},
            "20/frozen-program.py.txt": {"sha256": "evaluate"},
            "panels/fit/accounting.json.gz": {"sha256": "fit"},
            "panels/develop/accounting.json.gz": {"sha256": "dev"},
        }
        model = dict(files=files, receipts={"20/frozen": ["frozen-id"]})
        evidence = dict(fit="fit", develop="dev")
        plan = dict(source=source, code="train", components=dict(features="features"))
        replay = dict(source=source, code="evaluate", evidence=evidence)
        numeric = dict(
            head=source,
            fit="fit-id",
            wide="frozen-id",
            training_execution=False,
            weights_modified=False,
            admitted=False,
            formalized=False,
            heldout_source=False,
            legal_authority=False,
            proof_authority=False,
            reserve_scored=False,
            semantic_acceptance=False,
        )
        args = [dict(head=source), dict(head=source, proof=evidence), plan, replay, numeric]

        def check(records):
            bundle._programs(model, "grammar", "20/", *records, "fit-id")

        check(args)
        for i, key in (
            (0, "head"),
            (1, "proof"),
            (2, "code"),
            (3, "code"),
            (2, "source"),
            (4, "wide"),
            (4, "fit"),
            (4, "training_execution"),
            (4, "head"),
        ):
            bad = deepcopy(args)
            bad[i][key] = "different"
            with self.subTest(i=i, key=key), self.assertRaises(ValueError):
                check(bad)
        args[2]["components"]["features"] = "other"
        with self.assertRaisesRegex(ValueError, "features"):
            check(args)

    def test_training_only_scale_threshold_excludes_abstentions_and_links_prior_job(self):
        from unittest.mock import Mock

        starts = [
            [dict(initial=str(seed)), {}, dict(history=[dict(both=95, abstain=3)])]
            for seed in range(3)
        ]
        data = Mock()
        basis = dict(misses=6, decision="fit_exceeds_one_percent", previous="v21-id")
        cases = {
            "20/train.json.gz": dict(programs=deepcopy(starts)),
            "21/train.json.gz": dict(programs=starts),
            "22/fit-plan.json": dict(scale_basis=basis),
        }
        data.document.side_effect = lambda role, path: cases[path]
        model = {"receipts": {"21/train": ["v21-id"]}}
        self.assertEqual(bundle._scale(model, data, 100), basis)
        with self.assertRaisesRegex(ValueError, "scale evidence"):
            bundle._scale({"receipts": {"21/train": ["older-id"]}}, data, 100)
        for group in starts:
            group[2]["history"][0]["abstain"] = 4
        with self.assertRaisesRegex(ValueError, "insufficient historical"):
            bundle._scale(model, data, 100)
        starts[0][0]["initial"] = "different"
        with self.assertRaisesRegex(ValueError, "initialization"):
            bundle._scale(model, data, 100)

    def test_checkpoint_bytes_and_flags_are_type_strict(self):
        checkpoint = dict(sha256="abc", bytes=1)
        model = dict(files={"checkpoint": checkpoint})
        bundle._check_file(model, "checkpoint", checkpoint)
        for bad in (dict(checkpoint, sha256="other"), dict(checkpoint, bytes=True)):
            with self.assertRaisesRegex(ValueError, "checkpoint"):
                bundle._check_file(model, "checkpoint", bad)
        for bad in (0, True, None):
            with self.assertRaisesRegex(ValueError, "authority"):
                bundle._false({"authority": bad}, "authority")

    def test_same_basename_is_insufficient_for_the_historical_source_match(self):
        files = {
            "IPFSLogic/USCode/Surface.lean": dict(sha256="a"),
            "IPFSLogic/Other.lean": dict(sha256="b"),
            "IPFSLogic/USCode/New.lean": dict(sha256="c"),
            "Tools/Other.lean": dict(sha256="d"),
        }
        library = dict(
            files={
                "IPFSLogic/Other.lean": dict(sha256="b"),
                "IPFSLogic/USCode/Surface.lean": dict(sha256="changed"),
            }
        )
        self.assertEqual(
            bundle._differences(dict(files=files), library),
            dict(
                identical=1,
                changed=["IPFSLogic/USCode/Surface.lean"],
                absent=["IPFSLogic/USCode/New.lean"],
            ),
        )
