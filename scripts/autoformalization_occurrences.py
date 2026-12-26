#!/usr/bin/env python3
"""Check AP1 view occurrences against a pinned USLM archive and its candidate tables."""

from __future__ import annotations

import argparse
import hashlib
import os
import stat
import sys
import tempfile
import unicodedata
import zlib
from pathlib import Path
from xml.etree import ElementTree
from zipfile import BadZipFile

if __package__:
    from . import autoformalization_provenance_join as join
else:
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    import autoformalization_provenance_join as join

bundle = join.bundle
coverage = join.coverage
catalog = bundle.catalog
av = bundle.av
require = av.require
same = bundle.same
DEFAULT = coverage.DEFAULT.with_name("autoformalization-occurrences.json")
SERIES = {
    "lw": coverage.SERIES["lw"],
    "ap": coverage.SERIES["ap"],
    "xml": "reversible-section-cache-v1",
}
SELECTION_SHA256 = "250dfba5d3622a7094a480413f6f10918657f4d2c56112011209c5041b068f63"
COVERAGE_SHA256 = "23fc29c27b28146d8a076b4f57aa2d1d59b0d9a26ea36b38cd2369e3a480f62d"
# Compression can vary across versions of zlib. Bind both the decoded JSONL
# stream and its complete first line, including every source and scope field.
STREAMS = {
    "portable": dict(
        bytes=114391461,
        sha256="0e518d4e9874334810da6334f775725c74362751e28a3b716c4d657eaa983f8a",
        header_sha256="59a2bd966e2f412469f5acf546fd4ac5135ae86c09d2c9478118d47c3361c771",
        term_rows=0,
    ),
    "bound": dict(
        bytes=127227828,
        sha256="8d1071355d4824a98d1e5ec203d0bd280e8858d07bd7c7ffc44d0827611ab943",
        header_sha256="4ecbcbefcecff0a1c59185c4f9d3852391a4e9bd545324960f549feef5809686",
        term_rows=541565,
    ),
}
# Decoded SHA-256 from the first complete portable join, before tracing Unicode.
PREVIOUS = {
    "records": "7b84ee8b446ccb65959f6fdf77bea35d6e0760c2987d1a46303264968b53fbc7",
    "targets": "c6fdf81489875045a0756050f3be593b4884d7db7879fbee66151f0291e5c118",
    "views": "670cd29bbdc72a3646e42ef927ad1356cc4ef64414b3ab1f506b2932bcf0614b",
}
ROLE_COUNTS = dict(train=50406, validation=6240, holdout=3092, canary=3193)
# The v2 digest binds the new per-view support and every ambiguity flag.
TRACED_VIEWS = "e3977b53789dceeb61bff3b9155f9af6d895db140de20be2d123c43263a0df84"
UNICODE = "15.0.0"
CHUNK = 1 << 20


def resolve(selection, releases):
    coverage_plan = av.parse(coverage.DEFAULT.read_bytes())
    require(
        av.sha(av.encode(selection)) == SELECTION_SHA256
        and av.sha(av.encode(coverage_plan)) == COVERAGE_SHA256
        and selection["schema"] == "uscode-occurrence-joins/v1"
        and set(selection["roles"]) == set(SERIES)
        and selection["source"] == coverage_plan["source"]
        and selection["manifest"] == coverage_plan["manifest"],
        "occurrence selection, source or manifest changed",
    )
    for k in ("lw", "ap"):
        same(selection["roles"][k], coverage_plan["roles"][k], "coverage role changed")
    return {
        k: bundle._pin(k, suffix, selection["roles"][k], releases) for k, suffix in SERIES.items()
    }


def _path(path):
    path = Path(path).expanduser().absolute()
    require(path.resolve(strict=True) == path and path.is_file(), "redirected occurrence input")
    return path


def _archive(path, entry):
    file = _path(path)
    require(
        file.stat().st_size == entry["bytes"]
        and join._digest_file(file)["sha256"] == entry["sha256"],
        "wrong House archive commitment",
    )
    return file


def _stream(path):
    """Bound compressed and expanded data. Reject suffixes and concatenated streams."""
    file = _path(path)
    before = av._identity(file)
    require(0 < before[2] <= join.VIEWS_LIMIT, "coverage input size")
    packed = hashlib.sha256()
    decoded = hashlib.sha256()
    n = 0
    header = b""
    decoder = zlib.decompressobj(16 + zlib.MAX_WBITS)
    with file.open("rb") as src:
        while block := src.read(CHUNK):
            packed.update(block)
            while block:
                raw = decoder.decompress(block, min(CHUNK, join.VIEWS_LIMIT - n + 1))
                n += len(raw)
                require(
                    n <= join.VIEWS_LIMIT and not decoder.unused_data,
                    "oversized coverage stream or trailing bytes",
                )
                if not header.endswith(b"\n"):
                    header += raw.split(b"\n", 1)[0] + (b"\n" if b"\n" in raw else b"")
                    require(len(header) <= join.LINE_LIMIT, "oversized coverage header")
                decoded.update(raw)
                block = decoder.unconsumed_tail
        require(
            src.tell() == before[2] and av._identity(file) == before, "changing coverage ledger"
        )
    require(decoder.eof and header.endswith(b"\n"), "incomplete coverage stream")
    for label, pin in STREAMS.items():
        if (n, decoded.hexdigest(), av.sha(header)) == (
            pin["bytes"],
            pin["sha256"],
            pin["header_sha256"],
        ):
            return label, dict(bytes=before[2], sha256=packed.hexdigest())
    raise ValueError("unrecognized decoded coverage ledger or header")


def _headers(data, roles, selection):
    headers = {}
    for role, pin in roles.items():
        bundle._inventory(data.folders[role], data.members[role])
        headers[role] = bundle._payloads(
            data, role, pin, schema=join.SCHEMAS[role], packed=join.PACKED.get(role, ())
        )
    lw, ap, xml = (headers[k] for k in SERIES)
    require(
        selection["source"] == lw["edition"] == ap["edition"] == xml["revision"]
        and selection["house"]["sha256"] == xml["archive"] == ap["archive"]
        and coverage.POINT == lw["release"] == ap["point"] == xml["edition"]
        and ap["previous_revision"] == roles["lw"]["revision"]
        and ap["prior_index"] == bundle._hash(ap, "previous/index.json.gz") == roles["lw"]["index"]
        and lw["compiler"] == ap["compiler"] == xml["compiler"] == "leanprover/lean4:v4.34.1"
        and lw["elf"] == ap["elf"]
        and lw["heldout_included"] is ap["heldout_included"] is True
        and xml["unicode"] == UNICODE == unicodedata.unidata_version,
        "incompatible source, predecessor, observation scope or compiler",
    )
    same(lw["assignment"], ap["assignment"], "physical assignments differ")
    wording = data.document("lw", "report.json")
    passages = data.document("ap", "report.json")
    comparison = data.document("xml", "comparison.json.gz")
    coverage._ap_jobs(data, ap, passages)
    require(
        wording["point"] == passages["release_point"] == coverage.POINT
        and wording["release"] == passages["revision"] == selection["source"]
        and wording["reader"] == bundle._hash(lw, "IPFSLogic/USCode/Wording.lean")
        and wording["original"] == lw["physical"]
        and lw["report"] == bundle._hash(lw, "report.json")
        and ap["report"] == bundle._hash(ap, "report.json")
        and wording["complete_replay"] is True
        and passages["exact_bytes_recovered"] is True
        and tuple(passages["language_order"]) == coverage.LANGUAGES
        and sorted(lw["assignment"])
        == sorted(wording["partitions"])
        == sorted(passages["files"])
        == list(coverage.PARTS)
        and comparison["heldout_source"] is True,
        "changed AP1 or USLM observation",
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
    bundle._false(
        comparison,
        "admitted",
        "assignments_changed",
        "formalized",
        "heldout_evaluated",
        "identity_decided",
        "legal_authority",
        "model_execution",
        "proof_authority",
        "proof_of_meaning",
        "reserve_scored",
        "semantic_acceptance",
        "training_execution",
        "training_qualified",
    )


def _totals(checks, source, label, packed):
    hashes = {k: checks["ledgers"][k]["decoded_sha256"] for k in ("records", "targets")}
    hashes["views"] = checks["previous"]["view_targets_decoded_sha256"]
    same(hashes, PREVIOUS, "the original occurrence ledgers did not replay exactly")
    require(
        checks["ledgers"]["views"]["decoded_sha256"] == TRACED_VIEWS,
        "Unicode occurrence links changed",
    )
    same(checks["roles"], ROLE_COUNTS, "record assignments changed")
    same(
        checks["site_contexts"],
        {
            "matched": {"other": 57926, "quoted_in_note": 5005},
            "unmatched_status": {"other": 2564, "quoted_in_note": 2},
            "unmatched_no_status": {"quoted_in_note": 212},
        },
        "section context accounting changed",
    )
    same(
        checks["members_without_sections"],
        ["usc11a.xml", "usc28a.xml", "usc50A.xml"],
        "members without section elements changed",
    )
    same(
        checks["ambiguity"],
        dict(
            groups=45,
            by_site_count={"2": 22, "3": 12, "4": 6, "5": 2, "6": 1, "7": 1, "10": 1},
            by_partition=dict(train=32, holdout=8, validation=5),
            isolated_equal_sides=45,
            records=137,
            views=597,
            record_target_pairs=527,
            view_target_links=2221,
        ),
        "candidate groups changed",
    )
    same(checks["coverage_stream"], STREAMS[label], "view ledger commitment changed")
    same(checks["coverage_ledger"], packed, "view transport changed during replay")
    require(
        checks["source"] == source
        and checks["coverage_selection"] == COVERAGE_SHA256
        and checks["coverage_term_fingerprint_rows"] == STREAMS[label]["term_rows"]
        and checks["records"] == checks["passages"]["entries"] == sum(ROLE_COUNTS.values())
        and checks["views"] == 541565
        and checks["counts"]["record_target_pairs"] == 63321
        and checks["counts"]["sites_without_records"] == 2778
        and checks["counts"]["sites_with_multiple_records"] == 137
        and checks["ambiguous_views"] == checks["ambiguity"]["views"] == 597
        and checks["ambiguous_records"] == checks["ambiguity"]["records"] == 137
        and checks["unambiguous_views"] == 540968
        and checks["unambiguous_records"] == 62794
        and checks["ledgers"]["views"]["rows"] == 543189
        and checks["ledgers"]["targets"]["rows"] == 65709,
        "wrong physical, candidate or view denominator",
    )


def _output(root, ledgers, out, roles, views, house_zip):
    coverage._outputs(roles, root, ledgers, out, views, house_zip)
    if ledgers is None:
        return None
    directory = Path(ledgers).expanduser().absolute()
    require(
        not stat.S_IMODE(directory.parent.stat().st_mode) & 0o077,
        "ledger directory requires a private parent",
    )
    if out is not None:
        report = Path(out).expanduser().absolute()
        require(
            not directory.is_relative_to(report) and not report.is_relative_to(directory),
            "report and ledger outputs overlap",
        )
    return directory


def _publish(stage, destination, ledgers):
    """Install exactly three closed files under a new private directory."""
    want = {rec["member"]: rec for rec in ledgers.values()}
    require(
        set(want)
        == {"records.jsonl.gz", "targets.jsonl.gz", "view-targets.jsonl.gz"}
        == {p.name for p in stage.iterdir()},
        "incorrect occurrence ledger inventory",
    )
    for key, spec in want.items():
        same(
            join._digest_file(stage / key),
            {k: spec[k] for k in ("bytes", "sha256")},
            "changed ledger",
        )
    destination.mkdir(mode=0o700)
    installed = []
    try:
        for key in sorted(want):
            os.link(stage / key, destination / key)
            installed.append(key)
    except OSError:
        # A full disk can interrupt installation. Remove only the hard links
        # we just created, and leave any independently created file alone.
        for key in installed:
            target = destination / key
            if target.exists() and not target.is_symlink() and target.samefile(stage / key):
                target.unlink()
        if not any(destination.iterdir()):
            destination.rmdir()
        raise


def recover(
    selection,
    table,
    directory=None,
    *,
    download=False,
    house_zip=None,
    views=None,
    ledgers=None,
    out=None,
):
    """Preview locally, or check all selected archives and two explicit external files."""
    roles = resolve(selection, table["releases"])
    destination = _output(directory, ledgers, out, roles, views, house_zip)
    result = bundle._report("autoformalization-occurrences-report/v1", selection, table, roles)
    result.update(
        house=selection["house"],
        views=STREAMS,
        coverage_selection=COVERAGE_SHA256,
        unicode_required=UNICODE,
        source_origin_authenticated=False,
        xml_file_byte_offsets=False,
    )
    if directory is None:
        require(
            not download and house_zip is views is ledgers is None,
            "a recovery directory is required for replay",
        )
        return result
    require(house_zip is not None and views is not None, "replay requires --house-zip and --views")
    require(unicodedata.unidata_version == UNICODE, "replay requires Unicode " + UNICODE)
    archive = _archive(house_zip, selection["house"])
    ledger = _path(views)
    label, packed = _stream(ledger)
    data, transfers = bundle._open(table, roles, directory, download)
    _headers(data, roles, selection)

    def checked(output=None):
        checks = join.check(data, archive, ledger, output=output, expected_views=STREAMS[label])
        _totals(checks, selection["source"], label, packed)
        same(
            checks["house_zip"],
            {k: selection["house"][k] for k in ("bytes", "sha256")},
            "House archive changed",
        )
        for role in roles:
            bundle._inventory(data.folders[role], data.members[role])
        return dict(
            result, files_checked=True, checks=checks, transfers=transfers, view_input=label
        )

    if destination is None:
        return checked()
    with tempfile.TemporaryDirectory(prefix=".occurrences-", dir=destination.parent) as stage:
        folder = Path(stage) / "ledgers"
        receipt = checked(folder)
        _publish(folder, destination, receipt["checks"]["ledgers"])
    return receipt


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "directory", nargs="?", type=Path, help="Existing recovered archive directory"
    )
    parser.add_argument(
        "--fetch", action="store_true", help="Fetch only missing selected Hub artifacts anonymously"
    )
    parser.add_argument(
        "--house-zip", type=Path, help="Exact local House XML ZIP from the selected release"
    )
    parser.add_argument("--views", type=Path, help="Gzip JSONL ledger from the coverage reader")
    parser.add_argument(
        "--ledgers", type=Path, help="New subdirectory of a private directory for three ledgers"
    )
    parser.add_argument("--out", type=Path, help="Write a new JSON report")
    options = parser.parse_args(argv)
    try:
        selection = av.parse(DEFAULT.read_bytes())
        result = recover(
            selection,
            catalog.load(),
            options.directory,
            download=options.fetch,
            house_zip=options.house_zip,
            views=options.views,
            ledgers=options.ledgers,
            out=options.out,
        )
        if options.out:
            av.write(options.out.expanduser(), av.encode(result))
        else:
            sys.stdout.buffer.write(av.encode(result))
    except (
        ValueError,
        KeyError,
        TypeError,
        IndexError,
        OSError,
        EOFError,
        RecursionError,
        zlib.error,
        BadZipFile,
        ElementTree.ParseError,
    ) as exc:
        parser.exit(1, f"occurrences: {exc}\n")


if __name__ == "__main__":
    main()
