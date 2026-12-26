import gzip
import json
import tempfile
import unicodedata
import unittest
from pathlib import Path
from xml.etree import ElementTree as ET
from zipfile import ZipFile

from scripts import autoformalization_provenance_join as join


def section(body):
    return ET.fromstring(
        '<section xmlns="http://xml.house.gov/schemas/uslm/1.0">' + body + "</section>"
    )


def span(text):
    return [0, len(text), 0, len(text.encode()), 0, 1, "U", []]


class Fixture:
    """Small real Contents archives: no imports of generated or archived code."""

    def __init__(self, root):
        self.root = Path(root)
        self.text = "alpha café."
        self.source = self.text.encode()
        self.cid = "sha256:" + "a" * 64
        self.edition = "c" * 40
        self.coords = [
            self.cid,
            0,
            0,
            "b" * 64,
            join.sha(self.source),
            len(self.text),
            len(self.source),
            join.sha(join.compact(self.text).encode()),
            len(join.compact(self.text)),
            "train",
            "d" * 64,
        ]
        coordinate_body = join.encode(self.coords)
        coordinate_gzip = gzip.compress(coordinate_body, mtime=0)
        physical = join.sha(coordinate_gzip)
        root_node = ET.Element(join.US + "uscDoc", {"label": "fixture"})
        node = ET.SubElement(root_node, join.SECTION, {"identifier": "/us/usc/t1/s1"})
        node.text = self.text
        self.house = self.root / "house.zip"
        with ZipFile(self.house, "w") as archive:
            archive.writestr("usc01.xml", ET.tostring(root_node))
        house_sha = join.sha(self.house.read_bytes())
        self.location = dict(
            site=0,
            outer=0,
            member="usc01.xml",
            top_address=[0],
            address=[],
            identifier="/us/usc/t1/s1",
            element=["section", {"identifier": "/us/usc/t1/s1"}],
            parents=[],
            kind="top",
            inherited_and_direct=[],
            status=None,
            outer_context=join.sha(join._source_encode([["uscDoc", {"label": "fixture"}]])),
            automatic_admission=False,
            parsed_sha256=join.sha(self.source),
            chars=len(self.text),
            loss={},
            omitted_sha256=join.sha(b""),
            retained_sha256=join.sha(self.source),
            normalization="compact_same",
            projection_sha256=self.coords[7],
            projected_chars=self.coords[8],
            folded_sha256=join.sha(self.source),
            matches=[self.cid],
        )
        self.mapping = dict(
            entry=self.cid,
            role="train",
            digest=self.coords[7],
            automatic_admission=False,
            identifier_changed=False,
            classifier="primary",
            source="aligned_plain",
            status="id",
            candidates=[
                dict(
                    site=0,
                    outer=0,
                    degree=1,
                    normalization="compact_same",
                    statuses=[],
                    relation="id",
                    words=True,
                )
            ],
        )
        stop = 6 + len(self.source) + 4
        self.ap_span = [0, len(self.text), 0, len(self.source), 6, stop, "U", []]
        self.ap_row = [self.cid, "train", self.coords[4], 0, 0, stop, [self.ap_span]]
        # 123 distinct words, 16 lexical groups, two case forms per word.
        words = ["lex" + chr(97 + i // 26) + chr(97 + i % 26) for i in range(123)]
        groups = []
        for i in range(16):
            chunk = words[8 * i : 8 * (i + 1)]
            if chunk:
                groups.append(
                    "(." + chr(97 + i) + ", [" + ",".join(json.dumps(w) for w in chunk) + "])"
                )
        alphabet = ("def inventory : List X := [" + ",".join(groups) + "]\nstructure Key").encode()
        term = b"LW1\x1e" + self.source
        framed = term + b"\0"
        receipt = [join.sha(term), len(term), 0, len(self.source), 1, 0, 0, {}]
        lw_report = dict(
            partitions={
                "u00": dict(
                    encoded_size=len(framed),
                    terms=join.sha(framed),
                    source=dict(
                        first=0,
                        stop=1,
                        bytes=len(self.source) + 1,
                        sha256=join.sha(self.source + b"\0"),
                    ),
                )
            }
        )
        ap_report = {
            "all": dict(
                entries=1,
                bytes=len(self.source),
                spans=1,
                offered=0,
                unresolved=1,
                large=0,
                body_bytes=len(self.source),
                padding_bytes=0,
            )
        }
        comparison = dict(
            archive=house_sha,
            revision=self.edition,
            unicode=unicodedata.unidata_version,
            by_book={"usc01.xml": {"single": 1}},
            sites=1,
            top_sections=1,
            rows={"entries": 1, "edges": 1},
        )
        self.metadata = {
            "lw": dict(
                schema=join.SCHEMAS["lw"],
                edition=self.edition,
                physical=physical,
                assignment={"u00": {"train": 1}},
                corpus_trainable=False,
                legal_authority=False,
                model_outputs=False,
                heldout_evaluation=False,
                supervision_authorized=False,
            ),
            "ap": dict(
                schema=join.SCHEMAS["ap"],
                edition=self.edition,
                physical=physical,
                archive=house_sha,
                assignment={"u00": {"train": 1}},
                corpus_trainable=False,
                legal_authority=False,
                model_outputs=False,
                heldout_scored=False,
            ),
            "xml": dict(
                schema=join.SCHEMAS["xml"],
                revision=self.edition,
                archive=house_sha,
                unicode=unicodedata.unidata_version,
                formalized=False,
                legal_authority=False,
                training=False,
                claims_assignment=False,
            ),
        }
        self.payloads = {
            "lw": {
                "edition/coordinates.gzip": coordinate_gzip,
                "edition/rows.gzip": gzip.compress(join.encode({"u00": [receipt]}), mtime=0),
                "edition/u00.bin.gz": framed,
                "IPFSLogic/USCode/Wording.lean": alphabet,
                "report.json": join.encode(lw_report),
            },
            "ap": {
                "edition/coordinates.gzip": coordinate_gzip,
                "ranges/u00.json.gz": join.encode([self.ap_row]),
                "report.json": join.encode(ap_report),
            },
            "xml": {
                "comparison.json.gz": join.encode(comparison),
                "table-physical-00.part": coordinate_gzip,
                "table-mapping-00.part": gzip.compress(join.encode(self.mapping), mtime=0),
                "table-locations-00.part": gzip.compress(join.encode(self.location), mtime=0),
            },
        }
        self.header = dict(
            schema="us-code-view-addresses/v1",
            fields=list(join.coverage.LEDGER_FIELDS),
            source=self.edition,
            selection_sha256="e" * 64,
            manifest="f" * 64,
            structural_only=True,
            includes_holdout=True,
            training_authorized=False,
            heldout_evaluated=False,
            legal_authority=False,
            semantic_acceptance=False,
            graphrag=False,
            ap1_snapshot=None,
            revisions={},
        )
        self.view_row = [
            0,
            self.cid,
            "train",
            None,
            0,
            0,
            len(self.source),
            join.sha(self.source),
            "U",
            [],
            None,
            0,
            False,
            0,
            0,
            0,
            0,
            None,
        ]
        self.views = self.root / "views.jsonl.gz"
        self.write_views()
        self.build()

    def write_views(self, extra=b""):
        self.views.write_bytes(
            gzip.compress(join.encode(self.header) + join.encode(self.view_row) + extra, mtime=0)
        )

    def build(self):
        releases, roles, folders = {}, {}, {}
        for role, payloads in self.payloads.items():
            root = self.root / role
            root.mkdir(exist_ok=True)
            files = {}
            roster = []
            for member, value in payloads.items():
                stored = gzip.compress(value, mtime=0) if member.endswith(".gz") else value
                inner = stored if member in join.PACKED.get(role, ()) else value
                files[member] = dict(
                    path=member,
                    bytes=len(inner),
                    sha256=join.sha(inner),
                    stored_bytes=len(stored),
                    stored_sha256=join.sha(stored),
                )
                path = root / member
                path.parent.mkdir(parents=True, exist_ok=True)
                path.write_bytes(stored)
                roster.append([member, len(stored), join.sha(stored)])
            body = join.encode(dict(self.metadata[role], files=files))
            (root / "index.json").write_bytes(body)
            roster.append(["index.json", len(body), join.sha(body)])
            name = "fixture-" + role
            releases[name] = {"files": roster}
            roles[role] = {"name": name}
            folders[role] = root
        self.data = join.bundle.cohort.Contents(releases, roles, folders)


class OffsetTests(unittest.TestCase):
    def test_literal_multibyte_offsets(self):
        text = "café ends."
        whole, _, origins, meta = join._project(section(text))
        target = join._support(text, [span(text)], whole, origins, meta["normalization"])[0]
        self.assertEqual(target["mode"], "exact_contiguous")
        self.assertEqual(target["parsed_chars"], [0, 10])
        self.assertEqual(target["parsed_utf8"], [0, 11])
        self.assertEqual(target["view_sha256"], target["target_extent_sha256"])

    def test_whitespace_is_not_silently_aligned(self):
        whole, _, origins, meta = join._project(section("a\n  b"))
        target = join._support("a b", [span("a b")], whole, origins, meta["normalization"])[0]
        self.assertEqual(target["mode"], "nonspace_support")
        self.assertEqual(target["parsed_chars"], [0, 5])
        self.assertEqual(target["unmapped_source_whitespace"], 1)

    def test_reference_omission_is_not_contiguous_text(self):
        whole, kept, origins, meta = join._project(section("a<ref>hidden</ref>b"))
        self.assertEqual(whole, "ahiddenb")
        self.assertEqual(kept, "ab")
        self.assertEqual(list(origins), [0, 7])
        self.assertEqual(meta["loss"], {"ref": 1, "refChars": 6})
        target = join._support("ab", [span("ab")], whole, origins, meta["normalization"])[0]
        self.assertEqual(target["mode"], "nonspace_support")
        self.assertEqual(target["support_runs"], 2)
        self.assertEqual(target["unmapped_source_whitespace"], 0)

    def test_outer_omission_preserves_tail_and_counts_once(self):
        whole, kept, origins, meta = join._project(section("a<notes>x<ref>y</ref>z</notes> b"))
        self.assertEqual((whole, kept), ("axyz b", "a b"))
        self.assertEqual(meta["loss"], {"notes": 1, "notesChars": 3})
        self.assertEqual(list(origins), [0, 4, 5])

    def test_canonical_and_compatibility_offsets_keep_non_literal_provenance(self):
        for body, text, mode in [("e\u0301", "é", "canonical"), ("①a", "1a", "compatibility")]:
            with self.subTest(mode=mode):
                whole, _, origins, meta = join._project(section(body))
                self.assertEqual(meta["normalization"], mode)
                target = join._support(text, [span(text)], whole, origins, mode)[0]
                self.assertEqual(target["mode"], "unicode_support")
                self.assertEqual(target["parsed_chars"], [0, len(body)])
                self.assertFalse(target["raw_extent_equal"])
                self.assertFalse(target["inverse_unique"])

    def test_repeated_characters_keep_distinct_occurrences(self):
        whole, _, origins, meta = join._project(section("aaa b aaa"))
        targets = join._support(
            whole, [[0, 3], [4, 5], [6, 9]], whole, origins, meta["normalization"]
        )
        self.assertEqual([t["parsed_chars"] for t in targets], [[0, 3], [4, 5], [6, 9]])

    def test_changed_nonwhitespace_fails(self):
        whole, _, origins, meta = join._project(section("abc"))
        with self.assertRaises(ValueError):
            join._support("abd", [[0, 3]], whole, origins, meta["normalization"])

    def test_duplicate_json_keys_fail(self):
        with self.assertRaises(ValueError):
            join._value(b'{"x":1,"x":2}')


class CandidateContextTests(unittest.TestCase):
    def test_quote_must_be_inside_a_note_in_the_uslm_namespace(self):
        def context(*tags):
            return join._context(ET.Element(join.US + name) for name in tags)

        self.assertEqual(context("notes", "p", "quotedContent", "level"), "quoted_in_note")
        self.assertEqual(context("note", "quotedContent"), "quoted_in_note")
        self.assertEqual(context("quotedContent", "notes"), "other")
        self.assertEqual(context("section", "quotedContent"), "other")
        self.assertEqual(context("notes", "p"), "other")
        self.assertEqual(
            join._context([ET.Element("note"), ET.Element(join.US + "quotedContent")]), "other"
        )

    def test_grouping_keeps_every_edge_and_does_not_infer_a_pairing(self):
        assignments = {
            "a": dict(role="train", candidates=[dict(site=n, degree=2) for n in (7, 4)]),
            "b": dict(role="holdout", candidates=[dict(site=n, degree=2) for n in (4, 7)]),
            "c": dict(role="train", candidates=[dict(site=8, degree=1)]),
            "d": dict(role="train", candidates=[]),
        }
        records = {key: dict(spans=[None] * i) for i, key in enumerate(assignments, 1)}
        result = join._ambiguities(assignments, records)
        self.assertEqual(
            result,
            dict(
                groups=1,
                by_site_count={"2": 1},
                by_partition={"mixed": 1},
                isolated_equal_sides=1,
                records=2,
                views=3,
                record_target_pairs=4,
                view_target_links=6,
            ),
        )

    def test_overlapping_groups_do_not_claim_isolation(self):
        assignments = {
            "a": dict(role="train", candidates=[dict(site=1, degree=3), dict(site=2, degree=2)]),
            "b": dict(role="train", candidates=[dict(site=1, degree=3), dict(site=2, degree=2)]),
            "c": dict(role="train", candidates=[dict(site=1, degree=3)]),
        }
        records = {key: dict(spans=[None]) for key in assignments}
        result = join._ambiguities(assignments, records)
        self.assertEqual(result["by_site_count"], {"1": 1, "2": 1})
        self.assertEqual(result["isolated_equal_sides"], 0)
        self.assertEqual(result["view_target_links"], 5)


class ProductChecks(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)
        self.fixture = Fixture(self.root)

    def test_full_api_without_terms_and_deterministic_optional_output(self):
        f = self.fixture
        saved = join.check(f.data, f.house, f.views, output=self.root / "saved")
        unsaved = join.check(f.data, f.house, f.views)
        self.assertEqual(saved, unsaved)
        self.assertEqual(saved["view_target_modes"], {"exact_contiguous": 1})
        self.assertEqual(saved["records"], 1)
        self.assertEqual(saved["coverage_term_fingerprint_rows"], 0)
        self.assertFalse(saved["ap1_terms_regenerated"])
        self.assertEqual(
            set(p.name for p in (self.root / "saved").iterdir()),
            {"records.jsonl.gz", "targets.jsonl.gz", "view-targets.jsonl.gz"},
        )
        self.assertNotIn(str(self.root), json.dumps(saved))
        for name in ("records.jsonl.gz", "targets.jsonl.gz", "view-targets.jsonl.gz"):
            body = gzip.decompress((self.root / "saved" / name).read_bytes())
            self.assertNotIn(f.source, body)

    def test_optional_term_hashes_are_metadata_only(self):
        f = self.fixture
        f.view_row[17] = []
        f.write_views()
        result = join.check(f.data, f.house, f.views)
        self.assertEqual(result["coverage_term_fingerprint_rows"], 1)
        self.assertFalse(result["ap1_terms_regenerated"])

    def test_wrong_zip_commitment_fails_before_output(self):
        bad = self.root / "wrong.zip"
        bad.write_bytes(b"wrong")
        with self.assertRaises(ValueError):
            join.check(self.fixture.data, bad, self.fixture.views, output=self.root / "failed")
        self.assertFalse((self.root / "failed").exists())

    def test_changed_coverage_body_hash_fails(self):
        self.fixture.view_row[7] = "0" * 64
        self.fixture.write_views()
        with self.assertRaises(ValueError):
            join.check(self.fixture.data, self.fixture.house, self.fixture.views)

    def test_extra_and_missing_coverage_rows_fail(self):
        f = self.fixture
        f.write_views(join.encode(f.view_row))
        with self.assertRaises(ValueError):
            join.check(f.data, f.house, f.views)
        f.views.write_bytes(gzip.compress(join.encode(f.header), mtime=0))
        with self.assertRaises(ValueError):
            join.check(f.data, f.house, f.views)

    def test_authority_or_source_header_changes_fail(self):
        f = self.fixture
        for key, value in [("training_authorized", True), ("source", "0" * 40)]:
            old = f.header[key]
            f.header[key] = value
            f.write_views()
            with self.subTest(key=key), self.assertRaises(ValueError):
                join.check(f.data, f.house, f.views)
            f.header[key] = old

    def test_redirected_output_and_existing_output_fail(self):
        f = self.fixture
        existing = self.root / "existing"
        existing.mkdir()
        link = self.root / "redirect"
        link.symlink_to(existing, target_is_directory=True)
        for path in [existing, link]:
            with self.subTest(path=path.name), self.assertRaises(ValueError):
                join.check(f.data, f.house, f.views, output=path)

    def test_duplicate_or_orphan_candidate_is_not_dropped(self):
        f = self.fixture
        f.mapping["candidates"].append(dict(f.mapping["candidates"][0]))
        f.payloads["xml"]["table-mapping-00.part"] = gzip.compress(join.encode(f.mapping), mtime=0)
        f.build()
        with self.assertRaises(ValueError):
            join.check(f.data, f.house, f.views)

    def test_unresolved_candidate_is_accounted(self):
        f = self.fixture
        f.mapping["candidates"] = []
        f.mapping["classifier"] = "unresolved"
        f.mapping["status"] = "unresolved"
        f.location["matches"] = []
        f.payloads["xml"]["table-mapping-00.part"] = gzip.compress(join.encode(f.mapping), mtime=0)
        f.payloads["xml"]["table-locations-00.part"] = gzip.compress(
            join.encode(f.location), mtime=0
        )
        comparison = join._value(f.payloads["xml"]["comparison.json.gz"])
        comparison["rows"]["edges"] = 0
        f.payloads["xml"]["comparison.json.gz"] = join.encode(comparison)
        f.build()
        result = join.check(f.data, f.house, f.views, output=self.root / "unresolved")
        self.assertEqual(result["unresolved_views"], 1)
        self.assertEqual(result["site_contexts"]["unmatched_no_status"], {"other": 1})
        self.assertEqual(result["ambiguity"]["records"], 0)
        self.assertEqual(result["view_target_modes"], {"unresolved_candidate": 1})
        with gzip.open(self.root / "unresolved/view-targets.jsonl.gz", "rb") as stream:
            row = join._value(next(stream))
        self.assertIsNone(row["site"])

    def test_distinct_ambiguous_candidates_are_all_preserved(self):
        f = self.fixture
        root = ET.Element(join.US + "uscDoc", {"label": "fixture"})
        for _ in range(2):
            ET.SubElement(root, join.SECTION, {"identifier": "/us/usc/t1/s1"}).text = f.text
        with ZipFile(f.house, "w") as archive:
            archive.writestr("usc01.xml", ET.tostring(root))
        house_sha = join.sha(f.house.read_bytes())
        f.metadata["xml"]["archive"] = f.metadata["ap"]["archive"] = house_sha
        second = dict(f.location, site=1, outer=1, top_address=[1])
        f.payloads["xml"]["table-locations-00.part"] = gzip.compress(
            join.encode(f.location) + join.encode(second), mtime=0
        )
        f.mapping["candidates"].append(dict(f.mapping["candidates"][0], site=1, outer=1))
        f.mapping["status"] = f.mapping["classifier"] = "multiple_xml"
        f.payloads["xml"]["table-mapping-00.part"] = gzip.compress(join.encode(f.mapping), mtime=0)
        comparison = join._value(f.payloads["xml"]["comparison.json.gz"])
        comparison.update(archive=house_sha, sites=2, top_sections=2)
        comparison["rows"]["edges"] = 2
        f.payloads["xml"]["comparison.json.gz"] = join.encode(comparison)
        f.build()
        result = join.check(f.data, f.house, f.views)
        self.assertEqual(result["view_target_modes"], {"exact_contiguous": 2})
        self.assertEqual(result["unambiguous_views"], 0)
        self.assertEqual(result["ambiguous_views"], 1)
        self.assertEqual(result["site_contexts"]["matched"], {"other": 2})
        self.assertEqual(result["ambiguity"]["records"], 1)
        self.assertEqual(result["ambiguity"]["isolated_equal_sides"], 0)
        self.assertEqual(result["ambiguity"]["view_target_links"], 2)
        self.assertEqual(result["counts"]["record_target_pairs"], 2)

    def test_nonprivate_output_parent_is_rejected(self):
        parent = self.root / "public-parent"
        parent.mkdir(mode=0o755)
        parent.chmod(0o755)
        f = self.fixture
        with self.assertRaises(ValueError):
            join.check(f.data, f.house, f.views, output=parent / "new")

    def test_table_trailing_payload_fails(self):
        f = self.fixture
        f.payloads["xml"]["table-mapping-00.part"] += b"extra"
        f.build()
        with self.assertRaises(ValueError):
            join.check(f.data, f.house, f.views)


# The following controls target the v2 delta while retaining all earlier checks.
class UnicodeProductTests(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.root = Path(tmp.name)
        f = self.f = Fixture(self.root)
        root = ET.Element(join.US + "uscDoc", {"label": "fixture"})
        node = ET.SubElement(root, join.SECTION, {"identifier": "/us/usc/t1/s1"})
        node.text = "alpha cafe\u0301."
        with ZipFile(f.house, "w") as archive:
            archive.writestr("usc01.xml", ET.tostring(root))
        pin = join.sha(f.house.read_bytes())
        f.metadata["xml"]["archive"] = f.metadata["ap"]["archive"] = pin
        table = join._value(f.payloads["xml"]["comparison.json.gz"])
        table["archive"] = pin
        f.payloads["xml"]["comparison.json.gz"] = join.encode(table)
        _, _, _, meta = join._project(node)
        f.location.update(meta)
        f.mapping["candidates"][0]["normalization"] = "canonical"
        self._refresh()

    def _refresh(self):
        f = self.f
        for member, value in (("mapping", f.mapping), ("locations", f.location)):
            f.payloads["xml"]["table-" + member + "-00.part"] = gzip.compress(
                join.encode(value), mtime=0
            )
        f.build()

    def _run(self, dest):
        f = self.f
        result = join.check(f.data, f.house, f.views, output=self.root / dest)
        with gzip.open(self.root / dest / "view-targets.jsonl.gz", "rb") as stream:
            row = join._value(stream.readline())
            self.assertEqual(stream.read(), b"")
        return result, row

    def test_traced_composition_retains_prior_projection(self):
        result, row = self._run("traced")
        self.assertEqual(row["mode"], "unicode_support")
        self.assertEqual(row["previous_mode"], "unicode_projection_only")
        self.assertEqual(row["composed_outputs"], 1)
        self.assertEqual(row["source_utf8"], [0, 12])
        self.assertEqual(row["parsed_chars"], [0, 12])
        self.assertEqual(row["parsed_utf8"], [0, 13])
        self.assertFalse(row["raw_extent_equal"])
        self.assertFalse(row["inverse_unique"])
        self.assertFalse(result["xml_file_byte_offsets"])
        self.assertFalse(result["source_origin_authenticated"])
        self.assertEqual(result["previous"]["view_target_modes"], {"unicode_projection_only": 1})
        self.assertEqual(result["by_ap1_kind"]["U"]["unambiguous"], {"unicode_support": 1})
        self.assertEqual(result["unicode_trace"]["relation_totals"]["composed_outputs"], 1)
        self.assertNotIn("alpha", json.dumps(row))
        previous = {
            k: row[k]
            for k in (
                "record",
                "site",
                "view",
                "source_chars",
                "source_utf8",
                "wire_bytes",
                "grammar_status",
                "unambiguous_candidate",
            )
        }
        previous.update(mode="unicode_projection_only", characters=len(self.f.text))
        self.assertEqual(
            result["previous"]["view_targets_decoded_sha256"], join.sha(join.encode(previous))
        )

    def test_refused_trace_stays_in_denominator_with_reason(self):
        from unittest.mock import patch

        problem = join.correspondence.CorrespondenceError("input-character-limit")
        with patch.object(join.correspondence, "support", side_effect=problem):
            result, row = self._run("retained")
        self.assertEqual(row["mode"], "unicode_projection_only")
        self.assertEqual(row["refusal"], "input-character-limit")
        self.assertEqual(result["unicode_trace"]["refusal_counts"], {"input-character-limit": 1})
        self.assertEqual(result["unambiguous_views"], 1)
        self.assertNotIn("parsed_chars", row)

    def test_coverage_digest_verified_before_output(self):
        f = self.f
        expected = dict(
            bytes=1, sha256="b" * 64, header_sha256=join.sha(join.encode(f.header)), term_rows=0
        )
        with self.assertRaisesRegex(ValueError, "stream differs"):
            join.check(
                f.data, f.house, f.views, output=self.root / "failed", expected_views=expected
            )
        self.assertFalse((self.root / "failed").exists())

    def test_terminal_null_and_noncanonical_rows_are_not_eof(self):
        f = self.f
        for extra in (b"null\n", b" []\n", b"  \n"):
            f.write_views(extra)
            with self.subTest(extra=extra), self.assertRaises(ValueError):
                join.check(f.data, f.house, f.views)

    def test_candidate_degree_must_be_integral(self):
        f = self.f
        for invalid in (True, 0, 1.0, 2):
            f.mapping["candidates"][0]["degree"] = invalid
            self._refresh()
            with self.subTest(degree=invalid), self.assertRaises(ValueError):
                join.check(f.data, f.house, f.views)

    def test_candidate_site_cannot_be_boolean(self):
        f = self.f
        f.location["site"] = False
        self._refresh()
        with self.assertRaises(ValueError):
            join.check(f.data, f.house, f.views)

    def test_projection_loss_tampering_is_rejected(self):
        f = self.f
        f.location["omitted_sha256"] = "0" * 64
        self._refresh()
        with self.assertRaisesRegex(ValueError, "omission projection"):
            join.check(f.data, f.house, f.views)

    def test_changed_mapping_cannot_credit_another_record(self):
        self.f.mapping["digest"] = "0" * 64
        self._refresh()
        with self.assertRaisesRegex(ValueError, "assignment differs"):
            self._run("missing")

    def test_unicode_retains_whitespace_and_omission_origins(self):
        whole, kept, origins, meta = join._project(section("e<ref>x</ref>\u0301 \u00a8"))
        self.assertEqual(kept, "e\u0301 \u00a8")
        self.assertEqual(list(origins), [0, 2, 3, 4])
        first, last = join._support(
            "é \u0308", [[0, 1], [2, 3]], whole, origins, meta["normalization"]
        )
        self.assertEqual(first["omitted_parsed_characters_in_extent"], 1)
        self.assertEqual(last["removed_normalized_whitespace_edges"], 1)
        self.assertEqual(first["parsed_chars"], [0, 3])
        self.assertEqual(last["parsed_chars"], [4, 5])

    def test_projection_of_ligature_tracks_partial_support(self):
        whole, _, origins, meta = join._project(section("A\ufb03B"))
        targets = join._support(
            "AffiB", [[0, 1], [1, 2], [2, 4], [4, 5]], whole, origins, meta["normalization"]
        )
        self.assertEqual(
            [t["mode"] for t in targets],
            [
                "exact_contiguous",
                "unicode_support_partial",
                "unicode_support_partial",
                "exact_contiguous",
            ],
        )
        self.assertFalse(targets[1]["origin_outputs_closed"])
        self.assertEqual(targets[1]["parsed_chars"], targets[2]["parsed_chars"])


if __name__ == "__main__":
    unittest.main()
