"""Offline occurrence checks for local commitments, output custody and accounting."""

import gzip
import os
import subprocess
import sys
import tempfile
import unittest
import zlib
from copy import deepcopy
from pathlib import Path
from unittest.mock import patch

from scripts import autoformalization_occurrences as oc

av = oc.av


class PrivateTests(unittest.TestCase):
    def setUp(self):
        temporary = tempfile.TemporaryDirectory()
        self.addCleanup(temporary.cleanup)
        self.root = Path(temporary.name).resolve()


class SelectionTests(PrivateTests):
    @classmethod
    def setUpClass(cls):
        cls.plan = av.parse(oc.DEFAULT.read_bytes())
        cls.table = oc.catalog.load()
        cls.roles = oc.resolve(cls.plan, cls.table["releases"])

    def test_standalone_preview_needs_no_network_or_archives(self):
        with patch.object(oc.catalog, "fetch_many", side_effect=AssertionError):
            receipt = oc.recover(self.plan, self.table)
        result = subprocess.run(
            [sys.executable, "-BIS", str(Path(oc.__file__).resolve())],
            capture_output=True,
            check=True,
            cwd=self.root,
        )
        self.assertEqual(av.parse(result.stdout), receipt)
        self.assertEqual(set(receipt["roles"]), {"ap", "lw", "xml"})
        self.assertEqual((receipt["files"], receipt["bytes"]), (320, 174085657))
        self.assertEqual((receipt["distinct_files"], receipt["distinct_bytes"]), (311, 161094838))
        self.assertEqual(receipt["selection"], oc.SELECTION_SHA256)
        self.assertEqual(receipt["coverage_selection"], oc.COVERAGE_SHA256)
        self.assertNotIn("checks", receipt)
        for k in (
            "files_checked",
            "heldout_evaluated",
            "lean_executed",
            "legal_authority",
            "training_authorized",
            "model_loaded",
            "formalized",
            "semantic_acceptance",
            "source_origin_authenticated",
            "xml_file_byte_offsets",
        ):
            self.assertIs(receipt[k], False)

    def test_preview_refuses_to_replace_output(self):
        path = self.root / "receipt.json"
        oc.main(["--out", str(path)])
        before = path.read_bytes()
        with self.assertRaises(SystemExit), patch.object(sys, "stderr"):
            oc.main(["--out", str(path)])
        self.assertEqual(before, path.read_bytes())

    def test_selection_binds_house_coverage_and_all_receipts(self):
        for field in ("source", "manifest", "house", "roles", "scope"):
            changed = dict(self.plan, **{field: None})
            with self.subTest(field=field), self.assertRaises(ValueError):
                oc.resolve(changed, self.table["releases"])
        foreign = self.root / "coverage.json"
        foreign.write_bytes(av.encode(self.plan))
        with patch.object(oc.coverage, "DEFAULT", foreign), self.assertRaises(ValueError):
            oc.resolve(self.plan, self.table["releases"])
        for name in (v["name"] for v in self.roles.values()):
            entries = self.table["releases"].copy()
            entries[name] = dict(entries[name], receipt_sha256="1" * 64)
            with self.subTest(name=name), self.assertRaises(ValueError):
                oc.resolve(self.plan, entries)

    def test_lost_inputs_never_trigger_download(self):
        fake = self.root / "bad"
        fake.write_bytes(b"wrong")
        args = {"directory": self.root, "house_zip": fake, "views": fake}
        with (
            patch.object(oc.bundle, "_open", side_effect=AssertionError),
            patch.object(oc.unicodedata, "unidata_version", oc.UNICODE),
        ):
            for supplied in ({}, args, {**args, "house_zip": None}, {**args, "views": None}):
                with self.subTest(supplied=supplied), self.assertRaises(ValueError):
                    oc.recover(self.plan, self.table, download=True, **supplied)
            with patch.object(oc, "_archive", return_value=fake), self.assertRaises(zlib.error):
                oc.recover(self.plan, self.table, download=True, **args)
            with (
                patch.object(oc.unicodedata, "unidata_version", "0"),
                self.assertRaisesRegex(ValueError, "requires Unicode"),
            ):
                oc.recover(self.plan, self.table, download=True, **args)

    def test_immutable_external_archive_requires_exact_bytes_and_plain_paths(self):
        archive = self.root / "zip"
        archive.write_bytes(b"x")
        pin = {"bytes": 1, "sha256": av.sha(b"x")}
        self.assertEqual(oc._archive(archive, pin), archive)
        alias = self.root / "alias"
        alias.symlink_to(archive)
        with self.assertRaises(ValueError):
            oc._archive(alias, pin)
        for body in (b"", b"y", b"xx"):
            archive.write_bytes(body)
            with self.assertRaises(ValueError):
                oc._archive(archive, pin)

    def test_output_paths_must_be_new_private_and_disjoint(self):
        path = self.root / "files"
        inp = self.root / "views"
        inp.touch()
        public = self.root / "open"
        public.mkdir()
        public.chmod(0o755)
        alias = self.root / "alias"
        alias.symlink_to(path)
        checks = [(inp, None), (path, path), (alias, None), (public / path.name, None), (path, inp)]
        role = self.roles["xml"]
        selected = (
            self.root / role["repo_type"] / role["repo_id"] / role["revision"] / role["prefix"]
        )
        selected.mkdir(parents=True)
        checks.extend([(selected / "x", None), (None, selected / "x")])
        for folder, out in checks:
            with self.subTest(folder=folder, out=out), self.assertRaises(ValueError):
                oc._output(self.root, folder, out, self.roles, inp, None)
        self.assertEqual(oc._output(self.root, path, None, self.roles, inp, None), path)

    def report(self):
        path = oc.DEFAULT.with_name("autoformalization-occurrences-report.json")
        body = path.read_bytes()
        self.assertEqual(
            av.sha(body), "9ee7242c93c50691643c422664864b3fcd8f8f42d2d962470ac08b01a81d656b"
        )
        return av.parse(body)

    def test_real_receipt_accounts_for_every_view_including_ambiguity(self):
        doc = self.report()
        self.assertEqual(doc["selection"], oc.SELECTION_SHA256)
        self.assertEqual(doc["roles"], self.roles)
        self.assertTrue(doc["files_checked"])
        c = doc["checks"]
        oc._totals(c, self.plan["source"], "portable", c["coverage_ledger"])
        self.assertEqual(c["schema"], "us-code-provenance-join/v2")
        self.assertEqual(
            c["unambiguous_records"] + c["ambiguous_records"] + c["unresolved_records"], 62931
        )
        self.assertEqual(
            (c["unambiguous_views"], c["ambiguous_views"], c["unresolved_views"]), (540968, 597, 0)
        )
        self.assertEqual(c["counts"]["sites_without_records"], 2778)
        self.assertEqual(
            c["unambiguous_view_target_modes"],
            dict(exact_contiguous=177202, nonspace_support=362929, unicode_support=837),
        )
        self.assertEqual(
            c["previous"]["unambiguous_view_target_modes"]["unicode_projection_only"], 27021
        )
        self.assertEqual(sum(c["unicode_trace"]["previously_projection_only"].values()), 27021)
        self.assertFalse(c["unicode_trace"]["refusal_counts"])
        self.assertEqual(sum(c["view_target_modes"].values()), 543189)
        for label, n in (("T", 187099), ("U", 354394), ("X", 72)):
            k = c["by_ap1_kind"][label]
            self.assertEqual(sum(k["unambiguous"].values()) + k["ambiguous"] + k["unresolved"], n)
        self.assertIs(c["includes_holdout"], True)
        self.assertIs(c["parsed_section_text_offsets"], True)
        for flag in (
            "xml_file_byte_offsets",
            "legal_authority",
            "heldout_evaluated",
            "semantic_acceptance",
            "training_authorized",
            "source_origin_authenticated",
            "unicode_relation_invertibility_proved",
            "ap1_terms_regenerated",
            "raw_source_wording_output",
        ):
            self.assertIs(c[flag], False)

    def test_all_gaps_and_candidate_multiplicities_remain_visible(self):
        doc = self.report()
        c = doc["checks"]
        contexts = c["site_contexts"]
        self.assertEqual(sum(sum(bucket.values()) for bucket in contexts.values()), 65709)
        self.assertEqual(contexts["unmatched_no_status"], {"quoted_in_note": 212})
        self.assertEqual(contexts["unmatched_status"], {"other": 2564, "quoted_in_note": 2})
        groups = c["ambiguity"]
        self.assertEqual(sum(groups["by_partition"].values()), groups["groups"])
        self.assertNotIn("mixed", groups["by_partition"])
        self.assertEqual(groups["groups"], groups["isolated_equal_sides"])
        sizes = groups["by_site_count"]
        self.assertEqual(sum(int(k) * n for k, n in sizes.items()), c["ambiguous_records"])
        self.assertEqual(sum(int(k) ** 2 * n for k, n in sizes.items()), 527)
        self.assertEqual(c["unambiguous_views"] + groups["view_target_links"], 543189)
        self.assertEqual(c["unambiguous_views"] + groups["views"], 541565)

    def test_wrong_prior_or_traced_join_digest_and_denominator_are_rejected(self):
        c = self.report()["checks"]
        changed_keys = [
            ("ledgers", "views", "decoded_sha256"),
            ("ledgers", "targets", "decoded_sha256"),
            ("ledgers", "records", "decoded_sha256"),
            ("previous", "view_targets_decoded_sha256"),
            ("roles", "holdout"),
            ("views",),
            ("coverage_stream", "header_sha256"),
            ("coverage_selection",),
            ("coverage_ledger", "sha256"),
            ("counts", "record_target_pairs"),
            ("counts", "sites_without_records"),
            ("ambiguity", "view_target_links"),
            ("ambiguity", "isolated_equal_sides"),
            ("ambiguity", "by_partition", "holdout"),
            ("site_contexts", "unmatched_no_status", "quoted_in_note"),
            ("members_without_sections",),
            ("coverage_term_fingerprint_rows",),
        ]
        for keys in changed_keys:
            altered = deepcopy(c)
            value = altered
            for k in keys[:-1]:
                value = value[k]
            value[keys[-1]] = None
            with self.subTest(keys=keys), self.assertRaises(ValueError):
                oc._totals(altered, self.plan["source"], "portable", c["coverage_ledger"])
        with self.assertRaises(ValueError):
            oc._totals(c, self.plan["source"], "bound", c["coverage_ledger"])


class StreamTests(PrivateTests):
    def setUp(self):
        super().setUp()
        self.file = self.root / "views.gz"
        self.header = av.encode({"field": "authority", "allowed": False})
        self.full = self.header + (b"[1]\n" * 100)
        self.pin = dict(
            bytes=len(self.full),
            sha256=av.sha(self.full),
            header_sha256=av.sha(self.header),
            term_rows=0,
        )
        self.streams = patch.dict(oc.STREAMS, {"demo": self.pin}, clear=True)
        self.streams.start()
        self.addCleanup(self.streams.stop)

    def test_binds_decoded_lines_across_gzip_encodings_and_chunk_boundaries(self):
        for n in (1, 3, 11, 500):
            packed = gzip.compress(self.full, compresslevel=1 if n == 1 else 9, mtime=n)
            self.file.write_bytes(packed)
            with patch.object(oc, "CHUNK", n), patch.object(oc.join, "VIEWS_LIMIT", len(self.full)):
                self.assertEqual(
                    oc._stream(self.file),
                    ("demo", {"bytes": len(packed), "sha256": av.sha(packed)}),
                )

    def test_header_is_bound_even_if_body_pin_changes(self):
        body = self.full.replace(b"false", b"true ")
        self.pin.update(sha256=av.sha(body))
        self.file.write_bytes(gzip.compress(body))
        with self.assertRaises(ValueError):
            oc._stream(self.file)

    def test_rejects_tail_concatenation_corruption_and_omissions(self):
        packed = gzip.compress(self.full)
        for value in (
            packed[:-1],
            packed + b"\0",
            packed + gzip.compress(b""),
            packed[:-4] + b"ABCD",
            gzip.compress(self.full[:-1]),
            gzip.compress(self.full.replace(b"[1]", b"[2]")),
            gzip.compress(self.full + b"null\n"),
            gzip.compress(b"{}"),
            b"",
        ):
            self.file.write_bytes(value)
            with self.subTest(length=len(value)), self.assertRaises((zlib.error, ValueError)):
                oc._stream(self.file)

    def test_separate_compressed_expanded_and_header_limits(self):
        packed = gzip.compress(self.full)
        self.file.write_bytes(packed)
        for field, n in (
            ("VIEWS_LIMIT", len(packed) - 1),
            ("VIEWS_LIMIT", len(self.full) - 1),
            ("LINE_LIMIT", len(self.header) - 1),
        ):
            with self.subTest(n=n), patch.object(oc.join, field, n), self.assertRaises(ValueError):
                oc._stream(self.file)

    def test_changing_stream_rejected_during_hash(self):
        self.file.write_bytes(gzip.compress(self.full))
        identity = av._identity(self.file)
        with (
            patch.object(av, "_identity", side_effect=[identity, None]),
            self.assertRaises(ValueError),
        ):
            oc._stream(self.file)


class OutputTests(PrivateTests):
    def setUp(self):
        super().setUp()
        self.folder = self.root / "stage"
        self.folder.mkdir()
        self.dest = self.root / "result"
        self.receipt = {}
        for k in ("records", "targets", "view-targets"):
            name = k + ".jsonl.gz"
            path = self.folder / name
            path.write_bytes(gzip.compress(av.encode({"k": k})))
            self.receipt[k] = dict(oc.join._digest_file(path), member=name)

    def test_install_private_files_after_hash_check_and_refuse_replacement(self):
        oc._publish(self.folder, self.dest, self.receipt)
        self.assertEqual(self.dest.stat().st_mode & 0o777, 0o700)
        for p in self.folder.iterdir():
            self.assertEqual((self.dest / p.name).read_bytes(), p.read_bytes())
        with self.assertRaises(FileExistsError):
            oc._publish(self.folder, self.dest, self.receipt)

    def test_failed_link_cleans_up_only_installed_files(self):
        real_link = os.link
        paths = []

        def disk_error(source, target):
            if paths:
                raise OSError("simulated disk failure")
            paths.append(target)
            return real_link(source, target)

        with (
            patch.object(os, "link", side_effect=disk_error),
            self.assertRaisesRegex(OSError, "simulated disk failure"),
        ):
            oc._publish(self.folder, self.dest, self.receipt)
        self.assertEqual(len(paths), 1)
        self.assertFalse(self.dest.exists())
        self.assertEqual(len(list(self.folder.iterdir())), 3)

    def test_changes_wrong_file_set_and_redirection_leave_no_publication(self):
        path = self.folder / self.receipt["records"]["member"]
        other = self.folder / "extra"
        other.touch()

        def rejects():
            with self.assertRaises(ValueError):
                oc._publish(self.folder, self.dest, self.receipt)
            self.assertFalse(self.dest.exists())

        rejects()
        other.unlink()
        path.write_bytes(b"wrong")
        rejects()
        path.unlink()
        rejects()
        path.symlink_to(self.folder / "targets.jsonl.gz")
        rejects()


if __name__ == "__main__":
    unittest.main()
