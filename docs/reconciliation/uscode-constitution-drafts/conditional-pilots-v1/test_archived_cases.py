"""Offline checks for the draft viewer. Run directly alongside the three archives and reader."""
from pathlib import Path
from tempfile import TemporaryDirectory
import copy
import json
import unittest
import sys
sys.path.insert(0, str(Path(__file__).resolve().parent))
import pilot_review as p


class TestArchivedCases(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.index, cls.files = p.index_and_bodies()
        cls.read = staticmethod(p.reader(cls.index, cls.files))
        cls.targets = p.targets(cls.read)
        cls.scores = p.audit(cls.read)

    def test_13_dataset_and_8_model_inventories(self):
        d = self.index["repositories"]["dataset"]["paths"]
        m = self.index["repositories"]["model"]["paths"]
        self.assertEqual((len(d), len(m)), (1275, 1436))
        self.assertEqual(sum(k.endswith(".lean") for k in d), 210)
        self.assertEqual(sum(k.endswith(".lean") for k in m), 1223)
        self.assertEqual(sum(k.endswith(".lean.gz") for k in m), 6)
        self.assertEqual(sum(r["archive"] is None for r in m.values()), 53)
        self.assertEqual(sum(k.endswith(".olean") for k in d), 3)
        self.assertEqual(len(self.files), 2658)

    def test_guard_projects_spelling(self):
        guards, full = self.targets["guard"], self.targets["full"]
        self.assertEqual((len(guards), len(full)), (161, 461))
        self.assertTrue({r["id"] for r, _, _ in guards} < {r["id"] for r, _, _ in full})
        self.assertEqual(sum(r["lean"] != t for r, _, t in guards), 38)

    def test_both_stages_counted_independently(self):
        s = self.scores[0]
        self.assertEqual((s["encode_exact"], s["decode_exact"], s["both_exact"]), (64, 55, 44))
        self.assertEqual((s["encode_roundtrip"], s["encode_hidden"], s["return_via_unprojected_only"]), (46, 2, 2))
        self.assertEqual((s["decode_roundtrip"], s["decode_hidden"]), (61, 17))
        self.assertEqual(s["rows"], 161)

    def test_extra_words_can_disappear_on_return(self):
        rows = self.targets["full"]
        index = next(i for i,(r, *_rest) in enumerate(rows) if r["id"] == "usc46.xml:5762:0")
        _, text, term = rows[index]
        view = self.read(p.FEEDBACK+"decode")[index]["outputs"]["ordinal-ce"]
        first = p.prediction(view["free"], term, "free", "ordinal")
        self.assertEqual(text.count("terms have been approved"), 1)
        self.assertEqual(first.count("terms have been approved"), 2)
        self.assertFalse(view["free"]["phrase_order_preserved"])
        self.assertEqual(p.prediction(view["cycle"], first, "cycle", "ordinal"), term)

    def test_exposed_runs_remain_separate(self):
        self.assertEqual(len(self.scores), 46)
        self.assertEqual(sum(row["rows"] for row in self.scores), 11006)
        self.assertEqual(sum(row.get("encode_hidden", 0) for row in self.scores), 5)
        self.assertEqual(sum(row.get("decode_hidden", 0) for row in self.scores), 112)
        self.assertEqual(sum(row.get("return_via_unprojected_only", 0) for row in self.scores), 5)
        self.assertEqual(sum(row.get("encode_legacy_difference", 0) + row.get("decode_legacy_difference", 0)
                             for row in self.scores), 40)
        self.assertEqual(self.scores, json.loads((p.BASE_DIR / "scores.json").read_text("utf-8")))

    def test_prediction_rejects_inconsistent_status_or_input(self):
        source = self.targets["full"][0][1]
        sample = self.read(p.FEEDBACK + "encode")[0]["outputs"]["ordinal-blend"]["free"]
        self.assertTrue(p.prediction(sample, source, "free", "ordinal"))
        for change in (dict(input_sha256="0" * 64), dict(target_access=True), dict(target_access=0),
                       dict(ended=False), dict(generated=1), dict(numbering="sorted"),
                       dict(tokens=[None]), dict(status="invalid_prediction"), dict(value="")):
            with self.subTest(change=change), self.assertRaises(ValueError):
                p.prediction(dict(sample, **change), source, "free", "ordinal")

    def test_observation_rejects_missing_or_mismatched_return(self):
        row = self.read(p.C + "wide-pred-encode")[35]
        item = self.targets["guard"][35]
        args = (35, item[1], ("balanced", "ce"), ("free", "rule", "ranked"), True, False)
        self.assertEqual(p.observe(row, *args)["balanced"]["free"], item[0]["lean"])
        for fault in ("index", "digest", "method", "arm", "parent", "cycle", "cycle_access", "child"):
            edited = copy.deepcopy(row)
            arm = edited["outputs"]["balanced"]
            if fault == "index":
                edited["i"] = True
            if fault == "digest":
                edited["input_sha256"] = p.digest(item[2])
            if fault == "method":
                del arm["ranked"]
            if fault == "arm":
                del edited["outputs"]["ce"]
            if fault == "parent":
                arm["free"]["value"] = item[2]
            if fault == "cycle":
                del arm["cycle"]
            if fault == "cycle_access":
                arm["cycle"]["target_access"] = True
            if fault == "child":
                arm["cycle"]["input_sha256"] = p.digest(item[2])
            with self.subTest(fault=fault), self.assertRaises(ValueError):
                p.observe(edited, *args)

    def test_same_spelling_is_not_a_substitute_for_source_identity(self):
        for field in ("row", "src", "dest", "id", "cluster"):
            def altered(name):
                rows = self.read(name)
                if name == p.BASE + "subjects":
                    rows[0][field] = False if field == "row" else rows[1][field]
                return rows
            with self.subTest(field=field), self.assertRaises(ValueError):
                p.targets(altered)

    def test_saved_case_is_cross_checked(self):
        for change in ("wrong_record", "changed_reference", "missing", "false_flag"):
            def altered(name):
                rows = self.read(name)
                if name == p.SCORES[0] and change == "wrong_record":
                    rows[0]["source_sha256"] = rows[1]["source_sha256"]
                if name == p.VALID and change == "changed_reference":
                    rows[35]["term"] = rows[35]["lean"]
                if name == p.SCORES[2] and change == "missing":
                    rows.pop()
                if name == p.SCORES[2] and change == "false_flag":
                    rows[35]["arms"]["free.balanced"]["encode"]["exact"] = True
                return rows
            with self.subTest(change=change), self.assertRaises(ValueError):
                p.audit(altered)

    def test_readers_refuse_ambiguous_and_modified_data(self):
        for raw in (b'{"row":1,"row":2}', b'{"loss":NaN}'):
            with self.assertRaises(ValueError):
                p.parse(raw)
        with TemporaryDirectory() as root:
            file = Path(root) / "changed.zip"
            original = (p.BASE_DIR / "clauses.zip").read_bytes()
            file.write_bytes(b"X" + original[1:])
            with self.assertRaises(ValueError):
                p.checked(file, len(original), p.fingerprint(original))

    def test_no_merge_or_path_escape(self):
        for bad in ("/outside", "one/..", "a/b/../c", "a//b", r"one\two/x", "one/./two", "x/a."):
            with self.subTest(path=bad), self.assertRaises(ValueError):
                p.safe(bad)
        with TemporaryDirectory() as root:
            destination = Path(root) / "copy"
            p.restore(destination, {"dataset/example": b"first"})
            with self.assertRaises(FileExistsError):
                p.restore(destination, {"dataset/example": b"second"})
            self.assertEqual((destination/"dataset/example").read_bytes(), b"first")


if __name__ == "__main__":
    unittest.main()
