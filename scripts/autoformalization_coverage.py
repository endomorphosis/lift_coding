#!/usr/bin/env python3
"""Replay the archived US Code coordinates, passage gaps and lexical links offline."""

from __future__ import annotations

import argparse
import gzip
import hashlib
import json
import os
import re
import sys
import tempfile
import zlib
from collections import Counter, defaultdict
from contextlib import contextmanager
from io import BytesIO
from pathlib import Path

if __package__:
    from . import autoformalization_bundle as bundle
else:
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    import autoformalization_bundle as bundle

catalog = bundle.catalog
av = bundle.av
same = bundle.same
require = av.require
DEFAULT = bundle.DEFAULT.with_name("autoformalization-coverage.json")
SERIES = {
    "lw": "lexical-replay-v1",
    "ap": "passage-ledger-v1",
    "shape": "structure-v2",
    **{k: bundle.SERIES[k] for k in ("tape", "templates", "sites", "references")},
}
SCHEMAS = {
    "lw": "statutes-and-constitution-lossless-wording/v1",
    "ap": "lean-ap1-physical-candidates/v1",
    "shape": "lean-address-and-list-projection/v2",
}
PACKED = {
    "lw": ("commands.gzip", "edition/coordinates.gzip", "edition/rows.gzip"),
    "ap": ("commands.gzip", "edition/coordinates.gzip"),
}
ROLES = ("train", "validation", "holdout", "canary")
POINT = "us/pl/119/102"
CLAIMS = (
    "source_cid",
    "source_checksum",
    "official_source_url",
    "package_id",
    "granule_id",
    "release_point",
    "verification_result",
    "acquisition_time",
    "observed_at",
    "effective_date",
    "admission_status",
    "admission_reason",
)
LANGUAGES = (
    "mental",
    "modalChain",
    "topic",
    "status",
    "predication",
    "modal",
    "designation",
    "coordinated",
    "construction",
    "ground",
    "definition",
    "compoundDefinition",
    "appropriation",
)
PARTS = tuple(f"u{i:02}" for i in range(80))
HEX = re.compile("[0-9a-f]{64}")
LEDGER_FIELDS = (
    "row",
    "entry_cid",
    "partition",
    "title",
    "ordinal",
    "byte_start",
    "byte_stop",
    "sha256",
    "ap1_kind",
    "ap1_languages",
    "structure",
    "markers",
    "relation_cue",
    "definition_candidates",
    "lexical_locations",
    "competing_locations",
    "lexical_links",
    "ap1_term_sha256",
)


def resolve(selection, releases):
    previous = av.parse(bundle.DEFAULT.read_bytes())
    require(
        set(selection) == {"schema", "source", "manifest", "roles"}
        and selection["schema"] == "autoformalization-coverage/v1"
        and set(selection["roles"]) == set(SERIES)
        and selection["source"] == previous["source"]
        and selection["manifest"] == previous["manifest"],
        "wrong coverage selection or edition",
    )
    for role in SERIES.keys() & bundle.SERIES.keys():
        same(selection["roles"][role], previous["roles"][role], "bundle generation changed")
    return {
        k: bundle._pin(k, suffix, selection["roles"][k], releases) for k, suffix in SERIES.items()
    }


def _lineage(selection, roles, data):
    headers = {}
    for role, pin in roles.items():
        bundle._inventory(data.folders[role], data.members[role])
        meta = bundle._payloads(
            data, role, pin, schema=SCHEMAS.get(role), packed=PACKED.get(role, ())
        )
        require(
            meta["edition"] == selection["source"]
            and meta["heldout_included"] is True
            and meta["legal_authority"] is False
            and meta["compiler"] == "leanprover/lean4:v4.34.1"
            and meta["elf"] == headers.get("lw", meta)["elf"],
            "incompatible source, compiler or scope",
        )
        headers[role] = meta
    lw, ap, shape, tape = (headers[k] for k in ("lw", "ap", "shape", "tape"))
    bundle._false(
        lw, "heldout_evaluation", "supervision_authorized", "model_outputs", "corpus_trainable"
    )
    bundle._false(ap, "heldout_scored", "model_outputs", "corpus_trainable")
    bundle._false(shape, "formalized", "heldout_evaluated", "model_selection")
    addr = "edition/coordinates.gzip"
    require(
        lw["release"] == ap["point"] == shape["point"] == POINT
        and lw["physical"] == ap["physical"] == bundle._hash(lw, addr) == bundle._hash(ap, addr)
        and ap["previous_revision"] == roles["lw"]["revision"]
        and shape["preceding"] == roles["ap"]["revision"]
        and tape["preceding"] == roles["shape"]["revision"],
        "wrong coordinates or predecessor",
    )
    for child, field, parent, member in (
        (ap, "prior_index", "lw", "previous"),
        (shape, "lw", "lw", "lexical"),
        (shape, "ap1", "ap", "ap1"),
        (tape, "lw", "lw", "lexical"),
        (tape, "structural_index", "shape", "structural"),
    ):
        require(
            child[field]
            == roles[parent]["index"]
            == bundle._hash(child, member + "/index.json.gz"),
            "wrong parent index",
        )
    same(lw["assignment"], ap["assignment"], "physical assignments differ")
    wording = data.document("lw", "report.json")
    passages = data.document("ap", "report.json")
    _ap_jobs(data, ap, passages)
    structure = data.document("shape", "summary.json")
    clauses = data.document("tape", "summary.json")
    require(
        wording["point"] == passages["release_point"] == POINT
        and wording["release"] == passages["revision"] == selection["source"]
        and wording["reader"] == bundle._hash(lw, "IPFSLogic/USCode/Wording.lean")
        and wording["original"] == lw["physical"]
        and lw["report"] == bundle._hash(lw, "report.json")
        and ap["report"] == bundle._hash(ap, "report.json") == structure["prior"]
        and clauses["prior"] == bundle._hash(shape, "summary.json")
        and clauses["vocabulary"] == bundle._hash(tape, "vocabulary.bin")
        and shape["plan"] == structure["plan"] == bundle._hash(shape, "selection.json")
        and tape["plan"] == clauses["plan"] == bundle._hash(tape, "selection.json")
        and wording["complete_replay"] is True
        and passages["exact_bytes_recovered"] is True
        and tuple(passages["language_order"]) == LANGUAGES
        and sorted(lw["assignment"])
        == sorted(wording["partitions"])
        == sorted(passages["files"])
        == list(PARTS)
        and sorted(structure["files"]) == [f"j{i:02}" for i in range(40)],
        "missing parts or inconsistent reports",
    )
    bundle._false(
        wording,
        "evaluated_heldout",
        "training",
        "authority_to_train",
        "model_execution",
        "legal_accuracy_measured",
        "semantic_interpretation",
        "statutory_validity_decided",
    )
    bundle._false(
        passages,
        "heldout_evaluated",
        "authority_to_train",
        "model_inputs",
        "formalized",
        "semantic_acceptance",
        "legal_equivalence",
        "full_us_code_completeness",
        "source_meaning_reviewed",
    )
    for meta in (structure, clauses):
        bundle._false(
            meta,
            "training",
            "formalized",
            "legal_authority",
            "heldout_evaluated",
            "proof_authority",
            "source_meaning_reviewed",
        )
    addresses = bundle._code(selection, roles, headers, data)
    return lw, wording, passages, structure, clauses, addresses


def _ap_jobs(data, header, passages):
    """Check archived observation pairs. The interrupted attempt contributes no credit."""
    jobs = data.document("ap", "commands.gzip")["jobs"]
    same(passages["jobs"], header["jobs"], "AP1 jobs changed")
    same({k: item["ids"] for k, item in jobs.items()}, header["jobs"], "wrong AP1 receipts")
    excluded = passages["excluded_incomplete"]
    require(
        excluded["attempt"] == "apvolumegopen"
        and excluded["credit"] is False
        and excluded["attempt"] not in jobs
        and "apvolumegagainopen" in jobs
        and header["entry"]
        == bundle._hash(header, "InspectPassages.lean")
        == passages["software"]["application"]
        and passages["products"]["receipts"] == bundle._hash(header, "commands.gzip")
        and passages["projection"] == header["physical"],
        "wrong AP1 run",
    )
    for item in jobs.values():
        require(
            item["compiler"] == header["compiler"]
            and item["elf"] == header["elf"]
            and item["exit"] == item["external_calls"] == 0
            and all(
                item[k] is True
                for k in (
                    "guarded",
                    "success",
                    "resource_released",
                    "source_unchanged",
                    "workspace_empty",
                )
            ),
            "unverified AP1 job",
        )
    objects = {
        path[8:-3]: meta["sha256"]
        for path, meta in header["files"].items()
        if path.startswith("objects/") and path.endswith(".olean.gz")
    }
    require(
        len(objects) == 47
        and sorted(p for group in header["routes"].values() for p in group) == list(PARTS),
        "wrong AP1 object set or route coverage",
    )
    for route, parts in header["routes"].items():
        assigned = {p: header["assignment"][p] for p in parts}
        for suffix, direction in (("open", "encode"), ("back", "decode")):
            name = route + suffix
            item = jobs[name]
            same(
                item["exposure"],
                dict(
                    assignments=assigned,
                    totals=_sum(assigned),
                    authority_to_train=False,
                    heldout_evaluated=False,
                    heldout_source=True,
                    model_inputs=False,
                    structural_only=True,
                    includes_encoded_heldout=direction == "decode",
                    direction=direction,
                ),
                "wrong exposure",
            )
            for part, report in zip(parts, item["reports"], strict=True):
                desc = passages["files"][part]
                require(
                    desc[direction + "_key"] == f"uscode/bridge/lean/{name}/{part}",
                    "wrong packet lineage",
                )
                start, stop = desc["source"]["sha256"], desc["ap1_sha256"]
                if direction == "decode":
                    start, stop = stop, start
                same(
                    report["inputs"],
                    {**objects, "InspectPassages.lean": header["entry"], "input.bin": start},
                    "different AP1 inputs",
                )
                same(report["products"], {part + ".bin": stop}, "wrong AP1 output")
                obs = report["observation"]
                require(
                    obs["command"]
                    == [
                        "lean",
                        "-j1",
                        "--run",
                        "InspectPassages.lean",
                        direction,
                        "input.bin",
                        part + ".bin",
                    ]
                    and report["exit"] == obs["returncode"] == 0
                    and report["cleanup"] is True
                    and obs["workspace_cleaned"] is True
                    and obs["stdout"] == "complete\n"
                    and report["stdout"] == av.sha(obs["stdout"].encode())
                    and HEX.fullmatch(report["receipt"]),
                    "incomplete AP1 observation",
                )
                bundle._false(
                    obs,
                    "cancelled",
                    "output_truncated",
                    "resource_exhausted",
                    "timed_out",
                    "unavailable",
                    "workspace_limit_exceeded",
                )
    same(_sum(header["assignment"]), header["roles"], "wrong AP1 role totals")


def _packet_store(root, snapshot):
    root = Path(root).expanduser().absolute()
    require(
        root.resolve() == root
        and (root / "objects").is_dir()
        and not (root / "objects").is_symlink(),
        "missing or redirected version registry",
    )
    db = av.Versions(root)
    pinned = db.snapshot(snapshot)
    require(pinned["id"] and HEX.fullmatch(pinned["id"]), "no registered snapshot")
    return db, pinned


def _products(local, spec):
    db, snapshot = local

    def read(key, size, digest):
        item = db.resolve(spec[key], snapshot=snapshot, check=True)["artifact"]
        require(
            item["kind"] == "file" and item["bytes"] == size and item["sha256"] == digest,
            "local AP1 output differs from the archived producer",
        )
        target = Path(item["path"])
        return _local(target.parent, target.name, size, digest)

    return (
        read("encode_key", spec["ap1_bytes"], spec["ap1_sha256"]),
        read("decode_key", spec["source"]["bytes"], spec["source"]["sha256"]),
    )


def _terms(products, source, row):
    """Cross-check local AP1 wire fields and the exact stored reverse output."""
    encoded, reverse = products
    _, _, _, at, start, limit, spans = row
    require(reverse[at : at + len(source) + 1] == source + b"\0", "wrong AP1 inverse")
    require(
        encoded[start : spans[0][4]] == b"AP1\0" + str(len(spans)).encode() + b"\0"
        and limit == spans[-1][5],
        "AP1 frame",
    )
    previous = 0
    result = []
    for _, _, lo, hi, first, stop, tag, labels in spans:
        fields = list(_frames(encoded[first:stop]))
        require(fields[:2] == [source[previous:lo], tag.encode()], "wrong AP1 whitespace or status")
        if tag == "T":
            require(
                fields[2] == str(len(labels)).encode()
                and fields[3::2] == [name.encode() for name in labels]
                and len(fields[4::2]) == len(labels),
                "wrong AP1 alternatives",
            )
            for term in fields[4::2]:
                require(
                    0 < len(term) <= 18000 and term.decode().encode() == term, "invalid AP1 term"
                )
            result.append([av.sha(term) for term in fields[4::2]])
        else:
            require(fields[2:] == [source[lo:hi]], "wrong AP1 literal")
            result.append([])
        previous = hi
    return result


def _local(root, filename, size, sha):
    path = root / filename
    require(
        path.resolve(strict=True) == path and path.is_file() and path.stat().st_size == size,
        "unexpected local source file",
    )
    with path.open("rb") as stream:
        raw = stream.read(size + 1)
    require(len(raw) == size and av.sha(raw) == sha, "GraphRAG file digest mismatch")
    return raw


def _corpus(root, selection):
    """Read only the 16 physical corpus files. Never infer the roles from their contents."""
    try:
        import pyarrow.parquet as pq
    except ImportError as exc:
        raise ValueError("--graphrag needs PyArrow in the active Python environment") from exc
    root = Path(root).expanduser().absolute()
    manifest = av.parse(_local(root, "manifest.json", 852161, selection["manifest"]))
    parts = [spec for spec in manifest["artifacts"] if spec["family"] == "corpus"]
    require(len(parts) == 16, "missing physical shards")
    for i, spec in enumerate(parts):
        member = f"data/corpus/part-{i:06}.parquet"
        require(
            spec["relative_path"] == member and spec["schema_id"] == "uscode-corpus-row/v1",
            "wrong GraphRAG shard",
        )
        raw = _local(root, member, spec["size_bytes"], spec["sha256"])
        part = pq.ParquetFile(BytesIO(raw))
        require(part.metadata.num_rows == spec["row_count"], "wrong GraphRAG row count")
        for batch in part.iter_batches(batch_size=256, use_threads=False):
            yield from batch.to_pylist()


def _match_record(row, coordinate, source):
    doc = av.parse(row["record_json"].encode())
    # The physical claims digest preserves UTF-8 in non-ASCII URL components.
    claims = {name: doc.get(name) for name in CLAIMS}
    require(
        coordinate[0] == row["entry_cid"] == doc["entry_cid"]
        and row["legal_id"] == doc["legal_id"]
        and row["family"] == doc["family"] == "corpus"
        and doc["release_point"] == POINT
        and re.fullmatch(r"[1-9][0-9]?a?", doc["title"])
        and coordinate[3] == row["record_sha256"] == av.sha(row["record_json"].encode())
        and coordinate[10] == av.sha(bundle.cohort._canonical(claims) + b"\n")
        and doc["text"].encode() == source,
        "GraphRAG record, claims or text differs",
    )
    return doc["title"]


def _coordinates(data):
    previous = ""
    for index, line in enumerate(BytesIO(data.read("lw", "edition/coordinates.gzip"))):
        a = json.loads(line)
        require(
            type(a) is list
            and len(a) == 11
            and re.fullmatch(r"sha256:[0-9a-f]{64}", a[0])
            and previous < a[0]
            and all(type(a[i]) is int for i in (1, 2, 5, 6, 8))
            and tuple(a[1:3]) == divmod(index, 4096)
            and all(HEX.fullmatch(a[i]) for i in (3, 4, 7, 10))
            and a[9] in ROLES,
            "invalid, repeated or reordered physical coordinate",
        )
        previous = a[0]
        yield a


def _frames(blob):
    require(blob.endswith(b"\0"), "unterminated frame")
    return iter(blob[:-1].split(b"\0"))


def _take(stream, message):
    value = next(stream, None)
    require(value is not None, message)
    return value


def _alphabet(source):
    definition = source.decode().split("def inventory :", 1)[1].split("structure Key", 1)[0]
    groups = re.findall(r"[(][.]([a-zA-Z]+),\s*\[([^]]+)\][)]", definition)
    tokens = {}
    for kind, words in groups:
        for word in re.findall(r'"([a-z]+)"', words):
            for form in (word, word.capitalize()):
                code = len(tokens) + 1
                tokens[form.encode()] = (code, kind)
    require(len(groups) == 16 and len(tokens) == 246, "unexpected LW1 inventory")
    return tokens, tuple(tokens)


WORD = re.compile(rb"[A-Za-z0-9_]+")
ESCAPE = re.compile(rb"\x1f(.)", re.DOTALL)


def _decode(term, alphabet, coordinate, receipt):
    """Check both directions, including the locations and case of all lexical marks."""
    lookup, ordered = alphabet

    def restore(escape):
        index = escape[1][0]
        require(1 <= index <= len(ordered), "invalid LW1 index")
        return ordered[index - 1]

    require(term.startswith(b"LW1\x1e"), "wrong LW1 header")
    source = ESCAPE.sub(restore, term[4:])
    text = source.decode()
    compact = "".join(text.split())
    require(
        source
        and not re.search(rb"[\x00-\x08\x0b-\x1f\x7f]", source)
        and coordinate[4:9]
        == [av.sha(source), len(text), len(source), av.sha(compact.encode()), len(compact)],
        "wording differs from physical record",
    )
    kinds = Counter()
    cursor = capitals = hits = fragments = 0
    canonical = bytearray(term[:4])
    for found in WORD.finditer(source):
        mark = lookup.get(found[0])
        if mark is None:
            continue
        code, kind = mark
        canonical.extend(source[cursor : found.start()])
        canonical.extend((31, code))
        fragments += cursor != found.start()
        cursor = found.end()
        capitals += code % 2 == 0
        hits += len(found[0])
        kinds[kind] += 1
    canonical.extend(source[cursor:])
    require(canonical == term, "noncanonical lexical marks")
    row = [
        av.sha(term),
        len(term),
        hits,
        len(source) - hits,
        fragments + (cursor < len(source)),
        sum(kinds.values()),
        capitals,
        kinds,
    ]
    same(row, receipt, "wrong lexical record")
    return text, source


def _lexical_counts():
    return dict(
        by_kind=Counter(),
        with_kind=Counter(),
        records=0,
        plain_bytes=0,
        binary_bytes=0,
        identified_bytes=0,
        literal_bytes=0,
        fragments=0,
        marks=0,
        initial_capitals=0,
        without_mark=0,
    )


def _add_wording(counts, row):
    counts["records"] += 1
    counts["plain_bytes"] += row[2] + row[3]
    counts["without_mark"] += row[5] == 0
    fields = (
        "binary_bytes",
        "identified_bytes",
        "literal_bytes",
        "fragments",
        "marks",
        "initial_capitals",
    )
    for field, value in zip(fields, row[1:7], strict=True):
        counts[field] += value
    counts["by_kind"].update(row[7])
    counts["with_kind"].update(row[7].keys())


def _boundaries(text):
    """This edition has no trailing layout records. Retain every intervening gap."""
    offset = 0
    for fragment in re.split(r"(?<=[.!?])(\s+)", text):
        content = fragment.strip()
        if content:
            start = offset + len(fragment) - len(fragment.lstrip())
            yield start, start + len(content)
        offset += len(fragment)


def _passages(text, source, row, source_at, ap_at):
    """Bind character offsets, byte offsets, padding and AP1 packet lengths."""
    _, _, _, start, packet, limit, spans = row
    require(
        type(spans) is list
        and spans
        and all(type(n) is int for n in (start, packet, limit))
        and (start, packet) == (source_at, ap_at),
        "wrong record offsets",
    )
    stats = Counter(
        entries=1,
        bytes=len(source),
        codepoints=len(text),
        spans=len(spans),
        payload_bytes=limit - packet,
        layouts=0,
        term_bytes=0,
        offered=0,
        unresolved=0,
        unresolved_bytes=0,
        large=0,
        large_bytes=0,
        recognized_bytes=0,
    )
    previous = end = 0
    cursor = packet + 5 + len(str(len(spans)))
    for span, bounds in zip(spans, _boundaries(text), strict=True):
        a, b, lo, hi, first, stop, tag, labels = span
        require(
            all(type(n) is int for n in span[:6])
            and (a, b) == bounds
            and previous <= a < b <= len(text)
            and end <= lo < hi <= len(source)
            and source[end:lo] == text[previous:a].encode()
            and source[lo:hi] == text[a:b].encode()
            and first == cursor < stop <= limit
            and tag in ("T", "U", "X")
            and (tag == "X") == (hi - lo > 8300)
            and type(labels) is list
            and (tag == "T") == bool(labels)
            and labels == [label for label in LANGUAGES if label in labels],
            "invalid passage geometry, status or labels",
        )
        padding = lo - end
        size = hi - lo
        width = stop - first - padding - 3
        stats["body_bytes"] += size
        stats["padding_bytes"] += padding
        stats["alternatives"] += len(labels)
        stats["ambiguous"] += len(labels) > 1
        if labels:
            term = width - len(str(len(labels))) - 1 - sum(len(label) + 2 for label in labels)
            require(len(labels) <= term <= 18000 * len(labels), "wrong AP1 packet size")
            stats["term_bytes"] += term
            stats["offered"] += 1
            stats["recognized_bytes"] += size
        else:
            require(width == size + 1, "wrong literal packet size")
            key = "large" if tag == "X" else "unresolved"
            stats[key] += 1
            stats[key + "_bytes"] += size
        previous, end, cursor = b, hi, stop
    require((previous, end, cursor) == (len(text), len(source), limit), "unaccounted tail")
    stats.update(
        with_terms=int(stats["offered"] > 0),
        without_terms=int(stats["offered"] == 0),
        all_bodies_matched=int(stats["offered"] == len(spans)),
        with_multiple=int(stats["ambiguous"] > 0),
    )
    return stats


def _breakdown():
    return dict(languages=Counter(), multiplicities=Counter(), overlaps=Counter())


def _count_languages(counters, labels):
    counters["languages"].update(labels)
    counters["multiplicities"][str(len(labels))] += 1
    if len(labels) > 1:
        counters["overlaps"][",".join(labels)] += 1


def _add_fingerprint(table, key, role):
    if key not in table:
        table[key] = [0] * len(ROLES)
    table[key][ROLES.index(role)] += 1


def _overlap(table):
    totals = Counter()
    pairs = Counter()
    shared = occurrences = 0
    for values in table.values():
        present = [i for i, n in enumerate(values) if n]
        if len(present) < 2:
            continue
        shared += 1
        occurrences += sum(values)
        for i in present:
            totals[ROLES[i]] += values[i]
            for j in present:
                if i < j:
                    pairs[ROLES[i] + "/" + ROLES[j]] += 1
    return dict(
        distinct=len(table),
        shared=shared,
        occurrences=occurrences,
        occurrences_by_partition=totals,
        shared_by_pair=pairs,
    )


def _digests():
    return {name: hashlib.sha256() for name in ("input", "encoded", "decoded")}


def _finish(digests, expected, label):
    for key, h in digests.items():
        require(h.hexdigest() == expected[key], f"{label} {key} does not replay")


def _structure(source, spec):
    """Rebuild both structural wire streams, including empty refusals."""
    heading = source.startswith("§ ".encode()) and source.endswith(b".") and len(source) <= 96
    items = "—\n".encode() in source and len(source) <= 8300
    if spec is None:
        require(not heading and not items, "missing structural screen")
        return None
    tag = spec[0]
    require(
        (heading, items) == (tag in ("SL1", "label_gap"), tag in ("IL1", "list_gap"))
        and (heading or items),
        "wrong structural selector",
    )
    label = listing = recovered = choices = b""
    count = 0
    if tag == "SL1":
        _, mode, lengths = spec
        require(type(mode) is int and mode in (0, 1), "bad heading separator")
        fields = source[len("§ ".encode()) : -1].split("–".encode() if mode else b"-")
        require(
            len(fields) > mode and all(s.isalnum() and s[:1].isdigit() for s in fields),
            "bad heading components",
        )
        same(lengths, list(map(len, fields)), "heading lengths")
        label = b"\t".join([b"SL1", str(mode).encode(), *fields])
        recovered = source
    elif tag == "IL1":
        _, width, lines, readings = spec
        # A lead may itself quote an earlier list. Only the archived byte position
        # identifies this particular separator.
        separator = "—\n".encode()
        count = len(lines)
        require(
            type(width) is int
            and 0 < width < len(source)
            and source.startswith(separator, width)
            and 2 <= count <= 32,
            "wrong list header",
        )
        head, content = source[:width], source[width + len(separator) :]
        fields = [b"IL1", head]
        keys = set()
        endings = {"a": b"; and", "n": b";", "o": b"; or", "s": b"."}
        for i, (line, desc) in enumerate(zip(content.split(b"\n"), lines, strict=True)):
            key, _, rest = line.partition(b") ")
            key = key[1:]
            end = desc[2]
            allowed = ("s",) if i == count - 1 else ("a", "n", "o") if i == count - 2 else ("n",)
            require(
                line.startswith(b"(")
                and key.isalnum()
                and len(key) <= 8
                and key not in keys
                and end in allowed
                and rest.endswith(endings[end]),
                "wrong item marker or ending",
            )
            payload = rest[: -len(endings[end])]
            require(payload and payload.strip(b" ") == payload, "empty or padded list item")
            same(desc[:2], [len(key), len(payload)], "item lengths")
            keys.add(key)
            fields.extend([key, payload, end.encode()])
        listing = b"\t".join(fields)
        choices = ",".join(readings).encode("ascii")
        recovered = source
    else:
        require(spec in (["label_gap"], ["list_gap"]), "unrecognized structural gap")
    return label + b"\0" + listing + b"\0", b"\0".join(
        [recovered, str(count).encode(), choices, b""]
    )


def _vocabulary(blob):
    rows = list(_frames(blob))
    words = {}
    for name, word, _ in zip(rows[::3], rows[1::3], rows[2::3], strict=True):
        require(word and word not in words, "duplicate vocabulary")
        words[word] = name
    require(len(words) > 54 and len(set(words.values())) == len(words), "incomplete vocabulary")
    choices = b"|".join(re.escape(k) for k in sorted(words, key=len, reverse=True))
    # The tape has different left and right boundaries. Match the longest cue first.
    return re.compile(
        rb'(?:^|(?<=[ \n(\[";:]))(' + choices + rb')(?=\Z|[ \n(\[";:)\],.!?]|\xe2\x80\x94)'
    ), words


def _clause(body, markers, vocabulary):
    pattern, symbols = vocabulary
    require(type(markers) is list and len(markers) <= 8192, "wrong clause markers")
    parts = [b"CT1"]
    pos = 0
    relation = False
    matches = () if b"\r" in body else pattern.finditer(body)
    for (offset, name), match in zip(markers, matches, strict=True):
        key = symbols[match[1]]
        require(
            type(offset) is int and offset == match.start() and name.encode() == key,
            "misplaced clause marker",
        )
        relation |= name.startswith("+") or name[1] in "anxpvqelwzstdibfrmuyk"
        parts.extend((body[pos:offset], key))
        pos = match.end()
    if not markers:
        return b"", False
    parts.append(body[pos:])
    return b"\t".join(parts), relation


# Only the six released lexical patterns can start a candidate. All alternatives
# stay in source order, including a shorter term sharing the lead of a list.
RELATIONS = {
    "means": "E0",
    "shall mean": "E1",
    "includes": "I0",
    "shall include": "I1",
    "does not include": "X0",
    "shall not include": "X1",
}
KINDS = {
    "E": ("equivalent", "+!??"),
    "I": ("includesClass", "+???"),
    "X": ("excludesClass", "!???"),
}
INTRO = re.compile(r"“([^”]+)” (" + "|".join(RELATIONS) + ")")
QUOTED = "“".encode()
PUNCTUATION = {"; and": "a", "; or": "o", ";": "n", ".": "s"}
STOP = {"neither", "either", "no", "not", "without", "except", "unless"}
BOUNDARIES = b"\t\n\r !(),.:;?[]{}"


def _literal(value):
    return (
        0 < len(value.encode()) <= 4096
        and value == " ".join(value.split())
        and all(c in "’–\u00ad" or (" " <= c <= "~" and c not in '"<>\\') for c in value)
    )


def _forms(value):
    if not _literal(value):
        return
    yield f'literal "{value}"'
    if not re.fullmatch("[A-Za-z][A-Za-z -]*[A-Za-z]", value):
        return
    words = value.lower().replace("-", " ").split(" ")
    if STOP.intersection(words) or ("other", "than") in zip(words, words[1:], strict=False):
        return
    parts = value.split()
    if parts.count("and") + parts.count("or") == 1:
        connective = "and" if "and" in parts else "or"
        left, _, right = value.partition(" " + connective + " ")
        if left and right:
            op = "bothOf" if connective == "and" else "eitherOf"
            yield f'{op} "{left}" "{right}"'


def _children(lines):
    if not 2 <= len(lines) <= 32:
        return
    keys = set()
    fields = []
    for i, line in enumerate(lines):
        match = re.fullmatch(r"\(([A-Za-z0-9]{1,8})\) (.+?)(; and|; or|;|\.)", line)
        if not match:
            return
        name, phrase, ending = match.groups()
        tag = PUNCTUATION[ending]
        if (
            name in keys
            or not _literal(phrase)
            or {"may", "must", "shall"}.intersection(re.findall("[a-z]+", phrase.lower()))
            or (i == len(lines) - 1) != (tag == "s")
            or (i < len(lines) - 2 and tag != "n")
        ):
            return
        keys.add(name)
        fields.extend([name, tag, phrase])
    return fields


def _candidates(body, lo):
    """Generate the exact site wire and the ordered heading table for a single view."""
    starts = [m.start() for m in re.finditer(QUOTED, body)]
    rows = [str(len(starts)).encode()]
    choices = []
    lists = []
    for start in starts:
        first, _, more = body[start:].partition(b"\n")
        intro = INTRO.match(first.decode())
        if intro is None or not _literal(intro[1]):
            continue
        head = intro[1]
        kind = RELATIONS[intro[2]]
        op, profile = KINDS[kind[0]]
        a = str(lo + start)
        simple, semi, _ = first.partition(b";")
        local = simple + semi
        stem = intro[0] + " "
        surface = local.decode()
        if len(local) <= 8300 and surface.startswith(stem) and surface.endswith((".", ";")):
            for reading in _forms(surface[len(stem) : -1]):
                term = f'{op} "{head}" ({reading})'
                if len(term.encode()) <= 8300:
                    end = lo + start + len(local)
                    tag = ("S" if semi else "P") + kind[1]
                    rows.append("\t".join([a, str(end), tag, profile, term, surface]).encode())
                    choices.append((head.encode(), lo + start, end, kind[0]))
        if not more or len(body) - start > 16384:
            continue
        suffix = first.decode()[intro.end() :]
        if not suffix or suffix[-1] not in ":—":
            continue
        lead = suffix[:-1]
        if lead and not (lead.startswith(" ") and _literal(lead[1:])):
            continue
        children = _children(more.decode().split("\n"))
        if children:
            code = kind + ("C" if suffix[-1] == ":" else "D")
            text = body[start:].decode().replace("\n", "\\n")
            for mode in ("LC", "LD", "LU"):
                fields = [a, str(lo + len(body)), mode, profile, code, head, lead, *children, text]
                lists.append(
                    (
                        "\t".join(fields).encode(),
                        (head.encode(), lo + start, lo + len(body), kind[0]),
                    )
                )
    for row, choice in lists:
        rows.append(row)
        choices.append(choice)
    return b"\n".join(rows), choices


def _locations(body, key):
    start = 0
    while (a := body.find(key, start)) >= 0:
        b = a + len(key)
        if (not a or body[a - 1] in BOUNDARIES) and (b == len(body) or body[b] in BOUNDARIES):
            yield a, b
        start = a + 1


def _occurrences(cid, views, stream, maxima):
    origins = defaultdict(list)
    for lo, _, choices in views:
        for rank, (key, a, b, kind) in enumerate(choices):
            origins[key].append((lo, rank, a, b, kind))
    stats = Counter(
        documents=1,
        views=len(views),
        terms=len(origins),
        alternatives=0,
        repeated_terms=sum(len(v) > 1 for v in origins.values()),
    )
    metrics = []
    for lo, body, choices in views:
        expected = []
        locations = Counter()
        for key, entries in origins.items():
            if len(entries) == 1 and entries[0][0] == lo:
                continue
            for start, end in _locations(body, key):
                for entry in entries:
                    if entry[0] != lo:
                        expected.append((lo + start, lo + end, *entry))
                        locations[start, end] += 1
        expected.sort(key=lambda e: (e[2], e[3], e[0]))
        rows = [f"{cid}\t{lo}\t{lo + len(body)}"]
        for link in expected:
            rows.append("\t".join(map(str, link)))
            stats["following" if link[5] <= link[0] else "preceding"] += 1
            stats[{"I": "inclusion", "X": "exclusion", "E": "equivalence"}[link[-1]]] += 1
        wire = _take(stream, "missing lexical frame")
        require(
            wire == "\n".join(rows).encode(), "missing, reordered or different lexical alternatives"
        )
        competing = sum(n > 1 for n in locations.values())
        stats.update(
            alternatives=len(choices),
            links=len(expected),
            hits=len(locations),
            multiple=competing,
            target_views=int(bool(expected)),
        )
        metrics.append([len(choices), len(locations), competing, len(expected)])
        maxima["links_per_target"] = max(maxima["links_per_target"], len(expected))
        maxima["links_per_site"] = max(maxima["links_per_site"], max(locations.values(), default=0))
    stats["documents_with_hit"] = int(stats["links"] > 0)
    maxima["links_per_document"] = max(maxima["links_per_document"], stats["links"])
    return stats, metrics


class Tape:
    """One clause shard. Large views share an overflow shard across all physical parts."""

    def __init__(self, key, data, edition):
        self.key = key
        self.sites = _frames(data.read("sites", f"sites/{key}.bin.gz"))
        self.digests = _digests()
        self.addresses = hashlib.sha256(edition.encode() + b"\0")
        self.roles = Counter()
        self.stats = Counter()

    def add(self, coord, lo, body, prior, markers, vocabulary):
        term, relation = _clause(body, markers, vocabulary)
        for tag, stream in (("input", body), ("encoded", term), ("decoded", body if term else b"")):
            self.digests[tag].update(stream + b"\0")
        self.addresses.update(f"{coord[0]}\0{lo}\0{lo + len(body)}\0".encode())
        self.roles[coord[9]] += 1
        self.stats.update(
            screened=1,
            source_bytes=len(body),
            signals=len(markers),
            terms=int(bool(term)),
            term_bytes=len(term),
            unmarked=int(not term),
        )
        self.stats["prev." + prior] += 1
        missing = prior in ("U", "X")
        self.stats.update(
            old_gap=int(missing),
            old_gap_new_relation=int(missing and relation),
            old_gap_still_no_relation=int(missing and not relation),
        )
        wire, choices = _candidates(body, lo)
        require(
            wire == _take(self.sites, "missing definition frame"), "different definition candidates"
        )
        return choices, relation

    def finish(self, clauses, physical):
        require(next(self.sites, None) is None, "unused definition candidate frames")
        item = clauses["files"][self.key]
        _finish(self.digests, item, self.key)
        for name, value in self.stats.items():
            require(item["stats"].get(name, 0) == value, f"clause count mismatch for {name}")
        assignment = physical["assigned"][self.key]
        same(self.roles, assignment["splits"], "clause partition drift")
        require(self.addresses.hexdigest() == assignment["sha256"], "different source addresses")


def _views(coord, source, spans, shapes, clauses, shape_hashes, tapes, vocabulary, overlaps):
    require(coord[0:1] + [coord[9], coord[4]] == shapes[:3] == clauses[:3], "wrong view subject")
    views = []
    fields = []
    counts = Counter()
    for i, (span, shape, clause) in enumerate(zip(spans, shapes[3], clauses[3], strict=True)):
        lo, hi, _, _, kind, labels = span[2:]
        body = source[lo:hi]
        digest = av.sha(body)
        key = bytes.fromhex(digest)
        _add_fingerprint(overlaps["all"], key, coord[9])
        if labels:
            _add_fingerprint(overlaps["recognized"], key, coord[9])
            if len(body) >= 100:
                _add_fingerprint(overlaps["recognized_100_bytes_or_more"], key, coord[9])
        spec = shape[5]
        require(
            len(shape) == 6
            and all(type(n) is int for n in (shape[0], shape[1], shape[3]))
            and shape[:5] == [lo, hi, kind, len(labels), None if spec is None else digest],
            "shape does not match passage",
        )
        wire = _structure(body, spec)
        prior = kind
        if wire:
            for stage, stream in zip(shape_hashes.values(), (body + b"\0", *wire), strict=True):
                stage.update(stream)
            if spec[0] in ("IL1", "SL1"):
                require(kind == "U", "wrong shape predecessor")
                prior = spec[0]
                counts["added_bytes"] += len(body)
            counts["screened"] += 1
            counts[spec[0]] += 1
        require(
            len(clause) == 5
            and all(type(n) is int for n in clause[:2])
            and clause[:4] == [lo, hi, prior, digest],
            "clause does not match shape",
        )
        spill = len(body) > 8192
        markers = clause[-1]
        choices, relation = tapes[spill].add(coord, lo, body, prior, markers, vocabulary)
        counts.update(
            spill=int(spill),
            marked=int(bool(markers)),
            signals=len(markers),
            relation_cues=int(relation),
            definition_views=int(bool(choices)),
            opening_marks=body.count(QUOTED),
        )
        if prior in ("U", "X"):
            counts["residual_with_cue" if relation else "residual_without_cue"] += 1
            if not markers:
                counts["residual_without_marker"] += 1
        fields.append(
            [i, lo, hi, digest, kind, labels, spec[0] if spec else None, len(markers), relation]
        )
        views.append((lo, body, choices))
    counts["spill_records"] = int(counts["spill"] > 0)
    counts["definition_records"] = int(counts["definition_views"] > 0)
    return views, counts, fields


def _union(stats, shapes, expanded):
    extra = shapes["SL1"] + shapes["IL1"] if expanded else 0
    offered = stats["offered"] + extra
    return dict(
        entries=1,
        spans=stats["spans"],
        offered=offered,
        missing=stats["spans"] - offered,
        recognized_bytes=stats["recognized_bytes"] + (shapes["added_bytes"] if expanded else 0),
        ambiguous=stats["ambiguous"],
        with_terms=int(bool(offered)),
        without_terms=int(not offered),
        all_bodies_matched=int(offered == stats["spans"]),
    )


def _sum(parts):
    result = Counter()
    for row in parts.values():
        result.update(row)
    return result


def _gaps(packet, shapes, links):
    return dict(
        records=packet["entries"],
        views=packet["spans"],
        text_bytes=packet["bytes"],
        body_bytes=packet["body_bytes"],
        padding_bytes=packet["padding_bytes"],
        recognized=packet["offered"],
        recognized_bytes=packet["recognized_bytes"],
        alternatives=packet["alternatives"],
        ambiguous=packet["ambiguous"],
        no_candidate_records=packet["without_terms"],
        all_matched_records=packet["all_bodies_matched"],
        unmatched=packet["unresolved"],
        unmatched_bytes=packet["unresolved_bytes"],
        oversized=packet["large"],
        oversized_bytes=packet["large_bytes"],
        labels=shapes["SL1"],
        lists=shapes["IL1"],
        additional_structure_bytes=shapes["added_bytes"],
        residual_with_cue=shapes["residual_with_cue"],
        residual_without_cue=shapes["residual_without_cue"],
        residual_without_marker=shapes["residual_without_marker"],
        clause_markers=shapes["signals"],
        marked_views=shapes["marked"],
        spill_views=shapes["spill"],
        spill_records=shapes["spill_records"],
        definition_views=shapes["definition_views"],
        definition_records=shapes["definition_records"],
        definition_candidates=links["alternatives"],
        locations=links["hits"],
        competing_locations=links["multiple"],
        lexical_links=links["links"],
    )


def _check_totals(data, wording, passages, structure, clauses, counts, overlaps):
    words, packets, languages, shapes, union, links, maxima = counts
    same({r: words[r] for r in ROLES}, wording["totals"], "lexical roles")
    same(words["all"], wording["corpus"], "lexical totals")
    same({r: {**packets[r], **languages[r]} for r in ROLES}, passages["role_totals"], "AP1 roles")
    stats = _sum(packets)
    same({**stats, **languages["all"]}, passages["all"], "AP1 totals")
    for key in union:
        same(union[key], structure["totals"]["union"][key], "structure coverage")
    same({r: shapes[r]["screened"] for r in ROLES}, structure["totals"]["by_role"], "shape roles")
    screen = _sum(shapes)
    for k in ("SL1", "IL1", "label_gap", "list_gap", "added_bytes", "screened"):
        require(screen[k] == structure["totals"]["screen"][k], "structural count changed")
    totals = clauses["totals"]
    for a, b in (
        ("marked", "terms"),
        ("signals", "signals"),
        ("relation_cues", "guard_or_relationship"),
        ("residual_with_cue", "old_gap_new_relation"),
        ("residual_without_cue", "old_gap_still_no_relation"),
    ):
        require(screen[a] == totals[b], f"wrong clause count for {a}")
    require(
        screen["spill"] == 73
        and screen["spill_records"] == 71
        and screen["residual_without_marker"] == totals["old_gap"] - totals["old_gap_new_term"]
        and screen["residual_without_cue"] + screen["residual_with_cue"]
        == totals["old_gap"]
        == stats["unresolved"] + stats["large"] - screen["SL1"] - screen["IL1"],
        "unaccounted residuals or long views",
    )
    sites = data.document("sites", "counts.json")
    by_link = _sum(links)
    require(
        screen["definition_views"] == sites["counts"]["passages_with_candidate"]
        and screen["definition_records"] == sites["documents_with_candidate"]
        and screen["opening_marks"] == sites["counts"]["opening_marks"]
        and by_link["alternatives"] == sites["counts"]["alternatives"],
        "definition census",
    )
    same(
        dict(roles=links, counts=by_link, maxima=maxima),
        data.document("references", "links.json"),
        "different reference results",
    )
    return dict(
        totals=_gaps(stats, screen, by_link),
        by_partition={r: _gaps(packets[r], shapes[r], links[r]) for r in ROLES},
        shared_views={k: _overlap(values) for k, values in overlaps.items()},
        ap1_languages=languages["all"],
        with_label_and_list=union["with_label_and_list"],
    )


def _replay(selection, data, lineage, graph, ledger, local):
    lw, wording, passages, structure, clauses, addresses = lineage
    physical = data.document("templates", "physical.json")
    alpha = _alphabet(data.read("lw", "IPFSLogic/USCode/Wording.lean"))
    vocabulary = _vocabulary(data.read("tape", "vocabulary.bin"))
    raw_rows = data.document("lw", "edition/rows.gzip")
    require(sorted(raw_rows) == list(PARTS), "wrong lexical row partitions")
    coordinates = _coordinates(data)
    words = {r: _lexical_counts() for r in (*ROLES, "all")}
    languages = {r: _breakdown() for r in (*ROLES, "all")}
    packets, shapes, links = ({r: Counter() for r in ROLES} for _ in range(3))
    union = {k: Counter() for k in ("earlier", "with_label_and_list")}
    maxima = Counter()
    titles = defaultdict(Counter)
    overlaps = defaultdict(dict)
    terms = 0
    count = 0
    spill = Tape("c79", data, selection["source"])
    for batch in range(40):
        pair = f"j{batch:02}"
        structured = data.document("shape", f"shapes/{pair}.json.gz")
        tagged = data.document("tape", f"sites/{pair}.json.gz")
        parts = PARTS[2 * batch : 2 * batch + 2]
        require(
            tuple(sorted(structured)) == tuple(sorted(tagged)) == parts, "wrong structural pair"
        )
        shape_hashes = _digests()
        for part in parts:
            # u78 and u79 share the last ordinary packet. c79 holds all large
            # views regardless of their original physical record or partition.
            if part != "u79":
                key = "c" + part[1:]
                tape = Tape(key, data, selection["source"])
                stream = _frames(data.read("references", f"occurrences/{key}.bin.gz"))
            source_at = ap_at = 0
            block = hashlib.sha256()
            assignment = Counter()
            first = count
            encoded = data.read("lw", f"edition/{part}.bin.gz")
            description = wording["partitions"][part]
            ap = passages["files"][part]
            products = _products(local, ap) if local else None
            require(
                len(encoded) == description["encoded_size"]
                and av.sha(encoded) == description["terms"],
                "wrong wording packet",
            )
            ranges = data.rows("ap", f"ranges/{part}.json.gz")
            for term, rec, row, shape, clause in zip(
                _frames(encoded),
                raw_rows[part],
                ranges,
                structured[part],
                tagged[part],
                strict=True,
            ):
                coord = _take(coordinates, "missing physical record")
                role = coord[9]
                assignment[role] += 1
                require(row[:3] == [coord[0], role, coord[4]], "wrong AP1 subject or role")
                text, source = _decode(term, alpha, coord, rec)
                title = None
                if graph is not None:
                    title = _match_record(_take(graph, "missing GraphRAG row"), coord, source)
                block.update(source + b"\0")
                stats = _passages(text, source, row, source_at, ap_at)
                recorded = _terms(products, source, row) if products else [None] * len(row[6])
                if products:
                    terms += sum(map(len, recorded))
                packets[role].update(stats)
                source_at += len(source) + 1
                ap_at = row[5]
                for r in ("all", role):
                    _add_wording(words[r], rec)
                    for span in row[6]:
                        _count_languages(languages[r], span[7])
                views, marks, fields = _views(
                    coord,
                    source,
                    row[6],
                    shape,
                    clause,
                    shape_hashes,
                    (tape, spill),
                    vocabulary,
                    overlaps,
                )
                shapes[role].update(marks)
                union["earlier"].update(_union(stats, marks, False))
                union["with_label_and_list"].update(_union(stats, marks, True))
                references, metrics = _occurrences(coord[0], views, stream, maxima)
                links[role].update(references)
                if title is not None:
                    titles[title].update(_gaps(stats, marks, references))
                if ledger is not None:
                    for addresses_row, evidence, hashes in zip(
                        fields, metrics, recorded, strict=True
                    ):
                        ledger.write(
                            av.encode(
                                [count, coord[0], role, title, *addresses_row, *evidence, hashes]
                            )
                        )
                count += 1
            same(assignment, lw["assignment"][part], "partition differs")
            actual = dict(first=first, stop=count, bytes=source_at, sha256=block.hexdigest())
            same(actual, description["source"], "wrong lexical source partition")
            same(actual, ap["source"], "AP1 source differs")
            require(ap_at == ap["ap1_bytes"], "wrong AP1 packet end")
            if part != "u78":
                tape.finish(clauses, physical)
                require(next(stream, None) is None, "unused lexical frames")
        _finish(shape_hashes, structure["files"][pair], pair)
    spill.finish(clauses, physical)
    require(
        count == addresses["records"]
        and next(coordinates, None) is None
        and (graph is None or next(graph, None) is None),
        "incomplete physical replay",
    )
    report = _check_totals(
        data,
        wording,
        passages,
        structure,
        clauses,
        (words, packets, languages, shapes, union, links, maxima),
        overlaps,
    )
    if graph is not None:
        same(_sum(titles), report["totals"], "title totals")
        report["by_title"] = titles
    if local:
        require(terms == report["totals"]["alternatives"], "incomplete AP1 terms")
        report["ap1_snapshot"] = local[1]["id"]
    return dict(
        report,
        source_tapes_replayed=True,
        graphrag_corpus_shards=16 if graph is not None else 0,
        coordinates_sha256=lw["physical"],
        point=POINT,
        structural_only=True,
        includes_holdout=True,
        ap1_terms_regenerated=False,
        ap1_term_payloads_checked=terms,
        ap1_packet_pairs_checked=len(PARTS) if local else 0,
        ap1_excluded_attempt=passages["excluded_incomplete"],
        languages_without_terms=sorted(
            set(LANGUAGES) - report["ap1_languages"]["languages"].keys()
        ),
        official_text_authenticated=False,
    )


@contextmanager
def _ledger(path, selection, graph, local):
    if path is None:
        yield None
        return
    path = Path(path).expanduser().absolute()
    require(
        path.resolve() == path and not path.exists() and not path.is_symlink(),
        "ledger path in use or redirected",
    )
    fd, temp = tempfile.mkstemp(prefix=".pending-coverage-", dir=path.parent)
    try:
        with os.fdopen(fd, "wb") as out:
            with gzip.GzipFile(
                fileobj=out, mode="wb", filename="", mtime=0, compresslevel=6
            ) as stream:
                stream.write(
                    av.encode(
                        dict(
                            schema="us-code-view-addresses/v1",
                            fields=LEDGER_FIELDS,
                            selection_sha256=av.sha(av.encode(selection)),
                            source=selection["source"],
                            manifest=selection["manifest"],
                            revisions={k: v["revision"] for k, v in selection["roles"].items()},
                            graphrag=graph,
                            ap1_snapshot=local[1]["id"] if local else None,
                            includes_holdout=True,
                            training_authorized=False,
                            heldout_evaluated=False,
                            structural_only=True,
                            legal_authority=False,
                            semantic_acceptance=False,
                        )
                    )
                )
                yield stream
            out.flush()
            os.fsync(out.fileno())
        os.link(temp, path)
        directory = os.open(path.parent, os.O_DIRECTORY | os.O_RDONLY)
        try:
            os.fsync(directory)
        finally:
            os.close(directory)
    finally:
        Path(temp).unlink(missing_ok=True)


def _outputs(roles, directory, ledger, out, graphrag, registry):
    outputs = [Path(p).expanduser().absolute() for p in (ledger, out) if p is not None]
    require(len(set(outputs)) == len(outputs), "the ledger and JSON report need distinct paths")
    protected = [Path(p).expanduser().absolute() for p in (graphrag, registry) if p is not None]
    if directory is not None:
        root = Path(directory).expanduser().absolute()
        protected.extend(
            root / p["repo_type"] / p["repo_id"] / p["revision"] / p["prefix"]
            for p in roles.values()
        )
    for path in outputs:
        require(
            path == path.resolve() and not path.exists() and not path.is_symlink(),
            "output path in use or redirected",
        )
        require(
            all(
                not path.is_relative_to(folder) and not folder.is_relative_to(path)
                for folder in protected
            ),
            "output overlaps an input directory",
        )
        require(path.parent.is_dir(), "missing output directory")


def recover(
    selection,
    table,
    directory=None,
    *,
    download=False,
    graphrag=None,
    ledger=None,
    registry=None,
    snapshot=None,
    out=None,
):
    roles = resolve(selection, table["releases"])
    _outputs(roles, directory, ledger, out, graphrag, registry)
    require(registry is not None or snapshot is None, "snapshot needs a version registry")
    result = bundle._report("autoformalization-coverage-report/v1", selection, table, roles)
    require(
        directory is not None
        or not (download or graphrag is not None or ledger is not None or registry is not None),
        "a recovery directory is required for replay",
    )
    if directory is None:
        return result
    local = _packet_store(registry, snapshot) if registry is not None else None
    data, transfers = bundle._open(table, roles, directory, download)
    lineage = _lineage(selection, roles, data)
    graph = _corpus(graphrag, selection) if graphrag is not None else None
    with _ledger(ledger, selection, graphrag is not None, local) as stream:
        checks = _replay(selection, data, lineage, graph, stream, local)
    if ledger is not None:
        with Path(ledger).expanduser().open("rb") as f:
            result["ledger_sha256"] = hashlib.file_digest(f, "sha256").hexdigest()
    return dict(result, files_checked=True, checks=checks, transfers=transfers)


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("directory", nargs="?", type=Path, help="Verify this directory offline")
    parser.add_argument("--fetch", action="store_true", help="Fetch missing archives anonymously")
    parser.add_argument(
        "--graphrag",
        type=Path,
        help="Local release root with manifest.json and data/corpus (needs PyArrow)",
    )
    parser.add_argument(
        "--ledger", type=Path, help="New gzip JSONL address ledger, with no source text"
    )
    parser.add_argument("--out", type=Path, help="New JSON report")
    parser.add_argument(
        "--ap1-registry", type=Path, help="Existing local version registry with the 160 AP1 outputs"
    )
    parser.add_argument(
        "--snapshot", help="Exact existing registry snapshot (default: pin current once)"
    )
    options = parser.parse_args(argv)
    try:
        result = recover(
            av.parse(DEFAULT.read_bytes()),
            catalog.load(),
            options.directory,
            download=options.fetch,
            graphrag=options.graphrag,
            ledger=options.ledger,
            registry=options.ap1_registry,
            snapshot=options.snapshot,
            out=options.out,
        )
        if options.out:
            av.write(options.out.expanduser(), av.encode(result))
        else:
            sys.stdout.buffer.write(av.encode(result))
    except (
        KeyError,
        ValueError,
        TypeError,
        IndexError,
        OSError,
        EOFError,
        RecursionError,
        zlib.error,
    ) as exc:
        parser.exit(1, f"coverage: {exc}\n")


if __name__ == "__main__":
    main()
