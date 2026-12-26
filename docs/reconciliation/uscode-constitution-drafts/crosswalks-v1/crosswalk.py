"""Recover and compare the 15 USLM crosswalk drafts for us/pl/119/102, offline.

The reader preserves recorded alternatives and unresolved associations.
A matching byte sequence or parent identifier confers no legal approval.
"""


from __future__ import annotations

import argparse
from collections import Counter, defaultdict
import hashlib
import io
import json
import lzma
import os
from pathlib import Path
import re
import stat
import sys
import struct
import zipfile

ROOT = Path(__file__).resolve().parent


INDEX_SHA = "708ab215867158ab2d7d6a587269481f8f80097549cb2f32b303d5b01809b863"
INDEX_BYTES = 437805
REVISION = "65adb29617f5356c71706c0bdf8af684a41d7383"
SERIES = "uslm-119-102-crosswalk-"
DIGEST = re.compile("[a-f0-9]{64}")
MAXIMUM = 48 * 1024**2
MARKER = ".restore-incomplete"
WORD = struct.Struct("<I")


def load():
    raw = read_file(direct(ROOT, "index.json"), INDEX_BYTES)
    require(sha(raw) == INDEX_SHA, "Use the original index")
    data = json.loads(raw, object_pairs_hook=unique)
    require(data["format"] == "statutory-crosswalk-history-v1"
            and data["revision"] == REVISION and data["prefix"] == "releases/"
            and data["dataset"] == "Publicus/autoformalization-artifacts",
            "Unexpected original release")
    paths, objects = data["paths"], data["objects"]
    require(set(paths) == set(data["origins"]) and set(paths.values()) == set(objects)
            and len(paths) == 905 and len(objects) == 492, "Incomplete snapshot")
    require(len(data["groups"]) == 62 and len(versions(data)) == 15, "Missing release")
    require(sum(objects[h]["bytes"] for h in paths.values()) == 3642145724, "Wrong byte total")
    for path, digest in paths.items():
        version, key = path.split("/", 1)
        require(safe_path(path) and version.startswith(SERIES) and version.endswith("-v1")
                and DIGEST.fullmatch(digest) and key == objects[digest]["group"],
                "Unsafe or inconsistent path at " + path)
        original = data["origins"][path]
        require(re.fullmatch("[a-f0-9]{40}", original["oid"])
                and (original["lfs"] or original["oid"] == objects[digest]["git_blob_sha1"]),
                "Different source object for " + path)
    inventory = set()
    for key, group in data["groups"].items():
        source_set = group["sources"]
        require(len(source_set) == len(set(source_set))
                and set(source_set) == {h for h, o in objects.items() if o["group"] == key},
                "Missing variant of " + key)
        require(group["expanded"] == sum(objects[h]["bytes"] for h in source_set),
                "Expanded size for " + key)
        need = group["line_bytes"] + WORD.size * sum(objects[h]["lines"] for h in source_set)
        require(need == sum(p["raw_bytes"] for p in group["parts"]) <= 128 * 1024**2
                and 0 <= group["line_count"] < 2_000_000, "Invalid dictionary size for " + key)
        for piece in group["parts"]:
            require(piece["name"] == "lines-" + piece["sha256"][:24] + ".xz"
                    and DIGEST.fullmatch(piece["sha256"]) and 0 < piece["bytes"] < 16_000_000,
                    "Bad chunk for " + key)
            inventory.add(piece["name"])
    require(len(inventory) == 92, "Unexpected part count")
    return data


def versions(index):
    return sorted({path.split("/", 1)[0] for path in index["paths"]})


def selection(index, scope):
    if scope == "all":
        return index["paths"]
    if scope == "pilot":
        suffixes = ("/books/usc10.xml.jsonl", "/parents.jsonl")
        return {p: h for p, h in index["paths"].items() if p.endswith(suffixes)}
    require(safe_path(scope), "Unsafe selector")
    chosen = {p: h for p, h in index["paths"].items()
              if p == scope or p.startswith(scope + "/") or p.split("/", 1)[1] == scope}
    require(chosen, "No archive paths match this selector")
    return chosen


def parts(index, names):
    selected = {index["objects"][h]["group"] for h in names.values()}
    seen = set()
    for label in sorted(selected):
        for piece in index["groups"][label]["parts"]:
            if piece["name"] not in seen:
                print(piece["sha256"], piece["bytes"], piece["name"], sep="\t")
                seen.add(piece["name"])


def expand(index, label, selected):
    """Decode one shared line dictionary with independent row orders for each file."""
    group = index["groups"][label]
    data = bytearray()
    for part in group["parts"]:
        data.extend(unpack(direct(ROOT, part["name"]), part["bytes"], part["sha256"],
                           part["raw_bytes"], part["raw_sha256"]))
    start = 0
    spans = []
    body = memoryview(data)
    for _ in range(group["line_count"]):
        length, = WORD.unpack_from(data, start)
        start += WORD.size
        stop = start + length
        require(0 < length < 1024**2 and stop <= group["line_bytes"], "Invalid line")
        spans.append((start, stop))
        start = stop
    require(start == group["line_bytes"], "Wrong dictionary boundary")
    for digest in group["sources"]:
        record = index["objects"][digest]
        stop = start + WORD.size * record["lines"]
        require(stop <= len(data), "Truncated line order")
        if digest in selected:
            buf = bytearray()
            for number, in WORD.iter_unpack(body[start:stop]):
                require(number < len(spans), "Bad line number")
                lo, hi = spans[number]
                require(len(buf) + hi - lo <= record["bytes"], "Oversize output")
                buf.extend(body[lo:hi])
            result = bytes(buf)
            del buf
            check(result, digest, record)
            yield digest, result
            del result
        start = stop
    require(start == len(data), "Unreferenced bytes")


def sources(index, names):
    wanted = set(names.values())
    for label in sorted({index["objects"][h]["group"] for h in wanted}):
        for digest, body in expand(index, label, wanted):
            wanted.remove(digest)
            yield digest, body
    require(not wanted, "Incomplete recovery")


def summary(index):
    reports = {}
    for name in versions(index):
        totals = Counter()
        books = {p: h for p, h in index["paths"].items() if p.startswith(name + "/books/")}
        for digest in books.values():
            totals.update(index["objects"][digest]["counts"])
        require(len(books) == 58, "Unexpected title count")
        reports[name] = dict(titles=len(books), rows=sum(totals.values()), results=totals,
                             parent_rows=index["objects"][index["paths"][name + "/parents.jsonl"]]["lines"])
    return dict(source_revision=REVISION, paths=len(index["paths"]),
                distinct=len(index["objects"]), bytes=sum(index["objects"][h]["bytes"]
                for h in index["paths"].values()), versions=reports)


def require(ok, message):
    if not ok:
        raise ValueError(message)


def sha(data):
    return hashlib.sha256(data).hexdigest()


def unique(pairs):
    fields = dict(pairs)
    require(len(fields) == len(pairs), "Duplicate JSON field")
    return fields


def safe_path(name):
    return (isinstance(name, str) and 1 <= len(name) <= 750
            and all(re.fullmatch(r"[a-zA-Z0-9_@.+-]{1,240}", part)
                    and not part.endswith(".")
                    and part.lower() not in (".git", ".hg", ".svn")
                    for part in name.split("/")))


def stamp(info):
    return (info.st_dev, info.st_ino, info.st_mode, info.st_size,
            info.st_mtime_ns, info.st_ctime_ns)


def read_file(path, size=None):
    info = path.lstat()
    require(stat.S_ISREG(info.st_mode) and info.st_size <= MAXIMUM, f"Invalid file at {path}")
    if size is not None:
        require(info.st_size == size, f"Wrong size at {path}")
    flags = os.O_RDONLY | getattr(os, "O_NOFOLLOW", 0) | getattr(os, "O_NONBLOCK", 0)
    flags |= getattr(os, "O_BINARY", 0)
    with os.fdopen(os.open(path, flags), "rb") as src:
        before = stamp(info)
        require(before == stamp(os.fstat(src.fileno())), f"Changed input at {path}")
        data = src.read(info.st_size + 1)
        require(before == stamp(os.fstat(src.fileno())) == stamp(path.lstat()),
                f"Changed input at {path}")
    require(len(data) == info.st_size, f"Short or growing input at {path}")
    return data


def unpack(path, size, digest, plain_size, plain_digest):
    require(0 < plain_size <= 48 * 1024**2, "Unreasonable expanded length")
    raw = read_file(path, size)
    require(sha(raw) == digest, f"Wrong archive digest at {path}")
    decoder = lzma.LZMADecompressor(format=lzma.FORMAT_XZ, memlimit=96 * 1024**2)
    data = decoder.decompress(raw, max_length=plain_size + 1)
    require(decoder.eof and not decoder.unused_data and len(data) == plain_size
            and sha(data) == plain_digest, f"Changed compressed stream at {path}")
    return data


def check(data, digest, record):
    require(len(data) == record["bytes"] and sha(data) == digest, "Changed file " + digest)
    blob = hashlib.sha1(f"blob {len(data)}\0".encode() + data, usedforsecurity=False)
    require(blob.hexdigest() == record["git_blob_sha1"], "Wrong Git blob " + digest)


def direct(directory, name):
    parent = directory.absolute()
    require(parent.resolve(strict=True) == parent and parent.is_dir(), "Use a physical input directory")
    path = parent / name
    require(safe_path(name) and path.resolve(strict=True) == path, "Do not use links for archive data")
    return path


def query(index, member, block_ids, edition=None):
    """Retain each recorded result and join only on that version's exact entry ID."""
    editions = versions(index) if edition is None else [edition]
    label = "books/" + member + ".jsonl"
    require(label in index["groups"] and edition in [None] + versions(index), "Unknown member or release")
    require(block_ids and all(type(n) is int and n > 0 for n in block_ids), "Use positive block numbers")
    paths = index["paths"]
    rows = {n: {} for n in block_ids}
    selected = {paths[v + "/" + label] for v in editions}
    needed = defaultdict(set)
    for digest, data in expand(index, label, selected):
        for line, raw in enumerate(io.BytesIO(data), 1):
            record = json.loads(raw, object_pairs_hook=unique)
            n = record["block"]
            if n not in rows:
                continue
            for version in editions:
                if paths[version + "/" + label] != digest:
                    continue
                require(version not in rows[n], "Duplicate block")
                entry = record["parent"]
                pkey = paths[version + "/parents.jsonl"]
                if entry is not None:
                    needed[pkey].add(entry)
                rows[n][version] = dict(book_line=line, file_sha256=digest, row=record,
                                        parents_sha256=pkey, parent_entries=[])
    # A blank block can have no record in the early text-unavailable release.
    if not all(rows.values()):
        require(edition == ORIGINAL_WITHOUT_TEXT, "Unknown block for this selection")
        total = max(index["objects"][digest]["lines"] for digest in index["groups"][label]["sources"])
        require(max(block_ids) <= total, "Unknown block for this member")
    parents = defaultdict(list)
    if needed:
        for digest, data in expand(index, "parents.jsonl", set(needed)):
            for line, raw in enumerate(io.BytesIO(data), 1):
                ref = json.loads(raw, object_pairs_hook=unique)
                cid = ref["entry_cid"]
                if cid in needed[digest]:
                    parents[digest, cid].append(dict(line=line, record=ref))
    for n, matches in rows.items():
        for version in editions:
            if version not in matches:
                matches[version] = dict(row=None, parent_entries=[], status="no_record")
                continue
            item = matches[version]
            cid = item["row"]["parent"]
            if cid is None:
                item["status"] = "no_parent_recorded"
                continue
            refs = parents[item["parents_sha256"], cid]
            item["parent_entries"] = refs
            item["status"] = ("missing_entry" if not refs else
                              "single_entry" if len(refs) == 1 else "multiple_entries")
    return rows


def check_links(index):
    """Check references across every retained release, without opening external corpora."""
    order = versions(index)
    bits = {name: 1 << pos for pos, name in enumerate(order)}
    entry_set = defaultdict(int)
    signatures = {}
    stats = {name: Counter() for name in order}
    used = {name: set() for name in order}
    files = index["paths"]
    label = "parents.jsonl"
    for digest, data in expand(index, label, set(index["groups"][label]["sources"])):
        active = [v for v in order if files[v + "/" + label] == digest]
        mask = sum(bits[v] for v in active)
        for line in io.BytesIO(data):
            parent = json.loads(line, object_pairs_hook=unique)
            entry = parent["entry_cid"]
            signature = sha(line)
            require(not entry_set[entry] & mask, "Duplicate in one release")
            require(signatures.setdefault(entry, signature) == signature, "Conflicting records for an ID")
            entry_set[entry] |= mask
    for label, group in index["groups"].items():
        if not label.startswith("books/"):
            continue
        for digest, data in expand(index, label, set(group["sources"])):
            active = [v for v in order if files[v + "/" + label] == digest]
            mask = sum(bits[v] for v in active)
            linked = set()
            with_parent = absent = 0
            for line in io.BytesIO(data):
                record = json.loads(line, object_pairs_hook=unique)
                cid = record["parent"]
                require((cid is not None) == (record["result"] == "unique_literal"),
                        "Different kind of literal association")
                if cid is None:
                    absent += 1
                    continue
                require(entry_set.get(cid, 0) & mask == mask, "Parent missing in this release")
                linked.add(cid)
                with_parent += 1
            for version in active:
                used[version].update(linked)
                stats[version].update(with_parent=with_parent, without_parent=absent)
    for name in stats:
        stats[name]["referenced_ids"] = len(used[name])
    return dict(versions=stats, parent_ids=len(entry_set),
                associations=sum(t["with_parent"] for t in stats.values()),
                scope="Within-version link targets. Totals include repeated historical versions.")


BOOKS_SHA = "5651b162f2224418e13606c9aa02955c583ae2958e105c6876174057acaf2986"
PILOT_SHA = "352add1faedcf88e82f96ea61fd3e0ae7865414ad846f035eabe7e1dff979521"
PILOT_FILE = "title-10-us-pl-119-102-unsigned-review.zip"
SAMPLE_SHA = "418b4cf890bdde04b1980ff0da4597523c2bc8758e49f7cc500bee3053873110"
SAMPLE_LINES = (44, 45, 36639, 36640)
SAMPLE_BLOCKS = (42, 43, 31219, 31220)
ORIGINAL_WITHOUT_TEXT = SERIES + "text-bytes-absent-v1"


def book_inventory():
    data = read_file(direct(ROOT, "books.json"), 59736)
    require(sha(data) == BOOKS_SHA, "Unexpected book inventory")
    book = json.loads(data, object_pairs_hook=unique)
    require(book["archive_sha256"] == "55c8d19543c4a972a33e33532b592ac3984c83fdcb04de9f5a64ef1f8483d300"
            and len({x["member"] for x in book["members"]}) == len(book["members"]) == 58,
            "Different OLRC archive or book list")
    return book


def part(row):
    """Read the text pieces from the pinned USCodeBody tables without evaluating any code."""
    require(row.endswith(b"\n"), "Incomplete title row")
    fields = row[:-1].split(b"\t")
    require(len(fields) in (9, 12) and all(c.isdigit() for c in fields[:7]), "Title record shape")
    kind = fields[7]
    require(kind in (b"b", b"g", b"f", b"s") and (len(fields) == 9 or kind == b"s"),
            "Unknown title field")
    data = b"".join(fields[8:11])
    require(bool(data) == (kind != b"b"), "Blank block marker")
    return tuple(int(x) for x in fields[:7]), data


def blocks(data):
    previous = node = owner = offset = chars = size = 0
    current = bytearray()
    for row in io.BytesIO(data):
        (key, num, who, char_at, byte_at, local, flags), text = part(row)
        require(num and flags < 512, "Bad node or flags")
        if key == previous + 1:
            if previous:
                yield previous, owner, bytes(current)
                chars += 1
                size += 1
            previous, node, owner, offset = key, num, who, 0
            current.clear()
        else:
            require(previous > 0 and (key, num, who) == (previous, node, owner)
                    and current and text, "Unexpected continuation")
        require((chars, size, offset) == (char_at, byte_at, local), "Wrong piece coordinates")
        count = len(text.decode("utf-8"))
        current.extend(text)
        chars += count
        size += len(text)
        offset += count
    if previous:
        yield previous, owner, bytes(current)


def check_books(index, root):
    """Compare each stored text digest to its source in the parallel Lean book tables."""
    inventory = book_inventory()
    totals = {k: Counter() for k in versions(index)}
    counts = Counter()
    for item in inventory["members"]:
        name = item["member"]
        title = "USCodeBooks/T" + name[3:-4] + ".tsv"
        label = "books/" + name + ".jsonl"
        data = read_file(direct(root, title))
        require(sha(data) == item["data_sha256"], "Incorrect table " + title)
        if name == "usc10.xml":
            sample = b"".join(raw for pos, raw in enumerate(io.BytesIO(data), 1) if pos in SAMPLE_LINES)
            require(sha(sample) == SAMPLE_SHA, "Different Title 10 sample")
        text_digests = {}
        view = hashlib.sha256()
        blanks = set()
        for number, owner, text in blocks(data):
            view.update(text + b"\n")
            text_digests[number] = (sha(text), owner)
            if not text:
                blanks.add(number)
        require(view.hexdigest() == item["view_sha256"]
                and item["counts"].get("blocks", 0) == len(text_digests)
                and item["counts"].get("rows", 0) == data.count(b"\n"), "Changed source view")
        counts.update(tables=1, parts=data.count(b"\n"), blocks=len(text_digests), blanks=len(blanks))
        needed = {index["paths"][v + "/" + label] for v in totals}
        for digest, source in expand(index, label, needed):
            result = Counter()
            seen = set()
            for line in io.BytesIO(source):
                row = json.loads(line, object_pairs_hook=unique)
                n = row["block"]
                require(n in text_digests and n not in seen, "Unexpected block reference")
                seen.add(n)
                expected, owner = text_digests[n]
                if row["result"] == "text_bytes_absent":
                    require(n not in blanks and row["parent"] is None and row["sha256"] != expected,
                            "Inconsistent absent-text entry")
                    result["without_text"] += 1
                else:
                    if "owner" in row:
                        require(row["owner"] == owner, "Block owner mismatch")
                        result["matching_owner"] += 1
                    else:
                        result["omitted_owner"] += 1
                    require(row["sha256"] == expected,
                            "Content mismatch")
                    result["matching"] += 1
            for version in totals:
                if index["paths"][version + "/" + label] == digest:
                    no_text = version == ORIGINAL_WITHOUT_TEXT
                    missing = set(text_digests) - seen
                    require(missing == (blanks if no_text else set())
                            and result["without_text" if no_text else "matching"] == len(seen),
                            "Unexpected block coverage")
                    totals[version].update(result)
                    totals[version]["missing"] += len(missing)
    require(counts == dict(tables=58, parts=852898, blocks=692662, blanks=872),
            "Unexpected source totals")
    return dict(coverage=counts, versions=totals, archive_sha256=inventory["archive_sha256"],
                scope="Source table identity and block text only. No parent, legal or proof validation.")


def read_pilot():
    raw = read_file(direct(ROOT, PILOT_FILE), 45045)
    require(sha(raw) == PILOT_SHA, "Wrong unsigned review archive")
    with zipfile.ZipFile(io.BytesIO(raw)) as z:
        members = z.infolist()
        require(len(members) == len(set(z.namelist())) == 8
                and all(0 < m.file_size < 2**20 and safe_path(m.filename) for m in members),
                "Invalid review archive")
        entries = {m.filename: z.read(m) for m in members}
    sums = entries.pop("SHA256SUMS").decode("ascii").splitlines()
    require(sorted(sums) == sorted(sha(b) + "  " + n for n, b in entries.items()),
            "Review file checksums")
    review = json.loads(entries["source-index.json"], object_pairs_hook=unique)
    require(review["packet_sha256"] == sha(entries["review-packets.json"])
            and review["source_only"] is True and review["responses"] == review["goals"] == 0
            and all(review[k] is False for k in ("admission", "review_signed", "training")),
            "Expected original unanswered material")
    doc = json.loads(entries["review-packets.json"], object_pairs_hook=unique)
    forms = [json.loads(entries[n], object_pairs_hook=unique)
             for n in sorted(entries) if n.startswith("returns/")]
    require(len(forms) == 4 and review["preparation_manifest_sha256"]
            == doc["source_preparation_manifest_sha256"], "Wrong review template version")
    inventory = book_inventory()
    book = next(r for r in inventory["members"] if r["member"] == "usc10.xml")
    require(review["archive"]["sha256"] == inventory["archive_sha256"]
            and review["member"] == book["member"] and review["member_sha256"] == book["xml_sha256"]
            and review["archive"]["release_point"] == "us/pl/119/102", "Wrong edition or member")
    table = read_file(direct(ROOT, "T10-sample.tsv"), 638)
    require(sha(table) == SAMPLE_SHA, "Sample differs from pinned lines")
    return review, doc["packet"], forms, table, book


def selected(text, chars, offsets, digest):
    lo, hi = chars
    start, stop = offsets
    require(0 <= lo < hi <= len(text) and start == len(text[:lo].encode())
            and stop == len(text[:hi].encode()), "Bad half-open span")
    source = text[lo:hi]
    require(source.encode() == text.encode()[start:stop] and sha(source.encode()) == digest,
            "Span content differs")
    return source


def pilot(index):
    review, packet, forms, table, book = read_pilot()
    views = {r["source_version_cid"]: r for r in packet["source_views"]}
    require(len(views) == len(packet["source_views"]) == 3, "Missing source view")
    for view in views.values():
        raw = view["text"].encode()
        require(sha(raw) == view["text_sha256"] and len(raw) == view["utf8_bytes"]
                and len(view["text"]) == view["char_count"], "Source view changed")
    joins = query(index, "usc10.xml", SAMPLE_BLOCKS)
    findings = []
    for i, (n, line, review_row, unit, form, data) in enumerate(zip(
            SAMPLE_BLOCKS, SAMPLE_LINES, review["rows"], packet["unit_packets"],
            forms, io.BytesIO(table), strict=True)):
        require(form["queue_ordinal"] == unit["queue_ordinal"] == review_row["queue"] == i
                and form["packet_sha256"] == review["packet_sha256"]
                and form["dependency_manifest_sha256"] == unit["dependency_manifest_sha256"]
                and form["preparation_manifest_sha256"] == review["preparation_manifest_sha256"]
                and form["request_sha256"] == unit["source_review_request_ref"]["sha256"] == review_row["request"]
                and form["subject_sha256"] == unit["source_review_subject_ref"]["sha256"] == review_row["subject"],
                "Inconsistent queue or request")
        response = form["response"]
        require(all(response[k] is None for k in ("review_id", "principal_id", "role", "issued_at_utc"))
                and len(response["answers"]) == 9 and all(
                    all(a[key] is None for key in ("disposition", "finding", "rationale"))
                    and not a["evidence_refs"] for a in response["answers"]),
                "Expected a blank response")
        occ = unit["quoted_source_occurrence"]["source_occurrence_record"]
        require(occ["record_cid"] == review_row["occurrence"]
                and occ["source_version_cid"] == review_row["source_version"]
                and occ["span_sha256"] == review_row["source_sha256"]
                and [occ["start_char"], occ["end_char"]] == review_row["source_chars"]
                and [occ["start_utf8"], occ["end_utf8"]] == review_row["source_utf8"],
                "Source occurrence changed")
        view = views[review_row["source_version"]]["text"]
        raw = selected(view, review_row["source_chars"], review_row["source_utf8"],
                       review_row["source_sha256"])
        paired = selected(view, review_row["paired_chars"], review_row["paired_utf8"],
                          review_row["paired_sha256"])
        require(raw == occ["span_text"] and raw.strip() == paired
                and review_row["paired_chars"][0] == occ["start_char"] + len(raw) - len(raw.lstrip()),
                "Unfaithful boundary trimming")
        fields, body = part(data)
        label = ("(1) ", "(2) ", "", "")[i]
        require(fields[0] == n and paired == label + body.decode("utf-8"), "Wrong source block")
        if i >= 2:
            require(data[:-1].split(b"\t")[9::2] == [b"may", b"P"], "Candidate cue changed")
        alignments = {}
        for version, link in joins[n].items():
            row = link["row"]
            require(row and row["block"] == n, "Missing sample")
            if version == ORIGINAL_WITHOUT_TEXT:
                require(link["status"] == "no_parent_recorded" and row["result"] == "text_bytes_absent"
                        and row["sha256"] != sha(body), "Original absence lost")
                alignments[version] = dict(result=row["result"], parent=None)
                continue
            has_owner = "owner" in row
            require(has_owner == (version != SERIES + "title-scoped-literal-v1")
                    and (not has_owner or row["owner"] == fields[2]), "Unexpected owner field")
            require(row["sha256"] == sha(body)
                    and row["result"] == "unique_literal" and link["status"] == "single_entry",
                    "Sample has no exact historical association")
            parent = link["parent_entries"][0]["record"]
            require(parent["entry_cid"] == row["parent"] and parent["release_point"] == "us/pl/119/102"
                    and parent["legal_id"] == "usc:us:10:" + review_row["section"],
                    "Different entry, member or section")
            alignments[version] = dict(result=row["result"], entry=parent["entry_cid"],
                                       legal_id=parent["legal_id"], parent_text_sha256=parent["text_sha256"],
                                       parent_chars=row["char_span"], parent_utf8=row["utf8_span"],
                                       block_owner=row.get("owner"), split=row.get("split"))
        findings.append(dict(section=review_row["section"], block=n, title_line=line,
                             source_version=review_row["source_version"], occurrence=review_row["occurrence"],
                             source_chars=review_row["source_chars"], source_utf8=review_row["source_utf8"],
                             source_sha256=review_row["source_sha256"], paired_chars=review_row["paired_chars"],
                             paired_utf8=review_row["paired_utf8"], paired_sha256=review_row["paired_sha256"],
                             printed_label=label, block_sha256=sha(body), text=paired, versions=alignments))
    return dict(source_only=True, admission=False, training=False, responses=0, review_signed=False,
                scoped_original_packet=PILOT_SHA, tsv_sha256=book["data_sha256"], findings=findings)


def sync_folder(directory):
    if os.name == "posix":
        flags = os.O_RDONLY | getattr(os, "O_DIRECTORY", 0) | getattr(os, "O_NOFOLLOW", 0)
        fd = os.open(directory, flags)
        try:
            require(stat.S_ISDIR(os.fstat(fd).st_mode), "Expected a real directory")
            os.fsync(fd)
        finally:
            os.close(fd)


def write_new(path, data):
    flags = os.O_WRONLY | os.O_EXCL | os.O_CREAT | getattr(os, "O_BINARY", 0)
    with os.fdopen(os.open(path, flags, 0o600), "wb") as stream:
        stream.write(data)
        stream.flush()
        os.fsync(stream.fileno())


def verify_tree(dest, names):
    # Read actual directory entries to catch case folding and spelling changes.
    seen = set()
    folders = [dest]
    for folder in folders:
        for path in folder.iterdir():
            if path == dest / MARKER:
                continue
            rel = path.relative_to(dest).as_posix()
            require(not path.is_symlink(), "Unexpected link during restore")
            if path.is_dir():
                folders.append(path)
                continue
            require(rel in names and rel not in seen and path.is_file(),
                    "Unexpected restored file " + rel)
            require(sha(read_file(path)) == names[rel], "Restore mismatch for " + rel)
            seen.add(rel)
    require(seen == set(names), "Directory spelling or inventory mismatch")
    expected_dirs = {dest / d for name in names for d in Path(name).parents}
    require({p.relative_to(dest).as_posix() for p in folders}
            == {p.relative_to(dest).as_posix() for p in expected_dirs},
            "Unexpected restored directories")
    for folder in reversed(folders):
        sync_folder(folder)


WARNING = b"Recovery incomplete. Use a fresh destination.\n"


def prepare_destination(dest):
    require(not dest.exists() and not dest.is_symlink(), "Use a new destination")
    require(dest.parent.resolve(strict=True) == dest.parent.absolute(),
            "Use a parent directory without symlink or parent traversal")
    dest.mkdir(mode=0o700)
    marker = dest / MARKER
    write_new(marker, WARNING)
    sync_folder(dest)
    sync_folder(dest.parent)


def finish_destination(dest, names):
    marker = dest / MARKER
    verify_tree(dest, names)
    require(read_file(marker, len(WARNING)) == WARNING, "Changed restore marker")
    marker.unlink()
    sync_folder(dest)


def recover(index, names, dest):
    targets = defaultdict(list)
    for path, digest in names.items():
        require(safe_path(path) and path.split("/", 1)[0].lower() != MARKER,
                "Unsafe or reserved output path")
        targets[digest].append(path)
    if dest is not None:
        dest = dest.absolute()
        prepare_destination(dest)
    total = 0
    for digest, data in sources(index, names):
        total += len(data) * len(targets[digest])
        if dest is None:
            continue
        for name in targets[digest]:
            out = dest / name
            out.parent.mkdir(parents=True, mode=0o700, exist_ok=True)
            require(out.parent.resolve() == out.parent, "Changed destination")
            write_new(out, data)
    if dest is not None:
        finish_destination(dest, names)
    print(f"Verified {len(names)} paths, {len(targets)} distinct objects, {total} bytes.")


def check_tree(index, names, src):
    require(src.is_dir() and src.resolve(strict=True) == src.absolute(), "Expected a physical source folder")
    require(not (src / MARKER).exists() and not (src / MARKER).is_symlink(), "Unfinished restoration")
    if len(names) == len(index["paths"]):
        # Scope-specific comparisons can run against a complete tree. For
        # the entire snapshot, reject extra files and directories as well.
        directories = {d.as_posix() for name in names for d in Path(name).parents}
        pending = [src]
        for directory in pending:
            for path in directory.iterdir():
                rel = path.relative_to(src).as_posix()
                require(not path.is_symlink(), "Unexpected link in snapshot")
                if path.is_dir():
                    require(rel in directories, "Extra directory " + rel)
                    pending.append(path)
                else:
                    require(rel in names and path.is_file(), "Extra file " + rel)
    for p, digest in names.items():
        row = index["objects"][digest]
        check(read_file(direct(src, p), row["bytes"]), digest, row)
    print(f"Compared {len(names)} archived paths in place.")


def main():
    cli = argparse.ArgumentParser(description=__doc__, allow_abbrev=False)
    commands = cli.add_subparsers(dest="action", required=True)
    for action in ("summary", "pilot", "check-links"):
        commands.add_parser(action)
    for action in ("list", "parts", "verify", "restore", "compare"):
        sub = commands.add_parser(action)
        if action in ("restore", "compare"):
            sub.add_argument("folder", type=Path)
        sub.add_argument("scope", help="all, pilot, a release, archive path or filename relative to a release")
    books = commands.add_parser("check-books")
    books.add_argument("library", type=Path, help="restored directory containing USCodeBooks")
    lookup = commands.add_parser("lookup", allow_abbrev=False)
    lookup.add_argument("member", help="for example usc10.xml")
    lookup.add_argument("block", type=int)
    lookup.add_argument("--version", help="restrict the search to an exact archived release directory")
    args = cli.parse_args()
    index = load()
    if args.action == "summary":
        result = summary(index)
    elif args.action == "lookup":
        hits = query(index, args.member, (args.block,), args.version)[args.block]
        result = dict(member=args.member, block=args.block, versions=hits)
    elif args.action == "pilot":
        result = pilot(index)
    elif args.action == "check-links":
        result = check_links(index)
    elif args.action == "check-books":
        result = check_books(index, args.library)
    else:
        names = selection(index, args.scope)
        if args.action == "list":
            for name, digest in sorted(names.items()):
                print(digest, index["objects"][digest]["bytes"], name, sep="\t")
        elif args.action == "parts":
            parts(index, names)
        elif args.action == "compare":
            check_tree(index, names, args.folder)
        else:
            recover(index, names, args.folder if args.action == "restore" else None)
        return
    print(json.dumps(result, indent=2, sort_keys=True, ensure_ascii=True))


if __name__ == "__main__":
    try:
        main()
    except (OSError, ValueError, TypeError, EOFError, KeyError, IndexError, StopIteration,
            struct.error, zipfile.BadZipFile, lzma.LZMAError) as exc:
        print("Recovery failed", exc, file=sys.stderr)
        raise SystemExit(2)
