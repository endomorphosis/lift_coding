#!/usr/bin/env python3
"""Inspect or recover archived U.S. Code pair files without network access."""
import hashlib
import json
import lzma
import re
import sys
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent
INDEX = "ee1b643d4900637b73fdfb54a513b9dd1429c97949d2c440cff93175336e5ed8"
FINITE = "datasets/finite/v1/pairs/"


def require(condition, message):
    if not condition:
        raise ValueError(message)


def sha(data):
    return hashlib.sha256(data).hexdigest()


def blob(data):
    return hashlib.sha1(b"blob %d\0" % len(data) + data).hexdigest()


def verify_bytes(data, pin):
    require(len(data) == pin["bytes"] and sha(data) == pin["sha256"], "content mismatch")


def load(name, pin):
    path = ROOT / name
    require(path.parent == ROOT and path.is_file() and not path.is_symlink(), "missing or unsafe file")
    with path.open("rb") as handle:
        data = handle.read(pin["bytes"] + 1)
    verify_bytes(data, pin)
    return data


def catalog():
    path = ROOT / "index.json"
    require(path.is_file() and not path.is_symlink() and path.stat().st_size < 1024**2, "invalid index")
    data = path.read_bytes()
    require(sha(data) == INDEX, "incorrect index digest")
    return json.loads(data)


def block(index, name):
    desc = index["blocks"][name]
    data = load(name, desc["encoded"])
    size = desc["raw"]["bytes"]
    require(0 < size <= 48 * 1024**2, "invalid block length")
    reader = lzma.LZMADecompressor(format=lzma.FORMAT_XZ, memlimit=128 * 1024**2)
    buf = reader.decompress(data, max_length=size + 1)
    require(reader.eof and not reader.unused_data, "malformed block")
    verify_bytes(buf, desc["raw"])
    return buf


def member(index, path, raw=None):
    require(path in index["files"], "unknown logical path")
    item = index["files"][path]
    span = index["objects"][item["sha256"]]
    if raw is None:
        raw = block(index, span["block"])
    start = span["offset"]
    data = raw[start:start + span["bytes"]]
    verify_bytes(data, item)
    require(blob(data) == item["git_blob_sha1"], "Git blob mismatch")
    if item["lfs_sha256"]:
        require(item["sha256"] == item["lfs_sha256"], "LFS identity mismatch")
    else:
        require(item["git_blob_sha1"] == item["hf_object"], "original Git identity mismatch")
    return data


def verify(index):
    used = {entry["sha256"] for entry in index["files"].values()}
    require(set(index["objects"]) == used, "unexpected object set")
    require(set(index["blocks"]) == {entry["block"] for entry in index["objects"].values()}, "block set")
    tally = Counter()
    finite = {}
    for name in index["blocks"]:
        raw = block(index, name)
        offset = 0
        for h, obj in sorted(index["objects"].items(), key=lambda pair: pair[1]["offset"]):
            if obj["block"] != name:
                continue
            require(obj["offset"] == offset and obj["bytes"] > 0, "unaccounted bytes")
            offset += obj["bytes"]
            tally["distinct_bytes"] += obj["bytes"]
            for path, item in index["files"].items():
                if item["sha256"] != h:
                    continue
                data = member(index, path, raw)
                tally["logical_bytes"] += len(data)
                if path.endswith(".jsonl"):
                    lines = data.splitlines()
                    require(len(lines) == item["rows"], "incorrect record count")
                    tally["logical_rows"] += len(lines)
                    if path.startswith(FINITE):
                        for i, line in enumerate(lines, 1):
                            record = json.loads(line)
                            require(record["split"] == "train" and record["source"] == record["id"], "source labels")
                            actual = sha(record["wording"].encode())
                            require(record["source_sha256"] == actual, "wording hash")
                            finite[path, i] = (sha(record["term"].encode()), actual)
        require(offset == len(raw), "unclaimed tail")
    links = load("finite-links.tsv", index["join"]["table"]).decode().splitlines()
    require(len(links) == index["join"]["row_count"] + 1, "link count")
    seen = set()
    for line in links[1:]:
        path, row, table, target, term, wording = line.split("\t")
        require(re.fullmatch("[0-9a-f]{64}", table) and int(target) > 0, "invalid link")
        require((table, target) not in seen, "duplicate target")
        seen.add((table, target))
        require(finite.pop((path, int(row)), None) == (term, wording), "mismatched row")
    require(not finite and len(seen) == 5539, "incomplete correspondence")
    return dict(tally, distinct_files=len(used), paths=len(index["files"]), finite_links=len(seen))


def main(args):
    index = catalog()
    if args == ["verify"]:
        print(json.dumps(verify(index), sort_keys=True))
    elif args == ["list"]:
        print("bytes\trows\tpath")
        for path, meta in index["files"].items():
            print(meta["bytes"], meta["rows"], path, sep="\t")
    elif len(args) == 2 and args[0] == "show":
        sys.stdout.buffer.write(member(index, args[1]))
    elif len(args) == 3 and args[0] == "row":
        require(args[1].endswith(".jsonl") and re.fullmatch(r"[1-9][0-9]{0,8}", args[2]), "invalid row")
        lines = member(index, args[1]).splitlines()
        require(int(args[2]) <= len(lines), "row out of bounds")
        sys.stdout.buffer.write(lines[int(args[2]) - 1] + b"\n")
    else:
        raise ValueError("use verify, list, show PATH, or row PATH NUMBER")


if __name__ == "__main__":
    try:
        main(sys.argv[1:])
    except (OSError, ValueError, lzma.LZMAError) as error:
        raise SystemExit(str(error))
