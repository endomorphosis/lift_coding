"""Bounded forward NFKC character provenance, using only the Python stdlib.

Offsets address parsed section text. The trace describes forward normalization
only and gives no inverse, serialized XML coordinates or legal interpretation.
The caller must supply EVERY retained character's original parsed-text offset,
including whitespace, and independently preserve all candidate section matches.
"""

from __future__ import annotations

import hashlib
import json
import unicodedata as ud
from bisect import bisect_left
from dataclasses import dataclass
from itertools import islice


class CorrespondenceError(ValueError):
    """No correspondence is returned when an input or trace check fails."""


def require(condition, reason):
    if not condition:
        raise CorrespondenceError(reason)


def _encode(value):
    return (
        json.dumps(value, sort_keys=True, separators=(",", ":"), ensure_ascii=True) + "\n"
    ).encode()


def _sha(body):
    return hashlib.sha256(body).hexdigest()


def _origins(values, limit):
    result = tuple(islice(values, limit + 1))
    require(len(result) <= limit, "retained-origin-limit")
    return result


@dataclass(frozen=True)
class Trace:
    normalized: str
    # Each normalized character has a tuple of possibly shared or reordered origins.
    tokens: tuple[tuple[str, tuple[int, ...]], ...]
    retained_origins: tuple[int, ...]
    unicode_version: str


def trace_nfkc(
    retained, origins, *, unicode_version, character_limit=262_144, decomposition_limit=1_000_000
):
    """Return a checked NFKC trace, retaining expansion and composition origins.

    Canonical ordering and composition are applied across input-character
    boundaries.  Each output token records a set of contributing input offsets.
    The caller controls the Unicode-version pin.  Resource bounds fail closed.
    """
    require(unicode_version == ud.unidata_version, "unicode-version-mismatch")
    require(type(retained) is str, "retained-text-required")
    require(type(character_limit) is int and character_limit > 0, "invalid-character-limit")
    require(
        type(decomposition_limit) is int and decomposition_limit > 0,
        "invalid-decomposition-limit",
    )
    require(len(retained) <= character_limit, "retained-character-limit")
    origins = _origins(origins, len(retained))
    require(len(origins) == len(retained), "retained-origin-count")
    require(
        all(type(o) is int and o >= 0 for o in origins)
        and all(a < b for a, b in zip(origins, origins[1:], strict=False)),
        "retained-origins-not-strictly-ordered",
    )
    # Decompose first, then stable-sort each nonstarter sequence.  Per-character
    # NFKC is insufficient: combining marks and Hangul compose across boundaries.
    ordered = []
    marks = []

    def flush():
        ordered.extend(sorted(marks, key=lambda t: ud.combining(t[0])))
        marks.clear()

    units = 0
    for char, origin in zip(retained, origins, strict=True):
        for decomposed in ud.normalize("NFKD", char):
            units += 1
            require(units <= decomposition_limit, "decomposed-character-limit")
            token = (decomposed, (origin,))
            if ud.combining(decomposed):
                marks.append(token)
            else:
                flush()
                ordered.append(token)
    flush()
    composed = []
    starter = None
    previous_ccc = 0
    for char, provenance in ordered:
        ccc = ud.combining(char)
        if starter is not None and (previous_ccc < ccc or previous_ccc == 0):
            candidate = ud.normalize("NFC", composed[starter][0] + char)
            if len(candidate) == 1:
                old = composed[starter][1]
                composed[starter] = (candidate, tuple(sorted(set(old).union(provenance))))
                # A composed character is not a blocking intervening mark.
                continue
        if ccc == 0:
            starter = len(composed)
        composed.append((char, provenance))
        previous_ccc = ccc
    normalized = "".join(char for char, _ in composed)
    require(normalized == ud.normalize("NFKC", retained), "nfkc-trace-disagrees")
    return Trace(normalized, tuple(composed), origins, unicode_version)


def support(
    text,
    spans,
    whole,
    origins,
    *,
    unicode_version,
    character_limit=262_144,
    decomposition_limit=1_000_000,
):
    """Map AP1 character spans to a checked forward normalization relation.

    ``origins`` includes every retained parsed-text character, BEFORE whitespace
    removal.  ``spans`` may contain additional AP1 fields after the first two.
    Returned objects contain only counts, offsets, hashes and scope flags.

    Exactness requires literal parsed-text equality plus closed one-to-one
    identity support. Unicode support never claims literal byte identity. Partial
    expansion support is explicit. Candidate ambiguity is the caller's concern.
    """
    require(type(text) is str and type(whole) is str, "source-and-parsed-text-required")
    require(type(character_limit) is int and character_limit > 0, "invalid-character-limit")
    require(len(text) <= character_limit and len(whole) <= character_limit, "input-character-limit")
    origins = _origins(origins, len(whole))
    require(
        all(type(o) is int and 0 <= o < len(whole) for o in origins),
        "origin-outside-parsed-text",
    )
    retained = "".join(whole[o] for o in origins)
    trace = trace_nfkc(
        retained,
        origins,
        unicode_version=unicode_version,
        character_limit=character_limit,
        decomposition_limit=decomposition_limit,
    )
    projected = [(char, provenance) for char, provenance in trace.tokens if not char.isspace()]
    nonspace = [(i, char) for i, char in enumerate(text) if not char.isspace()]
    require(
        len(projected) == len(nonspace)
        and all(a[0] == b[1] for a, b in zip(projected, nonspace, strict=True)),
        "source-normalization-projection-mismatch",
    )
    source_indices = [i for i, _ in nonspace]
    uses = {}
    removed = {}
    for i, (_, provenance) in enumerate(projected):
        for origin in provenance:
            uses.setdefault(origin, []).append(i)
    for char, provenance in trace.tokens:
        if char.isspace():
            for origin in provenance:
                removed[origin] = removed.get(origin, 0) + 1
    byte_offsets = [0]
    for char in whole:
        byte_offsets.append(byte_offsets[-1] + len(char.encode()))
    output = []
    last_stop = 0
    for span in spans:
        require(type(span) in (tuple, list) and len(span) >= 2, "invalid-span")
        a, b = span[:2]
        require(
            type(a) is int and type(b) is int and last_stop <= a < b <= len(text),
            "unordered-or-invalid-source-span",
        )
        last_stop = b
        first = bisect_left(source_indices, a)
        stop = bisect_left(source_indices, b)
        require(first < stop, "empty-nonspace-view")
        selected = projected[first:stop]
        raw_positions = sorted({o for _, provenance in selected for o in provenance})
        start, end = raw_positions[0], raw_positions[-1] + 1
        edges = [[s, list(t[1])] for (s, _), t in zip(nonspace[first:stop], selected, strict=True)]
        outside = sum(sum(i < first or i >= stop for i in uses[origin]) for origin in raw_positions)
        closed = outside == 0
        identity = all(
            len(provenance) == 1 and whole[provenance[0]] == source_char
            for (_, source_char), (_, provenance) in zip(
                nonspace[first:stop], selected, strict=True
            )
        )
        offsets = [provenance[0] for _, provenance in selected]
        increasing = all(x < y for x, y in zip(offsets, offsets[1:], strict=False))
        literal = whole[start:end] == text[a:b]
        if identity and increasing and closed:
            mode = "exact_contiguous" if literal else "nonspace_support"
        else:
            mode = "unicode_support" if closed else "unicode_support_partial"
        retained_count = bisect_left(origins, end) - bisect_left(origins, start)
        selected_set = set(raw_positions)
        unselected_nonspace = sum(
            not whole[o].isspace() and o not in selected_set
            for o in origins[bisect_left(origins, start) : bisect_left(origins, end)]
        )
        result = {
            "mode": mode,
            "parsed_chars": [start, end],
            "parsed_utf8": [byte_offsets[start], byte_offsets[end]],
            "nonspace_characters": stop - first,
            "contributing_parsed_characters": len(raw_positions),
            "relation_edges": sum(len(t[1]) for t in selected),
            "relation_sha256": _sha(_encode(edges)),
            "view_sha256": _sha(text[a:b].encode()),
            "target_extent_sha256": _sha(whole[start:end].encode()),
            # Closure applies only to the selected origin outputs. Other text
            # may occur within the bounding extent.
            "origin_outputs_closed": closed,
            "shared_origin_outputs_outside_view": outside,
            "composed_outputs": sum(len(t[1]) > 1 for t in selected),
            "expanded_origins": sum(len(uses[o]) > 1 for o in raw_positions),
            "removed_normalized_whitespace_edges": sum(removed.get(o, 0) for o in raw_positions),
            "omitted_parsed_characters_in_extent": end - start - retained_count,
            "unselected_retained_nonspace_in_extent": unselected_nonspace,
            "unmapped_source_whitespace": (
                0 if mode == "exact_contiguous" else b - a - (stop - first)
            ),
            "raw_extent_equal": literal,
            "forward_normalization_relation": True,
            "inverse_unique": False,
        }
        if identity and increasing:
            runs = []
            for (s, _), t in zip(nonspace[first:stop], offsets, strict=True):
                if runs and runs[-1][1] == s and runs[-1][3] == t:
                    runs[-1][1] += 1
                    runs[-1][3] += 1
                else:
                    runs.append([s, s + 1, t, t + 1])
            result["support_runs"] = len(runs)
            result["support_sha256"] = _sha(_encode(runs))
        output.append(result)
    return output
