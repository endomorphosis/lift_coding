"""Synthetic Unicode checks requiring no corpus, archive, network or native jobs."""

import json
import random
import unicodedata as ud
import unittest
from itertools import count

from scripts.autoformalization_unicode import CorrespondenceError, support, trace_nfkc


class UnicodeCorrespondenceTests(unittest.TestCase):
    def trace(self, text, origins=None):
        return trace_nfkc(
            text,
            range(len(text)) if origins is None else origins,
            unicode_version=ud.unidata_version,
        )

    def map(self, whole, source=None, origins=None, spans=None):
        origins = list(range(len(whole))) if origins is None else origins
        retained = "".join(whole[i] for i in origins)
        source = ud.normalize("NFKC", retained) if source is None else source
        spans = [[0, len(source)]] if spans is None else spans
        return support(source, spans, whole, origins, unicode_version=ud.unidata_version)

    def test_canonical_composition(self):
        trace = self.trace("e\u0301")
        self.assertEqual(trace.tokens, (("\u00e9", (0, 1)),))
        result = self.map("e\u0301")[0]
        self.assertEqual(result["mode"], "unicode_support")
        self.assertEqual(result["composed_outputs"], 1)
        self.assertFalse(result["raw_extent_equal"])

    def test_cross_character_reordering(self):
        trace = self.trace("a\u0315\u0300")
        self.assertEqual(trace.tokens, (("\u00e0", (0, 2)), ("\u0315", (1,))))
        result = self.map("a\u0315\u0300", spans=[[0, 1], [1, 2]])
        self.assertEqual(result[0]["unselected_retained_nonspace_in_extent"], 1)
        self.assertEqual(result[0]["mode"], "unicode_support")
        self.assertEqual(result[1]["mode"], "exact_contiguous")

    def test_equal_combining_class_blocks_composition(self):
        text = "A\u0305\u0301"
        self.assertEqual(self.trace(text).normalized, text)
        self.assertEqual(self.map(text)[0]["mode"], "exact_contiguous")

    def test_lower_combining_class_does_not_block(self):
        self.assertEqual(self.trace("A\u0334\u0301").tokens, (("\u00c1", (0, 2)), ("\u0334", (1,))))

    def test_leading_marks_are_reordered(self):
        self.assertEqual(
            self.trace("\u0315\u0300a").tokens,
            (("\u0300", (1,)), ("\u0315", (0,)), ("a", (2,))),
        )

    def test_hangul_composes_zero_class_jamo(self):
        self.assertEqual(self.trace("\u1100\u1161\u11a8").tokens, (("\uac01", (0, 1, 2)),))

    def test_halfwidth_katakana_composes(self):
        self.assertEqual(self.trace("\uff76\uff9e").tokens, (("\u30ac", (0, 1)),))

    def test_composition_exclusion_stays_decomposed(self):
        text = "\u0915\u093c"
        self.assertEqual(self.trace(text).normalized, text)

    def test_compatibility_and_composition_combine(self):
        self.assertEqual(self.trace("\u017f\u0307").tokens, (("\u1e61", (0, 1)),))

    def test_ligature_partial_views_keep_shared_origin(self):
        trace = self.trace("\ufb03")
        self.assertEqual(trace.tokens, (("f", (0,)), ("f", (0,)), ("i", (0,))))
        results = self.map("\ufb03", spans=[[0, 1], [1, 3]])
        self.assertTrue(all(r["mode"] == "unicode_support_partial" for r in results))
        self.assertEqual([r["shared_origin_outputs_outside_view"] for r in results], [2, 1])
        self.assertEqual(self.map("\ufb03")[0]["mode"], "unicode_support")

    def test_removed_normalized_whitespace_keeps_origin(self):
        trace = self.trace("\u00a8")
        self.assertEqual(trace.tokens, ((" ", (0,)), ("\u0308", (0,))))
        result = self.map("\u00a8", source="\u0308")[0]
        self.assertEqual(result["removed_normalized_whitespace_edges"], 1)
        self.assertEqual(result["mode"], "unicode_support")

    def test_omitted_xml_content_is_not_mapped(self):
        whole = "A[hidden]B"
        result = self.map(whole, source="AB", origins=[0, len(whole) - 1])[0]
        self.assertEqual(result["mode"], "nonspace_support")
        self.assertEqual(result["omitted_parsed_characters_in_extent"], len(whole) - 2)
        self.assertFalse(result["raw_extent_equal"])

    def test_omitted_text_inside_composition_extent_is_explicit(self):
        whole = "e[hidden]\u0301"
        result = self.map(whole, origins=[0, len(whole) - 1])[0]
        self.assertEqual(result["mode"], "unicode_support")
        self.assertEqual(result["omitted_parsed_characters_in_extent"], len(whole) - 2)

    def test_ascii_views_at_changed_site_can_be_exact(self):
        results = self.map("ABC\ufb03", source="ABCffi", spans=[[0, 3], [3, 6]])
        self.assertEqual([r["mode"] for r in results], ["exact_contiguous", "unicode_support"])

    def test_whitespace_mismatch_is_nonspace_support(self):
        result = self.map("A\tB", source="A B")[0]
        self.assertEqual(result["mode"], "nonspace_support")
        self.assertEqual(result["unmapped_source_whitespace"], 1)

    def test_utf8_offsets_address_parsed_text(self):
        result = self.map("\u00e9\u1f00", spans=[[1, 2]])[0]
        self.assertEqual(result["parsed_chars"], [1, 2])
        self.assertEqual(result["parsed_utf8"], [2, 5])

    def test_normalization_projection_mismatch_fails_closed(self):
        with self.assertRaisesRegex(CorrespondenceError, "projection-mismatch"):
            self.map("\ufb03", source="ffl")

    def test_invalid_origins_and_version_fail_closed(self):
        for origins in ([1, 0], [0, 0], [-1, 1], [True, 1]):
            with self.subTest(origins=origins), self.assertRaises(CorrespondenceError):
                self.trace("ab", origins)
        with self.assertRaisesRegex(CorrespondenceError, "unicode-version"):
            trace_nfkc("a", [0], unicode_version="unavailable")

    def test_limits_and_span_validation_fail_closed(self):
        with self.assertRaisesRegex(CorrespondenceError, "character-limit"):
            trace_nfkc("ab", [0, 1], unicode_version=ud.unidata_version, character_limit=1)
        for spans in ([[0, 2], [1, 2]], [[True, 2]], [[0, 3]], [[0, 0]]):
            with self.subTest(spans=spans), self.assertRaises(CorrespondenceError):
                self.map("ab", spans=spans)

    def test_unbounded_origin_iterable_is_consumed_boundedly(self):
        with self.assertRaisesRegex(CorrespondenceError, "origin-limit"):
            self.trace("a", count())
        with self.assertRaisesRegex(CorrespondenceError, "origin-limit"):
            support("a", [[0, 1]], "a", count(), unicode_version=ud.unidata_version)

    def test_decomposition_limit_is_independent(self):
        with self.assertRaisesRegex(CorrespondenceError, "decomposed-character-limit"):
            trace_nfkc("\ufb03", [0], unicode_version=ud.unidata_version, decomposition_limit=2)

    def test_seeded_combining_sequences_match_builtin(self):
        randomizer = random.Random(20261226)
        chars = list("Aaex ") + [chr(c) for c in range(0x300, 0x370)]
        chars += ["\ufb03", "\u00a8", "\u1100", "\u1161", "\u11a8", "\uff76", "\uff9e"]
        for _ in range(2500):
            text = "".join(randomizer.choices(chars, k=randomizer.randrange(1, 25)))
            self.assertEqual(self.trace(text).normalized, ud.normalize("NFKC", text))

    def test_seeded_unicode_samples_match_builtin(self):
        randomizer = random.Random(20261227)
        for _ in range(2500):
            points = [randomizer.randrange(0x110000) for _ in range(randomizer.randrange(1, 12))]
            text = "".join(chr(c) for c in points if not 0xD800 <= c <= 0xDFFF)
            self.assertEqual(self.trace(text).normalized, ud.normalize("NFKC", text))

    def test_outputs_do_not_contain_wording(self):
        result = self.map("ABC\ufb03", source="ABCffi", spans=[[0, 3], [3, 6]])
        body = json.dumps(result)
        self.assertNotIn("ABC", body)
        self.assertNotIn("ffi", body)
        self.assertTrue(all(r["inverse_unique"] is False for r in result))


if __name__ == "__main__":
    unittest.main()
