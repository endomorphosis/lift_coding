#!/usr/bin/env python3
"""Join checked AP1 views to all pinned USLM projection candidates, offline.

No source wording, legal interpretation, native proofs or archive code is emitted
or executed. Exact offsets are in parsed section text, never serialized XML.
"""

from __future__ import annotations

import gzip
import hashlib
import io
import json
import os
import re
import stat
import sys
import unicodedata
import zlib
from array import array
from collections import Counter
from pathlib import Path
from xml.etree import ElementTree as ET
from zipfile import ZipFile

if __package__:
    from . import autoformalization_bundle as bundle
    from . import autoformalization_coverage as coverage
    from . import autoformalization_unicode as correspondence
else:
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    import autoformalization_bundle as bundle
    import autoformalization_coverage as coverage
    import autoformalization_unicode as correspondence

av = bundle.av
require = av.require
same = bundle.same
sha = av.sha
encode = av.encode
US = "{http://xml.house.gov/schemas/uslm/1.0}"
SECTION = US + "section"
FILTER = {US + k: k for k in ("note", "notes", "ref", "sourceCredit", "footnoteRef")}
FILTER["{http://www.w3.org/1999/xhtml}a"] = "html"
SCHEMAS = {
    "lw": coverage.SCHEMAS["lw"],
    "ap": coverage.SCHEMAS["ap"],
    "xml": "uslm-graph-index-restore/v1",
}
PACKED = coverage.PACKED
TABLE_LIMIT = 256 * 1024 * 1024
XML_LIMIT = 140 * 1024 * 1024
LINE_LIMIT = 256 * 1024
VIEWS_LIMIT = 128 * 1024 * 1024
# The pinned changed sites include a parsed section of 846,800 characters.
# Keep separate bounds for the parsed text and its Unicode decomposition.
TRACE_CHARACTERS = 1_000_000
TRACE_UNITS = 1_000_000
HEX = re.compile(r"[0-9a-f]{64}")


def compact(text):
    return "".join(text.split())


def _value(body):
    return av.parse(b'{"value":' + body + b"}")["value"]


def _source_encode(value):
    return (
        json.dumps(
            value, sort_keys=True, ensure_ascii=False, allow_nan=False, separators=(",", ":")
        )
        + "\n"
    ).encode()


def _project(node):
    """Rebuild the existing omission policy and retain parsed-character origins."""
    raw = []
    kept = []
    origins = array("I")
    omitted = hashlib.sha256()
    loss = Counter()
    offset = 0

    def feed(text, visible):
        nonlocal offset
        if not text:
            return
        raw.append(text)
        if visible:
            kept.append(text)
            origins.extend(range(offset, offset + len(text)))
        offset += len(text)

    def walk(item, path):
        role = FILTER.get(item.tag)
        if role:
            text = "".join(item.itertext())
            loss[role] += 1
            loss[role + "Chars"] += len(compact(text))
            # Existing table canonicalization uses literal Unicode, unlike our outputs.
            line = (
                json.dumps(
                    [path, role, offset, offset + len(text), sha(text.encode())],
                    sort_keys=True,
                    ensure_ascii=False,
                    separators=(",", ":"),
                )
                + "\n"
            ).encode()
            omitted.update(line)
            feed(text, False)
            return
        feed(item.text, True)
        for i, child in enumerate(item):
            walk(child, path + [i])
            feed(child.tail, True)

    walk(node, [])
    whole = "".join(raw)
    require(whole == "".join(node.itertext()), "parsed-text-layout")
    before = "".join(kept)
    nfc, nfkc = unicodedata.normalize("NFC", before), unicodedata.normalize("NFKC", before)
    mode = (
        "compatibility"
        if compact(nfc) != compact(nfkc)
        else "canonical"
        if compact(before) != compact(nfkc)
        else "compact_same"
    )
    meta = {
        "parsed_sha256": sha(whole.encode()),
        "chars": len(whole),
        "loss": dict(loss),
        "omitted_sha256": omitted.hexdigest(),
        "retained_sha256": sha(before.encode()),
        "normalization": mode,
        "projection_sha256": sha(compact(nfkc).encode()),
        "projected_chars": len(compact(nfkc)),
        "folded_sha256": sha(" ".join(nfkc.split()).encode()),
    }
    return whole, before, origins, meta


def _char_bytes(text):
    result = array("I", [0])
    for c in text:
        result.append(result[-1] + len(c.encode()))
    return result


def _support(text, spans, whole, origins, normalization):
    """Return one no-wording address record per AP1 body, retaining all gaps."""
    if normalization != "compact_same":
        # A compatibility decomposition may itself emit whitespace. Only
        # discard it after tracing every retained character through NFKC.
        try:
            return correspondence.support(
                text,
                spans,
                whole,
                origins,
                unicode_version=unicodedata.unidata_version,
                character_limit=TRACE_CHARACTERS,
                decomposition_limit=TRACE_UNITS,
            )
        except correspondence.CorrespondenceError as exc:
            # Refused numeric mappings remain visible without offset credit.
            return [
                dict(mode="unicode_projection_only", characters=s[1] - s[0], refusal=str(exc))
                for s in spans
            ]
    origin = array("I", (o for o in origins if not whole[o].isspace()))
    source_nonspace = [(i, c) for i, c in enumerate(text) if not c.isspace()]
    require(
        len(source_nonspace) == len(origin)
        and all(c == whole[o] for (_, c), o in zip(source_nonspace, origin, strict=True)),
        "nonspace-character-identity",
    )
    byte_offsets = _char_bytes(whole)
    cursor = 0
    out = []
    for span in spans:
        a, b = span[:2]
        while cursor < len(source_nonspace) and source_nonspace[cursor][0] < a:
            cursor += 1
        first = cursor
        while cursor < len(source_nonspace) and source_nonspace[cursor][0] < b:
            cursor += 1
        require(first < cursor, "nonempty-view-_support")
        offsets = origin[first:cursor]
        start, stop = offsets[0], offsets[-1] + 1
        literal = whole[start:stop] == text[a:b]
        # Runs bind *nonwhitespace* characters only. Their fingerprint is reproducible
        # from the pinned sources, and avoids copying millions of source offsets.
        runs = []
        for (s, _), t in zip(source_nonspace[first:cursor], offsets, strict=True):
            if runs and runs[-1][1] == s and runs[-1][3] == t:
                runs[-1][1] += 1
                runs[-1][3] += 1
            else:
                runs.append([s, s + 1, t, t + 1])
        out.append(
            {
                "mode": "exact_contiguous" if literal else "nonspace_support",
                "parsed_chars": [start, stop],
                "parsed_utf8": [byte_offsets[start], byte_offsets[stop]],
                "nonspace_characters": len(offsets),
                "support_runs": len(runs),
                "support_sha256": sha(encode(runs)),
                "view_sha256": sha(text[a:b].encode()),
                "target_extent_sha256": sha(whole[start:stop].encode()),
                "unmapped_source_whitespace": 0 if literal else b - a - len(offsets),
            }
        )
    return out


def _sections(body):
    stack, address, counts = [], [], []
    nesting = 0
    for event, node in ET.iterparse(io.BytesIO(body), events=("start", "end")):
        if event == "start":
            if counts:
                address.append(counts[-1])
                counts[-1] += 1
            counts.append(0)
            stack.append(node)
            if node.tag == SECTION:
                nesting += 1
        else:
            if node.tag == SECTION:
                if nesting == 1:
                    yield list(address), node, tuple(stack[:-1])
                nesting -= 1
            if not nesting:
                node.clear()
            stack.pop()
            counts.pop()
            if address:
                address.pop()


def _nested_sections(parent, path=(), owners=()):
    for i, child in enumerate(parent):
        subpath = path + (i,)
        if child.tag == SECTION:
            yield list(subpath), child, owners + (parent,)
        yield from _nested_sections(child, subpath, owners + (parent,))


def _digest_file(path):
    path = Path(path).absolute()
    require(path.resolve(strict=True) == path and path.is_file(), "redirected provenance input")
    before = av._identity(path)
    size = 0
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        while block := stream.read(1024 * 1024):
            digest.update(block)
            size += len(block)
    require(av._identity(path) == before and size == before[2], "changing provenance input")
    return dict(bytes=size, sha256=digest.hexdigest())


class _Reader:
    """Reuse Contents' bounded expansion and check each consumed inner descriptor."""

    def __init__(self, data):
        self.data = data
        self.members = data.members
        self.used = {}
        self.headers = {}
        for role in SCHEMAS:
            require(role in data.members, "missing provenance archive role")
            self.headers[role] = data.document(role, "index.json")
            self.used[role + "/index.json"] = list(data.members[role]["index.json"])
            require(
                self.headers[role]["schema"] == SCHEMAS[role], "wrong provenance archive schema"
            )

    def read(self, role, member):
        body = self.data.read(role, member)
        size, digest = self.members[role][member]
        desc = self.headers[role]["files"][member]
        packed = member in PACKED.get(role, ())
        same(
            desc,
            dict(
                path=member,
                bytes=size if packed else len(body),
                sha256=digest if packed else sha(body),
                stored_bytes=size,
                stored_sha256=digest,
            ),
            "wrong provenance inner member",
        )
        self.used[role + "/" + member] = [size, digest]
        return body

    def document(self, role, member):
        return av.parse(self.read(role, member))

    def rows(self, role, member):
        return _value(self.read(role, member))

    def unchanged(self):
        for key in tuple(self.used):
            role, member = key.split("/", 1)
            if member == "index.json":
                self.data.document(role, member)
            else:
                self.read(role, member)


def _table(data, key):
    names = sorted(
        n
        for n in data.headers["xml"]["files"]
        if re.fullmatch("table-" + key + r"-[0-9]+\.part", n)
    )
    require(
        names and names == [f"table-{key}-{i:02}.part" for i in range(len(names))],
        "missing or reordered provenance table parts",
    )
    packed = b"".join(data.read("xml", n) for n in names)
    require(packed.startswith(b"\x1f\x8b"), "wrong provenance table encoding")
    decoder = zlib.decompressobj(16 + zlib.MAX_WBITS)
    body = decoder.decompress(packed, TABLE_LIMIT + 1)
    require(
        len(body) <= TABLE_LIMIT
        and decoder.eof
        and not decoder.unused_data
        and not decoder.unconsumed_tail,
        "oversized or incomplete provenance table",
    )
    return body


class _Views:
    def __init__(self, path, edition):
        self.path = Path(path).absolute()
        self.pin = _digest_file(self.path)
        self.digest = hashlib.sha256()
        self.size = 0
        self.raw = self.path.open("rb")
        self.stream = gzip.GzipFile(fileobj=self.raw)
        try:
            self._header(edition)
        except BaseException:
            self.close()
            raise
        self.count = 0
        self.terms_supplied = 0

    def _header(self, edition):
        self.header = self.next()
        header = self.header
        require(
            type(header) is dict
            and header.get("schema") == "us-code-view-addresses/v1"
            and header.get("fields") == list(coverage.LEDGER_FIELDS)
            and header.get("source") == edition
            and all(
                header.get(k) is False
                for k in (
                    "training_authorized",
                    "heldout_evaluated",
                    "legal_authority",
                    "semantic_acceptance",
                )
            )
            and header.get("structural_only") is True
            and header.get("includes_holdout") is True
            and type(header.get("graphrag")) is bool
            and HEX.fullmatch(header.get("selection_sha256", ""))
            and HEX.fullmatch(header.get("manifest", "")),
            "wrong checked coverage header",
        )

    def next(self):
        line = self.stream.readline(LINE_LIMIT + 1)
        require(len(line) <= LINE_LIMIT, "oversized coverage ledger row")
        if not line:
            return None
        self.size += len(line)
        require(self.size <= VIEWS_LIMIT, "oversized coverage ledger")
        self.digest.update(line)
        value = _value(line)
        require(value is not None and line == encode(value), "noncanonical coverage ledger row")
        return value

    def take(self, record, ordinal, coordinate, source, span):
        row = self.next()
        require(
            type(row) is list and len(row) == len(coverage.LEDGER_FIELDS), "missing coverage view"
        )
        require(
            row[:3] == [record, coordinate[0], coordinate[9]]
            and type(row[0]) is int
            and type(row[4]) is int
            and row[4] == ordinal
            and all(type(x) is int for x in row[5:7])
            and row[5:7] == span[2:4]
            and row[7] == sha(source[span[2] : span[3]])
            and row[8:10] == span[6:8],
            "coverage view differs from AP1 occurrence",
        )
        require(
            row[3] is None or (type(row[3]) is str and re.fullmatch(r"[1-9][0-9]?a?", row[3])),
            "wrong optional coverage title",
        )
        hashes = row[17]
        require(
            hashes is None
            or (
                type(hashes) is list
                and len(hashes) == len(span[7])
                and all(type(x) is str and HEX.fullmatch(x) for x in hashes)
            ),
            "wrong optional AP1 term fingerprint list",
        )
        self.terms_supplied += hashes is not None
        self.count += 1

    def finish(self):
        require(self.next() is None, "unused coverage views")
        self.stream.close()
        self.raw.close()
        require(_digest_file(self.path) == self.pin, "coverage ledger changed")

    def close(self):
        self.stream.close()
        self.raw.close()


def _records(data, views):
    raw_rows = data.document("lw", "edition/rows.gzip")
    wording = data.document("lw", "report.json")
    passages = data.document("ap", "report.json")
    require(
        data.read("lw", "edition/coordinates.gzip") == data.read("ap", "edition/coordinates.gzip"),
        "AP1 physical coordinates differ",
    )
    coordinates = coverage._coordinates(data)
    parts = sorted(wording["partitions"])
    require(
        parts == sorted(raw_rows) == [f"u{i:02}" for i in range(len(parts))]
        and 0 < len(parts) <= 80,
        "wrong provenance lexical partitions",
    )
    alphabet = coverage._alphabet(data.read("lw", "IPFSLogic/USCode/Wording.lean"))
    result = {}
    roles = Counter()
    counts = Counter()
    for part in parts:
        description = wording["partitions"][part]
        encoded = data.read("lw", f"edition/{part}.bin.gz")
        require(
            len(encoded) == description["encoded_size"]
            and sha(encoded) == description["terms"]
            and description["source"]["first"] == len(result),
            "wrong lexical partition identity",
        )
        block = hashlib.sha256()
        assignment = Counter()
        source_at = ap_at = 0
        for term, receipt, row in zip(
            coverage._frames(encoded),
            raw_rows[part],
            data.rows("ap", f"ranges/{part}.json.gz"),
            strict=True,
        ):
            coord = coverage._take(coordinates, "missing provenance coordinate")
            require(
                type(row) is list and len(row) == 7 and row[:3] == [coord[0], coord[9], coord[4]],
                "wrong provenance AP1 record",
            )
            text, source = coverage._decode(term, alphabet, coord, receipt)
            stats = coverage._passages(text, source, row, source_at, ap_at)
            index = len(result)
            for ordinal, span in enumerate(row[-1]):
                views.take(index, ordinal, coord, source, span)
            result[coord[0]] = dict(
                text=text, spans=row[-1], coordinate=coord, part=part, index=index
            )
            assignment[coord[9]] += 1
            counts.update(stats)
            source_at += len(source) + 1
            ap_at = row[5]
            block.update(source + b"\0")
        same(assignment, data.headers["lw"]["assignment"][part], "wrong lexical split assignment")
        same(assignment, data.headers["ap"]["assignment"][part], "wrong AP1 split assignment")
        require(
            description["source"]
            == dict(
                first=description["source"]["first"],
                stop=len(result),
                bytes=source_at,
                sha256=block.hexdigest(),
            ),
            "wrong reconstructed lexical partition",
        )
        roles.update(assignment)
    require(next(coordinates, None) is None, "unused provenance coordinates")
    for key in (
        "entries",
        "bytes",
        "spans",
        "offered",
        "unresolved",
        "large",
        "body_bytes",
        "padding_bytes",
    ):
        require(counts[key] == passages["all"][key], "wrong AP1 source denominator")
    return result, roles, counts


class _HashSink:
    def __init__(self, path):
        self.stream = path.open("xb") if path else None
        if path:
            os.chmod(path, 0o600)
        self.digest = hashlib.sha256()
        self.size = 0

    def write(self, data):
        self.digest.update(data)
        self.size += len(data)
        if self.stream:
            self.stream.write(data)
        return len(data)

    def flush(self):
        if self.stream:
            self.stream.flush()

    def close(self):
        if self.stream:
            self.stream.close()


class _Ledger:
    def __init__(self, name, root):
        self.name = name
        self.sink = _HashSink(root / name if root else None)
        self.stream = gzip.GzipFile(
            fileobj=self.sink, mode="wb", filename="", mtime=0, compresslevel=6
        )
        self.digest = hashlib.sha256()
        self.count = 0
        self.closed = False

    def write(self, record):
        body = encode(record)
        self.stream.write(body)
        self.digest.update(body)
        self.count += 1
        return body

    def close(self):
        if not self.closed:
            self.stream.close()
            self.sink.close()
            self.closed = True
        return dict(
            member=self.name,
            rows=self.count,
            bytes=self.sink.size,
            sha256=self.sink.digest.hexdigest(),
            decoded_sha256=self.digest.hexdigest(),
        )


def _new_output(output):
    if output is None:
        return None
    output = Path(output).absolute()
    parent = output.parent
    require(
        parent.resolve(strict=True) == parent
        and parent.is_dir()
        and not (stat.S_IMODE(parent.stat().st_mode) & 0o077)
        and not output.exists()
        and not output.is_symlink(),
        "provenance output requires a new private directory",
    )
    output.mkdir(mode=0o700)
    return output


def _attribute_row(node):
    return [node.tag.removeprefix(US), node.attrib]


def _context(ancestors):
    """Use every ancestor, including those above the outermost section."""
    in_note = quoted = False
    for node in ancestors:
        if node.tag in (US + "note", US + "notes"):
            in_note = True
        elif node.tag == US + "quotedContent" and in_note:
            quoted = True
    return "quoted_in_note" if quoted else "other"


def _ambiguities(assignments, records):
    """Group identical site sets without choosing one record-to-site pairing.

    Each member visits all listed sites. After reciprocity checks, a group is
    isolated exactly when no site in the set has another incident record.
    """
    groups = {}
    for cid, assignment in assignments.items():
        hits = assignment["candidates"]
        if not hits or (len(hits) == 1 and hits[0]["degree"] == 1):
            continue
        sites = tuple(sorted(hit["site"] for hit in hits))
        groups.setdefault(sites, []).append(cid)

    sizes, roles = Counter(), Counter()
    isolated = records_seen = views = pairs = links = 0
    for sites, members in groups.items():
        counts = [len(records[cid]["spans"]) for cid in members]
        records_seen += len(members)
        views += sum(counts)
        pairs += len(sites) * len(members)
        links += len(sites) * sum(counts)
        sizes[str(len(sites))] += 1
        partitions = {assignments[cid]["role"] for cid in members}
        roles[next(iter(partitions)) if len(partitions) == 1 else "mixed"] += 1
        if len(sites) == len(members) and all(
            hit["degree"] == len(members)
            for cid in members
            for hit in assignments[cid]["candidates"]
        ):
            isolated += 1
    return dict(
        groups=len(groups),
        by_site_count=dict(sizes),
        by_partition=dict(roles),
        isolated_equal_sides=isolated,
        records=records_seen,
        views=views,
        record_target_pairs=pairs,
        view_target_links=links,
    )


def _links(data, house_zip, records, comparison, ledgers):
    locations = iter(av.parse(line) for line in _table(data, "locations").splitlines())
    assignments = {}
    classes = Counter()
    pairs = 0
    # Hash the earlier projection-only representation in the same physical
    # order. This permits a direct comparison without storing a fourth ledger.
    previous_hash = hashlib.sha256()
    previous_modes = Counter()
    previous_unique = Counter()
    changes = Counter()
    refusals = Counter()
    unique_by_kind = {k: Counter() for k in ("T", "U", "X")}
    ambiguous_by_kind = Counter()
    unmapped_by_kind = Counter()
    geometry = Counter()
    for cid, r in records.items():
        a = coverage._take(data.mapping, "missing provenance assignment")
        coord = r["coordinate"]
        require(
            a["entry"] == cid
            and a["role"] == coord[9]
            and a["digest"] == coord[7]
            and a["automatic_admission"] is False
            and a["identifier_changed"] is False,
            "provenance assignment differs from physical occurrence",
        )
        hits = a["candidates"]
        require(
            type(hits) is list
            and len({x["site"] for x in hits}) == len(hits)
            and all(
                type(x["site"]) is int
                and x["site"] >= 0
                and type(x["outer"]) is int
                and type(x["degree"]) is int
                and x["degree"] > 0
                for x in hits
            ),
            "invalid or duplicate candidate sites",
        )
        classes[a["classifier"]] += 1
        assignments[cid] = a
        pairs += len(hits)
        ledgers["records"].write(
            dict(
                record=r["index"],
                physical_id=cid,
                role=coord[9],
                shard_row=coord[1:3],
                record_sha256=coord[3],
                text_sha256=coord[4],
                projection_sha256=coord[7],
                part=r["part"],
                classifier=a["classifier"],
                prior_route=a["source"],
                candidate_status=a["status"],
                candidates=hits,
                views=r["spans"],
            )
        )
        if not hits:
            for i, span in enumerate(r["spans"]):
                previous_hash.update(
                    ledgers["views"].write(
                        dict(
                            record=r["index"],
                            site=None,
                            view=i,
                            source_chars=span[:2],
                            source_utf8=span[2:4],
                            wire_bytes=span[4:6],
                            grammar_status=span[6],
                            unambiguous_candidate=False,
                            mode="unresolved_candidate",
                        )
                    )
                )
                previous_modes["unresolved_candidate"] += 1
                unmapped_by_kind[span[6]] += 1
        elif len(hits) != 1 or hits[0]["degree"] != 1:
            ambiguous_by_kind.update(span[6] for span in r["spans"])
    require(next(data.mapping, None) is None, "unused provenance assignments")
    counts = Counter()
    modes = Counter()
    unique_modes = Counter()
    by_class = {k: Counter() for k in classes}
    visited = Counter()
    unresolved_views = sum(
        len(records[k]["spans"]) for k, a in assignments.items() if not a["candidates"]
    )
    if unresolved_views:
        modes["unresolved_candidate"] = unresolved_views
        for k, a in assignments.items():
            if not a["candidates"]:
                by_class[a["classifier"]]["unresolved_candidate"] += len(records[k]["spans"])
    contexts = {kind: Counter() for kind in ("matched", "unmatched_status", "unmatched_no_status")}
    empty_members = []
    site = outer = 0
    with ZipFile(house_zip) as archive:
        entries = archive.infolist()
        names = {entry.filename for entry in entries}
        require(
            len(names) == len(entries) and names == set(comparison["by_book"]),
            "House member roster differs",
        )
        for entry in entries:
            require(
                not entry.is_dir() and 0 < entry.file_size <= XML_LIMIT,
                "oversized or nonfile House member",
            )
            body = archive.read(entry)
            member_digest = sha(body)
            first_site = site
            for address, top, ancestors in _sections(body):
                for subaddress, node, parents in [([], top, ()), *_nested_sections(top)]:
                    location = coverage._take(locations, "missing USLM projection site")
                    states = [
                        x.get("status")
                        for x in (*ancestors, *parents, node)
                        if x.get("status") is not None
                    ]
                    kind = (
                        "top"
                        if not subaddress
                        else "note"
                        if any(x.tag in (US + "note", US + "notes") for x in parents)
                        else "other"
                    )
                    require(
                        type(location["site"]) is int
                        and type(location["outer"]) is int
                        and location["site"] == site
                        and location["outer"] == outer
                        and location["member"] == entry.filename
                        and location["top_address"] == address
                        and location["address"] == subaddress
                        and all(
                            type(i) is int for i in location["top_address"] + location["address"]
                        )
                        and location["identifier"] == node.get("identifier", "")
                        and location["element"] == _attribute_row(node)
                        and location["parents"] == [x.tag.removeprefix(US) for x in parents]
                        and location["kind"] == kind
                        and location["inherited_and_direct"] == states
                        and location["status"] == node.get("status")
                        and location["outer_context"]
                        == sha(_source_encode([_attribute_row(x) for x in ancestors]))
                        and location["automatic_admission"] is False,
                        "USLM projection address or context differs",
                    )
                    whole, before, origins, meta = _project(node)
                    require(
                        all(meta[k] == location[k] for k in meta),
                        "USLM omission projection differs",
                    )
                    matches = location["matches"]
                    require(
                        type(matches) is list and matches == sorted(set(matches)),
                        "duplicate or reordered projection matches",
                    )
                    ledgers["targets"].write(
                        dict(
                            site=site,
                            outer=outer,
                            member=entry.filename,
                            member_sha256=member_digest,
                            top_address=address,
                            address=subaddress,
                            parsed_sha256=meta["parsed_sha256"],
                            projection_sha256=meta["projection_sha256"],
                            normalization=meta["normalization"],
                            loss=meta["loss"],
                            matches=matches,
                            status=states,
                        )
                    )
                    if matches:
                        bucket = "matched"
                    else:
                        bucket = "unmatched_status" if states else "unmatched_no_status"
                    contexts[bucket][_context((*ancestors, *parents))] += 1
                    counts["sites"] += 1
                    counts["normalization/" + meta["normalization"]] += 1
                    counts["sites_without_records"] += not matches
                    counts["sites_with_multiple_records"] += len(matches) > 1
                    for cid in matches:
                        require(cid in records, "unknown physical candidate")
                        a, r = assignments[cid], records[cid]
                        hits = [x for x in a["candidates"] if x["site"] == site]
                        require(len(hits) == 1, "missing reciprocal candidate")
                        hit = hits[0]
                        relation_ok = (
                            hit["relation"] in ("id", "alternate_id")
                            if not subaddress
                            else hit["relation"] == "nested_" + kind
                        )
                        require(
                            relation_ok
                            and hit["outer"] == outer
                            and hit["degree"] == len(matches)
                            and hit["statuses"] == states
                            and hit["normalization"] == meta["normalization"]
                            and type(hit["words"]) is bool
                            and hit["words"]
                            == (meta["folded_sha256"] == sha(" ".join(r["text"].split()).encode()))
                            and a["digest"] == meta["projection_sha256"]
                            and compact(unicodedata.normalize("NFKC", before))
                            == compact(r["text"]),
                            "candidate text projection differs",
                        )
                        targets = _support(
                            r["text"], r["spans"], whole, origins, meta["normalization"]
                        )
                        unique = len(a["candidates"]) == 1 and hit["degree"] == 1
                        visited[cid] += 1
                        counts["record_target_pairs"] += 1
                        for i, (span, target) in enumerate(zip(r["spans"], targets, strict=True)):
                            mode = target["mode"]
                            modes[mode] += 1
                            by_class[a["classifier"]][mode] += 1
                            if unique:
                                unique_modes[mode] += 1
                                unique_by_kind[span[6]][mode] += 1
                            coordinates = dict(
                                record=r["index"],
                                site=site,
                                view=i,
                                source_chars=span[:2],
                                source_utf8=span[2:4],
                                wire_bytes=span[4:6],
                                grammar_status=span[6],
                                unambiguous_candidate=unique,
                            )
                            previous = mode
                            if meta["normalization"] == "compact_same":
                                previous_hash.update(
                                    ledgers["views"].write(dict(**coordinates, **target))
                                )
                            else:
                                previous = "unicode_projection_only"
                                previous_hash.update(
                                    encode(
                                        dict(
                                            **coordinates,
                                            mode=previous,
                                            characters=span[1] - span[0],
                                        )
                                    )
                                )
                                ledgers["views"].write(
                                    dict(**coordinates, previous_mode=previous, **target)
                                )
                                changes[mode] += 1
                                if mode == previous:
                                    refusals[target["refusal"]] += 1
                                else:
                                    for key in (
                                        "composed_outputs",
                                        "expanded_origins",
                                        "removed_normalized_whitespace_edges",
                                        "shared_origin_outputs_outside_view",
                                        "unselected_retained_nonspace_in_extent",
                                        "omitted_parsed_characters_in_extent",
                                    ):
                                        geometry[key] += target[key]
                            previous_modes[previous] += 1
                            if unique:
                                previous_unique[previous] += 1
                    site += 1
                outer += 1
            if first_site == site:
                empty_members.append(entry.filename)
    require(
        next(locations, None) is None
        and site == comparison["sites"]
        and outer == comparison["top_sections"]
        and len(records) == comparison["rows"]["entries"]
        and pairs == comparison["rows"]["edges"] == counts["record_target_pairs"]
        and all(visited[k] == len(a["candidates"]) for k, a in assignments.items()),
        "incomplete USLM provenance candidates",
    )
    unique_records = [
        k
        for k, a in assignments.items()
        if len(a["candidates"]) == 1 and a["candidates"][0]["degree"] == 1
    ]
    unique_set = set(unique_records)
    ambiguity = _ambiguities(assignments, records)
    require(
        sum(sum(c.values()) for c in contexts.values()) == site
        and sum(contexts["matched"].values()) + counts["sites_without_records"] == site
        and ambiguity["records"]
        + len(unique_set)
        + sum(not a["candidates"] for a in assignments.values())
        == len(records)
        and ambiguity["record_target_pairs"] + len(unique_set) == pairs
        and ambiguity["view_target_links"] + sum(unique_modes.values()) + unresolved_views
        == sum(modes.values()),
        "incomplete site contexts or ambiguous groups",
    )
    require(
        sum(previous_modes.values()) == sum(modes.values())
        and sum(previous_unique.values()) == sum(unique_modes.values())
        and sum(changes.values()) == previous_modes["unicode_projection_only"]
        and sum(refusals.values()) == changes["unicode_projection_only"]
        and sum(unmapped_by_kind.values()) == unresolved_views,
        "incomplete support reconciliation",
    )
    return dict(
        classes=dict(classes),
        site_contexts={key: dict(values) for key, values in contexts.items()},
        members_without_sections=empty_members,
        ambiguity=ambiguity,
        counts=dict(counts),
        view_target_modes=dict(modes),
        unambiguous_view_target_modes=dict(unique_modes),
        by_class={k: dict(v) for k, v in by_class.items()},
        previous=dict(
            view_target_modes=dict(previous_modes),
            unambiguous_view_target_modes=dict(previous_unique),
            view_targets_decoded_sha256=previous_hash.hexdigest(),
        ),
        unicode_trace=dict(
            character_limit=TRACE_CHARACTERS,
            decomposition_limit=TRACE_UNITS,
            previously_projection_only=dict(changes),
            refusal_counts=dict(refusals),
            relation_totals=dict(geometry),
            unicode_version=unicodedata.unidata_version,
        ),
        by_ap1_kind={
            k: dict(
                unambiguous=dict(v), ambiguous=ambiguous_by_kind[k], unresolved=unmapped_by_kind[k]
            )
            for k, v in unique_by_kind.items()
        },
        unresolved_records=sum(not a["candidates"] for a in assignments.values()),
        unresolved_views=unresolved_views,
        unambiguous_records=len(unique_records),
        ambiguous_records=sum(bool(a["candidates"]) for a in assignments.values())
        - len(unique_records),
        unambiguous_views=sum(len(records[k]["spans"]) for k in unique_records),
        ambiguous_views=sum(
            len(r["spans"])
            for k, r in records.items()
            if assignments[k]["candidates"] and k not in unique_set
        ),
    )


def check(data, house_zip, views, *, output=None, expected_views=None):
    """Check all projection candidates against LW text and a checked coverage ledger.

    ``data`` must be verified bundle.cohort.Contents with ``lw``, ``ap``, ``xml``.
    The caller pins the release revision and the official ZIP. This function
    rechecks byte joins and emits no legal interpretation. A portable ledger with
    null AP1 term fingerprints is eligible. Source and AP1 term syntax are separate:
    this function does not regenerate AP1 terms or repeat native proof sessions.

    ``output`` may name a new directory under an existing private parent. Omitting
    it computes the same deterministic ledger fingerprints without saving ledgers.
    Failed attempts may retain partial private outputs and return no summary.
    """
    reader = _Reader(data)
    lw, ap, xml = (reader.headers[k] for k in ("lw", "ap", "xml"))
    edition = lw["edition"]
    require(
        edition == ap["edition"] == xml["revision"]
        and re.fullmatch(r"[0-9a-f]{40}", edition)
        and ap["archive"] == xml["archive"]
        and lw["physical"] == ap["physical"]
        and reader.members["lw"]["edition/coordinates.gzip"][1] == lw["physical"]
        and reader.members["ap"]["edition/coordinates.gzip"][1] == ap["physical"]
        and xml["unicode"] == unicodedata.unidata_version,
        "wrong provenance release lineage",
    )
    require(
        all(
            doc.get(k) is False
            for doc, keys in [
                (
                    lw,
                    (
                        "corpus_trainable",
                        "legal_authority",
                        "model_outputs",
                        "heldout_evaluation",
                        "supervision_authorized",
                    ),
                ),
                (ap, ("corpus_trainable", "legal_authority", "model_outputs", "heldout_scored")),
                (xml, ("formalized", "legal_authority", "training", "claims_assignment")),
            ]
            for k in keys
        ),
        "provenance archive grants unexpected authority",
    )
    house_zip = Path(house_zip).absolute()
    house_pin = _digest_file(house_zip)
    require(house_pin["sha256"] == xml["archive"], "House ZIP differs from release commitment")
    comparison = reader.document("xml", "comparison.json.gz")
    require(
        comparison["archive"] == xml["archive"]
        and comparison["revision"] == edition
        and comparison["unicode"] == xml["unicode"],
        "wrong USLM comparison lineage",
    )
    require(
        _table(reader, "physical") == reader.read("lw", "edition/coordinates.gzip"),
        "USLM physical occurrences differ from lexical replay",
    )
    checked_views = _Views(views, edition)
    ledgers = {}
    try:
        records, roles, counts = _records(reader, checked_views)
        checked_views.finish()
        observed_views = dict(
            bytes=checked_views.size,
            sha256=checked_views.digest.hexdigest(),
            header_sha256=sha(encode(checked_views.header)),
            term_rows=checked_views.terms_supplied,
        )
        if expected_views is not None:
            same(
                observed_views,
                expected_views,
                "checked coverage stream differs from pinned view ledger",
            )
        root = _new_output(output)
        for key, name in [
            ("records", "records.jsonl.gz"),
            ("targets", "targets.jsonl.gz"),
            ("views", "view-targets.jsonl.gz"),
        ]:
            ledgers[key] = _Ledger(name, root)
        reader.mapping = iter(av.parse(line) for line in _table(reader, "mapping").splitlines())
        result = _links(reader, house_zip, records, comparison, ledgers)
        require(_digest_file(house_zip) == house_pin, "House ZIP changed during join")
        reader.unchanged()
        fingerprints = {k: v.close() for k, v in ledgers.items()}
        require(
            fingerprints["records"]["rows"] == len(records)
            and fingerprints["targets"]["rows"] == result["counts"]["sites"]
            and fingerprints["views"]["rows"] == sum(result["view_target_modes"].values())
            and counts["spans"]
            == result["unambiguous_views"] + result["ambiguous_views"] + result["unresolved_views"],
            "provenance output denominator differs",
        )
        for k, statistic in (("T", "offered"), ("U", "unresolved"), ("X", "large")):
            row = result["by_ap1_kind"][k]
            require(
                sum(row["unambiguous"].values()) + row["ambiguous"] + row["unresolved"]
                == counts[statistic],
                "AP1 view denominator differs",
            )
        return dict(
            schema="us-code-provenance-join/v2",
            source=edition,
            physical=lw["physical"],
            records=len(records),
            views=counts["spans"],
            roles=dict(roles),
            **result,
            passages=dict(counts),
            coverage_stream=observed_views,
            ledgers=fingerprints,
            house_zip=house_pin,
            coverage_ledger=checked_views.pin,
            coverage_header_sha256=sha(encode(checked_views.header)),
            coverage_selection=checked_views.header["selection_sha256"],
            coverage_term_fingerprint_rows=checked_views.terms_supplied,
            consumed_members=dict(sorted(reader.used.items())),
            structural_only=True,
            includes_holdout=True,
            training_authorized=False,
            heldout_evaluated=False,
            legal_authority=False,
            semantic_acceptance=False,
            source_origin_authenticated=False,
            ap1_terms_regenerated=False,
            xml_file_byte_offsets=False,
            unicode_relation_invertibility_proved=False,
            parsed_section_text_offsets=True,
            raw_source_wording_output=False,
        )
    finally:
        checked_views.close()
        for ledger in ledgers.values():
            ledger.close()
