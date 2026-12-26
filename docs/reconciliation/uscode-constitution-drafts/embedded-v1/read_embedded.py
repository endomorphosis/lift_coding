#!/usr/bin/env python3
"""Verify a fixed, offline LegalIR draft snapshot. Payloads go only to stdout."""
from collections import Counter, defaultdict
import hashlib
import json
import lzma
import os
from pathlib import Path
import re
import stat
import sys

HERE = Path(__file__).resolve().parent
PINS = {   'CATALOG.tsv': [   411370,
                       '9865f95e666c970aa54b14b58285e260446798916d949571ef8ec286c49c0763'],
    'index.json.xz': [   289684,
                         '57d252e86c896303831c7d81e676ae06b7c9feea40d4aadebc1e1a28e2c188f2',
                         2673095,
                         'bfc8101b787e8d33591a35076468c7f8fdab209366d82c893c3b2acb90d8d323'],
    'literals.xz': [   222120,
                       'ed23715c28cdf5774b3a28a66aa9a91d4aeff51c6b366b566b27bca586225a55',
                       13314370,
                       '7a6f3fda62e09880e8ed58ab54af804a2a214737826b87820be0f8503774b7f8'],
    'templates.json': [   5538,
                          'dcd9110fb6453a268ebb9a5e39dfedf872a1c6c152a7ad5914e420020672f498']}


def digest(data):
    return hashlib.sha256(data).hexdigest()


def require(ok):
    if not ok:
        raise ValueError("invalid recovery archive")


def load(name):
    size, sha, *expanded = PINS[name]
    path = HERE / name
    with os.fdopen(os.open(path, os.O_RDONLY | os.O_NOFOLLOW | os.O_NONBLOCK), "rb") as f:
        attrs = os.fstat(f.fileno())
        require(stat.S_ISREG(attrs.st_mode) and attrs.st_size == size)
        data = f.read(size + 1)
    require(len(data) == size and digest(data) == sha)
    if expanded:
        length, raw_hash = expanded
        reader = lzma.LZMADecompressor(format=lzma.FORMAT_XZ, memlimit=64 << 20)
        data = reader.decompress(data, max_length=length + 1)
        require(reader.eof and not reader.unused_data and len(data) == length)
        require(digest(data) == raw_hash)
    return data


def full_hash(key):
    return isinstance(key, str) and re.fullmatch("[a-f0-9]{64}", key) is not None


def read_all():
    meta = json.loads(load("index.json.xz"))
    require(meta["format"] == "legalir-embedded-draft-recovery-v1")
    buf = load("literals.xz")
    templates = json.loads(load("templates.json"))
    catalog = load("CATALOG.tsv").decode().splitlines()
    records = meta["objects"]
    bodies = {}
    offset = 0
    for key in sorted(records):
        row = records[key]
        size = row["bytes"]
        require(full_hash(key) and size > 0 and row["offset"] == offset)
        body = buf[offset:offset + size]
        require(len(body) == size and digest(body) == key)
        body.decode("utf-8")
        bodies[key] = body
        offset += size
    require(offset == len(buf) and len(records) == 3735)
    seen = Counter()
    places = defaultdict(dict)
    formats = Counter()
    for ref, document in meta["parents"].items():
        require(full_hash(ref) and document["bytes"] > 0)
        fmt = document["format"]
        formats[fmt] += 1
        for key, paths in document["refs"].items():
            require(key in records and paths)
            require(len({tuple(path) for path in paths}) == len(paths))
            for path in paths:
                require(all(type(e) in (str, int) for e in path))
                if fmt == "parquet":
                    require(len(path) == 6 and path[4] == "payload_json")
                    require(records[key]["kind"] == "typed_fixture")
                if records[key]["kind"] == "prefix":
                    require(path == ["templates", path[1], "prefix"])
                    require(templates[path[1]]["prefix"].encode() == bodies[key])
            seen[records[key]["kind"]] += len(paths)
            places[key][ref] = paths
    require(formats == {"json": 919, "wire": 128, "parquet": 24})
    require(set(places) == set(records) and seen == meta["counts"])
    require(sum(seen.values()) == 19674 and len(templates) == 5)
    require(len(catalog) == len(records) + 1)
    for key, line in zip(sorted(records), catalog[1:]):
        row = records[key]
        fields = [key, row["kind"], str(row["bytes"]), str(len(places[key])),
                  str(sum(map(len, places[key].values()))), ",".join(row["also_in"]),
                  ",".join(row["module_names"])]
        require(line.split("\t") == fields)
    return meta, bodies, places, catalog


def output(obj):
    print(json.dumps(obj, ensure_ascii=False, sort_keys=True))


def main(args):
    if not (args in (["verify"], ["list"]) or
            (len(args) == 2 and args[0] in ("show", "locations", "members", "list"))):
        raise ValueError("usage")
    meta, bodies, places, catalog = read_all()
    if args[0] == "verify":
        output(dict(objects=len(bodies), literals_bytes=sum(map(len, bodies.values())),
                    parents=len(meta["parents"]), occurrences=sum(meta["counts"].values()),
                    repeated_from_other_collections=sum(bool(v["also_in"]) for v in meta["objects"].values())))
    elif args[0] == "list":
        kind = args[1] if len(args) == 2 else ""
        require(not kind or kind in meta["counts"])
        print(catalog[0])
        for line in catalog[1:]:
            if not kind or line.split("\t")[1] == kind:
                print(line)
    else:
        key = args[1]
        require(full_hash(key))
        if args[0] == "members":
            output(meta["parents"][key])
        elif args[0] == "locations":
            require(key in bodies)
            output(places[key])
        else:
            sys.stdout.buffer.write(bodies[key])


if __name__ == "__main__":
    try:
        main(sys.argv[1:])
    except (ValueError, KeyError, IndexError, TypeError, OSError, lzma.LZMAError):
        sys.exit("Archive check or selection failed. See README.md for verified usage.")
