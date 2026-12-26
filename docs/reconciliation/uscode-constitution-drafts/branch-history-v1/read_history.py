"""Inspect the LegalIR draft history offline. No source or archived tests are executed."""
import argparse
import hashlib
import json
from pathlib import Path
import sys
import zipfile

ROOT = Path(__file__).resolve().parent
PIN = "b062ced4131becac73215f351abaad34a409da15477b82906a36abd31b39a28e"


def require(condition, explanation):
    if not condition:
        raise ValueError(explanation)


def identify(data):
    return {
        "bytes": len(data),
        "sha256": hashlib.sha256(data).hexdigest(),
        "git_blob_sha1": hashlib.sha1(b"blob %d\0" % len(data) + data).hexdigest(),
    }


def load():
    data = (ROOT / "index.json").read_bytes()
    require(hashlib.sha256(data).hexdigest() == PIN, "Unexpected history index")
    catalog = json.loads(data)
    require(identify((ROOT / "drafts.zip").read_bytes()) == catalog["archive"], "Archive mismatch")
    return catalog


def text(archive, key, metadata):
    raw = archive.read("text/" + key + ".py.DATA")
    require(identify(raw) == metadata["distributed"], "Text digest mismatch")
    require(metadata["original"]["git_blob_sha1"] == key, "Original blob mismatch")
    return raw


def verify(data, archive):
    offline = data["offline"]
    names = {"text/" + name + ".py.DATA" for name in offline} | {"LICENSE.txt"}
    require(names == set(archive.namelist()) and len(names) == len(archive.namelist()),
            "Unexpected archive members")
    require(identify(archive.read("LICENSE.txt")) == data["license"], "License mismatch")
    paths = set()
    edited = 0
    for key, row in offline.items():
        raw = text(archive, key, row)
        paths.add(row["path"])
        if row["original"] != row["distributed"]:
            require(b"<LOCAL_HOME>/" in raw or b"<TEMP>/" in raw, "Missing path replacement")
            edited += 1
    observed = set()
    paths_at_commits = commits = exact = 0
    for role, records in data["commits"].items():
        for old, row in records.items():
            commits += 1
            exact += old == row["commit"]
            require((old == row["commit"]) == (not row["adjustments"]), "Missing mapping")
            for path, change in row["changes"].items():
                paths_at_commits += 1
                if change.get("offline"):
                    key = change["blob"]
                    require(role == "D" and offline[key]["path"] == path, "Unbound history entry")
                    observed.add(key)
    require(observed == set(offline), "Unreferenced text")
    return dict(commits=commits, unchanged_commit_ids=exact, path_revisions=paths_at_commits,
                source_paths=len(paths), offline_texts=len(observed), locator_edits=edited)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    sub = parser.add_subparsers(dest="action", required=True)
    sub.add_parser("verify")
    choices = sub.add_parser("list", help="List source files by path substring")
    choices.add_argument("query", nargs="?", default="")
    source = sub.add_parser("show", help="Write one distributed text to stdout")
    source.add_argument("blob")
    log = sub.add_parser("history", help="Find public commits by message or changed path")
    log.add_argument("query")
    args = parser.parse_args()
    data = load()
    with zipfile.ZipFile(ROOT / "drafts.zip") as z:
        if args.action == "verify":
            print(json.dumps(verify(data, z), sort_keys=True))
        elif args.action == "list":
            for key, item in sorted(data["offline"].items(), key=lambda pair: (pair[1]["path"], pair[0])):
                if args.query.lower() in item["path"].lower():
                    mode = "exact" if item["original"] == item["distributed"] else "locator-edited"
                    print(item["path"], key, mode, sep="\t")
        elif args.action == "show":
            entry = data["offline"].get(args.blob)
            if entry is None:
                parser.error("Select a full blob ID from list")
            sys.stdout.buffer.write(text(z, args.blob, entry))
        else:
            for role, records in data["commits"].items():
                base = data["repositories"][role]
                for old, rec in sorted(records.items(), key=lambda pair: (pair[1]["date"], pair[0])):
                    fields = [old, rec["commit"], rec["subject"], *rec["changes"]]
                    if any(args.query.lower() in value.lower() for value in fields):
                        url = base + "/commit/" + rec["commit"]
                        print(rec["date"], role, old, rec["subject"], url, sep="\t")


if __name__ == "__main__":
    main()
