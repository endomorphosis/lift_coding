"""Verify the offline historical inventory and read a recovered Lean source group."""
from argparse import ArgumentParser
from collections import Counter
from hashlib import sha256
import json
from pathlib import Path
import re
import sys
from zipfile import ZipFile

ROOT = Path(__file__).resolve().parent
HASH = re.compile(r"[a-f0-9]{64}")
PART = re.compile(r"[A-Za-z0-9_-][A-Za-z0-9._-]*")
INDEX_SHA = "6fea5d2d18bde09754c6b1e924e2109807b189d6ee10008cf2f02e97b2329b6c"


def check(ok, message):
    if not ok:
        raise ValueError(message)


def digest(raw):
    return sha256(raw).hexdigest()


def verify(root):
    raw = (root / "index.json").read_bytes()
    check(digest(raw) == INDEX_SHA, "index checksum mismatch")
    data = json.loads(raw)
    check(data["schema"] == "legalir-source-groups/v1" and data["authority"] is False
          and data["qualification"] is False and data["scope"] == "draft-source-only",
          "unexpected draft metadata")
    names = {}
    counts = Counter()
    roots = visits = 0
    for group, collection in data["trees"].items():
        pairs = collection["files"]
        key = digest(json.dumps(pairs, sort_keys=True, separators=(",", ":")).encode("ascii"))
        check(group == key and pairs, "inconsistent source group")
        n = collection["observations"]
        check(type(n) is int and n > 0, "invalid count")
        roots += n
        visits += n * len(pairs)
        for name, blob in pairs.items():
            check(all(PART.fullmatch(part) for part in name.split("/")), "invalid source name")
            check(HASH.fullmatch(blob) is not None, "invalid content ID")
            names[blob] = "objects/" + blob + ".lean.DATA"
            counts[name, blob] += n
    check(roots == data["observations"] and visits == data["occurrences"], "total mismatch")
    check(names.keys() == data["files"].keys(), "unreferenced or missing source")
    rows = ["module_path\tsha256\tbytes\tobservations\n"]
    for (name, blob), count in sorted(counts.items()):
        rows.append(f"{name}\t{blob}\t{data['files'][blob]}\t{count}\n")
    check((root / "sources.tsv").read_bytes() == "".join(rows).encode(), "catalog mismatch")
    files = {}
    with ZipFile(root / "sources.zip") as archive:
        members = archive.namelist()
        check(len(set(members)) == len(members) and set(names.values()) == set(members),
              "unexpected or duplicate ZIP members")
        for blob, name in names.items():
            size = data["files"][blob]
            check(archive.getinfo(name).file_size == size, "size mismatch")
            body = archive.read(name)
            check(len(body) == size and digest(body) == blob, "source checksum mismatch")
            files[blob] = body
    return data, files


def main():
    parser = ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest="action", required=True)
    commands.add_parser("verify")
    commands.add_parser("find").add_argument("name", help="case-insensitive module path fragment")
    show = commands.add_parser("show")
    show.add_argument("id", help="SHA-256 of the source bytes, from sources.tsv")
    recover = commands.add_parser("save")
    recover.add_argument("group", help="full group ID from find")
    recover.add_argument("destination", type=Path, help="a new directory for inert copies")
    args = parser.parse_args()
    data, files = verify(ROOT)
    if args.action == "verify":
        print(f"Verified {len(files):,} distinct byte strings across {len(data['trees']):,} "
              f"groups and {data['occurrences']:,} path observations.")
    elif args.action == "find":
        matched = False
        for group, collection in data["trees"].items():
            for path, blob in collection["files"].items():
                if args.name.casefold() in path.casefold():
                    print(group, path, blob, sep="\t")
                    matched = True
        if not matched:
            parser.error("no matching paths")
    elif args.action == "show":
        if args.id not in files:
            parser.error("unknown source ID")
        sys.stdout.buffer.write(files[args.id])
    else:
        if args.group not in data["trees"]:
            parser.error("unknown source group")
        args.destination.mkdir(mode=0o700)
        for path, blob in data["trees"][args.group]["files"].items():
            target = args.destination / (path + ".DATA")
            target.parent.mkdir(parents=True, exist_ok=True)
            with target.open("xb") as output:
                output.write(files[blob])


if __name__ == "__main__":
    main()
