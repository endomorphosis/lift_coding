"""Offline coverage checks, including rejection of omissions and altered coordinates."""

import gzip
import json
import subprocess
import sys
import tempfile
import unittest
from copy import deepcopy
from pathlib import Path
from unittest.mock import Mock, patch

from scripts import autoformalization_coverage as coverage

av = coverage.av


class ArchiveTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.selection = av.parse(coverage.DEFAULT.read_bytes())
        cls.table = coverage.catalog.load()
        cls.roles = coverage.resolve(cls.selection, cls.table["releases"])

    def test_public_preview_works_without_any_dependencies_or_network(self):
        with patch.object(coverage.catalog, "fetch_many", side_effect=AssertionError):
            report = coverage.recover(self.selection, self.table)
        result = subprocess.run(
            [sys.executable, "-BIS", str(Path(coverage.__file__).resolve())],
            capture_output=True,
            check=True,
            cwd=coverage.DEFAULT.parent,
        )
        self.assertEqual(av.parse(result.stdout), report)
        self.assertEqual(
            (len(report["roles"]), report["files"], report["bytes"]), (7, 1719, 260839444)
        )
        self.assertEqual((report["distinct_files"], report["distinct_bytes"]), (903, 179287574))
        self.assertNotIn("checks", report)
        for k in (
            "files_checked",
            "legal_authority",
            "heldout_evaluated",
            "training_authorized",
            "formalized",
            "lean_executed",
            "model_loaded",
            "semantic_acceptance",
        ):
            self.assertIs(report[k], False)

    def test_published_report_preserves_gaps_by_title_and_role(self):
        file = coverage.DEFAULT.with_name("autoformalization-coverage-report.json")
        doc = av.parse(file.read_bytes())
        self.assertEqual(
            av.sha(file.read_bytes()),
            "ca839b209964ebd28fa5638b2661173ba94397b33f87a325d1a63789476e226c",
        )
        self.assertEqual(doc["selection"], av.sha(av.encode(self.selection)))
        self.assertEqual(doc["roles"], self.roles)
        self.assertIs(doc["files_checked"], True)
        self.assertTrue(
            all(
                doc[k] is False
                for k in (
                    "training_authorized",
                    "heldout_evaluated",
                    "legal_authority",
                    "model_loaded",
                    "lean_executed",
                    "formalized",
                    "semantic_acceptance",
                )
            )
        )
        checks = doc["checks"]
        self.assertEqual(checks["ap1_term_payloads_checked"], 211397)
        self.assertEqual(checks["ap1_packet_pairs_checked"], 80)
        self.assertEqual(checks["graphrag_corpus_shards"], 16)
        self.assertIs(checks["ap1_excluded_attempt"]["credit"], False)
        self.assertEqual(checks["languages_without_terms"], ["appropriation", "mental"])
        self.assertEqual(len(checks["by_title"]), 55)
        self.assertEqual(set(checks["by_partition"]), set(coverage.ROLES))
        self.assertEqual(checks["shared_views"]["recognized"]["shared"], 1632)
        for group in ("by_title", "by_partition"):
            self.assertEqual(dict(coverage._sum(checks[group])), checks["totals"])
            for row in checks[group].values():
                self.assertEqual(
                    row["views"], row["recognized"] + row["unmatched"] + row["oversized"]
                )
                self.assertEqual(
                    row["views"],
                    sum(
                        row[k]
                        for k in (
                            "recognized",
                            "labels",
                            "lists",
                            "residual_with_cue",
                            "residual_without_cue",
                        )
                    ),
                )
                self.assertEqual(row["text_bytes"], row["body_bytes"] + row["padding_bytes"])
                self.assertLessEqual(row["residual_without_marker"], row["residual_without_cue"])

    def test_reject_mixed_generations_and_incomplete_roles_before_fetch(self):
        for change in (
            lambda s: s["roles"].pop("ap"),
            lambda s: s["roles"]["lw"].update(index="0" * 64),
            lambda s: s["roles"]["ap"].update(revision="1" * 40),
            lambda s: s["roles"]["shape"].update(receipt="2" * 64),
            lambda s: s["roles"].update(tape=s["roles"]["lw"]),
            lambda s: s.update(source="3" * 40),
            lambda s: s.update(manifest="4" * 64),
        ):
            wrong = deepcopy(self.selection)
            change(wrong)
            with (
                patch.object(coverage.bundle, "_open", side_effect=AssertionError),
                self.assertRaises(ValueError),
            ):
                coverage.recover(wrong, self.table, "./new", download=True)

    def test_replay_options_require_existing_inputs(self):
        for options in (
            dict(download=True),
            dict(graphrag="."),
            dict(ledger="./unused"),
            dict(registry="."),
            dict(snapshot="1" * 64),
        ):
            with self.assertRaises(ValueError):
                coverage.recover(self.selection, self.table, **options)
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            with self.assertRaises(ValueError):
                coverage._packet_store(root / "does-not-exist", None)
            self.assertEqual(list(root.iterdir()), [])
            with self.assertRaisesRegex(ValueError, "incomplete release"):
                coverage.recover(self.selection, self.table, tmp)

    def test_preflight_excludes_reports_inside_input_trees_and_collisions(self):
        with (
            tempfile.TemporaryDirectory() as tmp,
            patch.object(coverage.bundle, "_open", side_effect=AssertionError),
        ):
            root = Path(tmp)
            pin = self.roles["ap"]
            area = root / pin["repo_type"] / pin["repo_id"] / pin["revision"] / pin["prefix"]
            area.mkdir(parents=True)
            report = root / "report"
            (root / "old").write_bytes(b"keep")
            (root / "other").symlink_to(root)
            for options in (
                dict(ledger=report, out=report),
                dict(out=area / "bad"),
                dict(ledger=area / "bad"),
                dict(ledger=root / "old"),
                dict(out=root / "other" / "bad"),
                dict(ledger=root / "missing" / "bad"),
                dict(out=report, graphrag=root),
                dict(ledger=report, registry=root),
            ):
                with self.assertRaises(ValueError):
                    coverage.recover(self.selection, self.table, root, download=True, **options)
            self.assertEqual((root / "old").read_bytes(), b"keep")
            self.assertFalse(report.exists())

    def test_ledger_atomic_failure_cleanup_and_lineage(self):
        with tempfile.TemporaryDirectory() as tmp:
            dst = Path(tmp) / "coverage.gz"
            with self.assertRaisesRegex(ValueError, "late"):
                with coverage._ledger(dst, self.selection, False, None) as out:
                    out.write(b"partial")
                    self.assertFalse(dst.exists())
                    raise ValueError("late error")
            self.assertEqual(list(dst.parent.iterdir()), [])
            with coverage._ledger(dst, self.selection, True, (None, dict(id="a" * 64))) as out:
                out.write(av.encode([0, 1]))
            with gzip.open(dst) as stream:
                head = av.parse(stream.readline())
                self.assertEqual(head["selection_sha256"], av.sha(av.encode(self.selection)))
                self.assertEqual(head["ap1_snapshot"], "a" * 64)
                self.assertEqual(len(head["fields"]), 18)
                self.assertEqual(sorted(head["revisions"]), sorted(self.roles))
                self.assertIs(head["training_authorized"], False)
                self.assertIs(head["includes_holdout"], True)
                self.assertIs(head["graphrag"], True)
                self.assertNotIn("text", head["fields"])
                self.assertEqual(stream.read(), av.encode([0, 1]))
            with self.assertRaises(ValueError):
                with coverage._ledger(dst, self.selection, False, None):
                    self.fail("overwrote existing ledger")

    def test_precompressed_descriptors_require_the_stored_identity_and_bounded_expansion(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            files = {
                "edition.gzip": gzip.compress(b"lexical"),
                "report.json.gz": gzip.compress(b"{}"),
                "USAGE.md": b"",
            }

            def desc(p, blob):
                body = gzip.decompress(blob) if p.endswith(".gz") else blob
                return dict(
                    path=p,
                    bytes=len(body),
                    sha256=av.sha(body),
                    stored_bytes=len(blob),
                    stored_sha256=av.sha(blob),
                )

            doc = dict(
                schema="s",
                files={p: desc(p, b) for p, b in files.items() if p != "USAGE.md"},
                documentation=desc("USAGE.md", b""),
            )
            files["index.json"] = av.encode(doc)
            for name, blob in files.items():
                (root / name).write_bytes(blob)
            data = coverage.bundle.cohort.Contents(
                {"pin": {"files": [[k, len(v), av.sha(v)] for k, v in files.items()]}},
                {"lw": {"name": "pin"}},
                {"lw": root},
            )
            pin = {"index": av.sha(files["index.json"])}
            check = coverage.bundle._payloads
            self.assertEqual(check(data, "lw", pin, schema="s", packed=("edition.gzip",)), doc)
            for packed in ((), ("missing",), ("edition.gzip", "report.json.gz")):
                with self.assertRaises(ValueError):
                    check(data, "lw", pin, schema="s", packed=packed)
            (root / "edition.gzip").write_bytes(gzip.compress(b"altered"))
            with self.assertRaises(ValueError):
                check(data, "lw", pin, schema="s", packed=("edition.gzip",))


class PhysicalTests(unittest.TestCase):
    def test_all_eleven_fields_and_order(self):
        a = ["sha256:" + "1" * 64, 0, 0, "a" * 64, "b" * 64, 8, 9, "c" * 64, 7, "train", "d" * 64]
        b = ["sha256:" + "2" * 64, 0, 1, *a[3:]]

        def coordinates(items):
            data = Mock()
            data.read.return_value = b"".join(av.encode(i) for i in items)
            return list(coverage._coordinates(data))

        self.assertEqual(coordinates([a, b]), [a, b])
        for key, value in (
            (0, a[0]),
            (1, 1),
            (2, True),
            (3, "bad"),
            (8, -0.0),
            (9, "fit"),
            (10, "bad"),
        ):
            wrong = b.copy()
            wrong[key] = value
            with self.assertRaises(ValueError):
                coordinates([a, wrong])

    def test_source_claims_preserve_literal_utf8(self):
        record = dict(
            legal_id="u",
            entry_cid="item",
            family="corpus",
            title="5a",
            official_source_url="x/é",
            text="§ 9.",
            release_point=coverage.POINT,
        )
        row = dict(legal_id="u", entry_cid="item", family="corpus", record_json=json.dumps(record))
        claims = {k: record.get(k) for k in coverage.CLAIMS}
        digest = av.sha(
            (
                json.dumps(claims, sort_keys=True, ensure_ascii=False, separators=(",", ":")) + "\n"
            ).encode()
        )
        a = [
            "item",
            0,
            0,
            av.sha(row["record_json"].encode()),
            None,
            None,
            None,
            None,
            None,
            "train",
            digest,
        ]
        row["record_sha256"] = a[3]
        body = record["text"].encode()
        self.assertEqual(coverage._match_record(row, a, body), "5a")
        for test, coord, b in (
            (dict(row, entry_cid="other"), a, body),
            (row, a, body + b" "),
            (row, a[:-1] + [av.sha(av.encode(claims))], body),
            (dict(row, legal_id="x"), a, body),
        ):
            with self.assertRaises(ValueError):
                coverage._match_record(test, coord, b)

    def test_lw1_requires_canonical_case_and_gaps(self):
        alpha = ({b"may": (1, "modal"), b"May": (2, "modal")}, (b"may", b"May"))
        raw = b"May go"
        encoded = b"LW1\x1e\x1f\x02 go"
        coord = [None] * 4 + [av.sha(raw), 6, 6, av.sha(b"Maygo"), 5]
        row = [av.sha(encoded), 9, 3, 3, 1, 1, 1, {"modal": 1}]
        self.assertEqual(coverage._decode(encoded, alpha, coord, row), ("May go", raw))
        for bad in (
            b"LW1\x1eMay go",
            encoded[:-1],
            encoded.replace(b"\x02", b"\0"),
            encoded.replace(b"\x02", b"\x01"),
        ):
            with self.assertRaises(ValueError):
                coverage._decode(bad, alpha, coord, row)
        with self.assertRaises(ValueError):
            coverage._decode(encoded, alpha, coord, row[:-1])

    def test_unicode_offsets_padding_and_omission(self):
        text = "§.\n May!"
        row = [
            "cid",
            "train",
            "hash",
            0,
            0,
            23,
            [[0, 2, 0, 3, 6, 13, "U", []], [4, 8, 5, 9, 13, 23, "U", []]],
        ]
        stats = coverage._passages(text, text.encode(), row, 0, 0)
        self.assertEqual(
            [stats[k] for k in ("unresolved", "padding_bytes", "body_bytes")], [2, 2, 7]
        )
        for edit in (
            lambda r: r[6].pop(),
            lambda r: r[6].reverse(),
            lambda r: r[6][0].__setitem__(3, 2),
            lambda r: r[6][1].__setitem__(0, 3),
            lambda r: r[6][1].__setitem__(5, 22),
            lambda r: r[6][0].__setitem__(6, "T"),
            lambda r: r[6][1].__setitem__(2, False),
        ):
            changed = deepcopy(row)
            edit(changed)
            with self.assertRaises(ValueError):
                coverage._passages(text, text.encode(), changed, 0, 0)

    def test_overflow_threshold_is_separate_from_large_classification(self):
        for n in (8192, 8193, 8300, 8301):
            tag = "X" if n > 8300 else "U"
            raw = b"a" * n
            end = n + 10
            span = [0, n, 0, n, 6, end, tag, []]
            stats = coverage._passages(raw.decode(), raw, [None] * 3 + [0, 0, end, [span]], 0, 0)
            self.assertEqual(stats["large"], int(n > 8300))
            tapes = [Mock(), Mock()]
            for t in tapes:
                t.add.return_value = ([], False)
            digest = av.sha(raw)
            coord = ["cid", 0, 0, None, digest, None, None, None, None, "train"]
            shape = ["cid", "train", digest, [[0, n, tag, 0, None, None]]]
            clause = ["cid", "train", digest, [[0, n, tag, digest, []]]]
            _, rollup, _ = coverage._views(
                coord, raw, [span], shape, clause, {}, tapes, None, {"all": {}}
            )
            self.assertEqual(rollup["spill"], int(n > 8192))
            tapes[n > 8192].add.assert_called_once()
            tapes[n <= 8192].add.assert_not_called()

    def test_local_packets_bind_every_label_and_decode(self):
        blob = b"AP1\x001\x00\x00T\x002\x00modalChain\x00one\x00modal\x00two\x00"
        source = b"May."
        row = [
            "cid",
            "train",
            "hash",
            0,
            0,
            len(blob),
            [[0, 4, 0, 4, 6, len(blob), "T", ["modalChain", "modal"]]],
        ]
        reverse = source + b"\0"
        self.assertEqual(
            coverage._terms((blob, reverse), source, row), [[av.sha(b"one"), av.sha(b"two")]]
        )
        for bad, back in (
            (blob, reverse[:-1]),
            (blob[:-1], reverse),
            (blob.replace(b"modal", b"topic"), reverse),
            (blob.replace(b"one", b"\0ne"), reverse),
            (blob.replace(b"2", b"1"), reverse),
        ):
            with self.assertRaises(ValueError):
                coverage._terms((bad, back), source, row)
        store = Mock()
        store.resolve.return_value = {"artifact": {"kind": "file", "bytes": 1, "sha256": "a" * 64}}
        with self.assertRaises(ValueError):
            coverage._products(
                (store, {}), dict(encode_key="unit", ap1_bytes=1, ap1_sha256="b" * 64)
            )


class StructuralTests(unittest.TestCase):
    def test_shape_frames_and_nested_list_separator(self):
        label, back = coverage._structure("§ 1–2.".encode(), ["SL1", 1, [1, 1]])
        self.assertEqual(label, b"SL1\t1\t1\t2\x00\x00")
        self.assertEqual(back, "§ 1–2.\x000\x00\x00".encode())
        head = "First—\nnext".encode()
        raw = head + "—\n(a) a; and\n(b) b.".encode()
        spec = ["IL1", len(head), [[1, 1, "a"], [1, 1, "s"]], []]
        encoded, decoded = coverage._structure(raw, spec)
        self.assertEqual(encoded, b"\0IL1\t" + head + b"\ta\ta\ta\tb\tb\ts\0")
        self.assertEqual(decoded, raw + b"\x002\x00\x00")
        for bad in (
            None,
            ["IL1", 5, *spec[2:]],
            ["IL1", len(head), [[1, 1, "o"], [1, 1, "s"]], []],
        ):
            with self.assertRaises(ValueError):
                coverage._structure(raw, bad)
        with self.assertRaises(ValueError):
            coverage._structure("§ 1.".encode(), None)
        self.assertEqual(
            coverage._structure("§ a.".encode(), ["label_gap"]), (b"\0\0", b"\x000\x00\x00")
        )

    def test_clause_term_rejects_omission_or_misalignment(self):
        import re

        vocab = re.compile(rb"(may|and)"), {b"may": b"+x", b"and": b"~c0"}
        body = b"A may and"
        self.assertEqual(
            coverage._clause(body, [[2, "+x"], [6, "~c0"]], vocab), (b"CT1\tA \t+x\t \t~c0\t", True)
        )
        self.assertEqual(coverage._clause(b"and", [[0, "~c0"]], vocab), (b"CT1\t\t~c0\t", False))
        for bad in ([], [[2, "+x"]], [[1, "+x"], [6, "~c0"]], [[2, "+x"], [6, "~m0"]]):
            with self.assertRaises(ValueError):
                coverage._clause(body, bad, vocab)

    def test_candidate_multiplicity_and_signed_forms(self):
        body = "“sample” means one and two.".encode()
        wire, choices = coverage._candidates(body, 17)
        self.assertIn(b'bothOf "one" "two"', wire)
        self.assertEqual(choices, [(b"sample", 17, len(body) + 17, "E")] * 2)
        for op, kind in (("includes", "I"), ("shall not include", "X")):
            _, out = coverage._candidates(f"“x” {op} one.".encode(), 0)
            self.assertEqual([x[3] for x in out], [kind])
        self.assertEqual(len(list(coverage._forms("Neither one nor two"))), 1)
        self.assertEqual(len(list(coverage._forms("one or two"))), 2)
        self.assertEqual(len(list(coverage._forms("one or two or three"))), 1)
        self.assertEqual(coverage._candidates(b"no candidates", 0), (b"0", []))
        wire, out = coverage._candidates("“item” means—\n(a) first; or\n(b) next.".encode(), 0)
        self.assertEqual(len(out), 3)
        self.assertEqual(
            [line.split(b"\t")[2] for line in wire.splitlines()[1:]], [b"LC", b"LD", b"LU"]
        )

    def test_occurrences_retain_all_origins_and_no_same_view_links(self):
        from collections import Counter

        views = [
            (0, b"term here", [(b"term", 0, 9, "E"), (b"term", 0, 9, "I")]),
            (10, b"term! termX", []),
        ]
        a = b"id\t0\t9"
        b = b"id\t10\t21"
        hits = [b"10\t14\t0\t0\t0\t9\tE", b"10\t14\t0\t1\t0\t9\tI"]
        joined = b"\n".join([b, *hits])
        counts, metrics = coverage._occurrences("id", views, iter([a, joined]), Counter())
        self.assertEqual((counts["hits"], counts["multiple"], counts["links"]), (1, 1, 2))
        self.assertEqual(metrics, [[2, 0, 0, 0], [0, 1, 1, 2]])
        for bad in (
            [a],
            [joined, a],
            [a, b],
            [a, b + b"\n" + hits[0]],
            [a, b"\n".join([b, *hits[::-1]])],
        ):
            with self.assertRaises(ValueError):
                coverage._occurrences("id", views, iter(bad), Counter())

    def test_overlap_counts_identical_keys_once_for_each_pair(self):
        table = {}
        for role in ("train", "train", "canary", "validation"):
            coverage._add_fingerprint(table, "same", role)
        coverage._add_fingerprint(table, "different", "validation")
        result = coverage._overlap(table)
        self.assertEqual((result["distinct"], result["shared"], result["occurrences"]), (2, 1, 4))
        self.assertEqual(result["occurrences_by_partition"]["train"], 2)
        self.assertEqual(len(result["shared_by_pair"]), 3)
        self.assertEqual(result["shared_by_pair"]["train/canary"], 1)

    def test_reject_incomplete_and_reordered_wire_hashes(self):
        with self.assertRaises(ValueError):
            coverage._frames(b"unterminated")
        self.assertEqual(list(coverage._frames(b"yes\0\0")), [b"yes", b""])
        streams = coverage._digests()
        streams["input"].update(b"a\0b\0")
        claims = {key: state.hexdigest() for key, state in streams.items()}
        coverage._finish(streams, claims, "part")
        for bad in (b"b\0a\0", b"a\0", b"a\0b"):
            with self.assertRaises(ValueError):
                coverage._finish(streams, dict(claims, input=av.sha(bad)), "part")
