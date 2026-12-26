"""Read the historical U.S. Code Title 10 draft collection without extracting archives."""

import argparse
import hashlib
import io
import json
from pathlib import Path
import re
import sys
import zipfile

HERE = Path(__file__).resolve().parent
INDEX_SHA256 = "b2e389b0bfc2b79740a864171bd3ff5ce032b5040225e244cef2c88858f3b0b4"


def require(ok, message):
    if not ok:
        raise ValueError(message)


def digest(data):
    return hashlib.sha256(data).hexdigest()


def matches(data, expected):
    require(expected == {"bytes": len(data), "sha256": digest(data)}, "Digest or size mismatch")


def entries(data):
    with zipfile.ZipFile(io.BytesIO(data)) as archive:
        names = archive.namelist()
        require(len(set(names)) == len(names) <= 100, "Unexpected archive members")
        require(sum(i.file_size for i in archive.infolist()) <= 16 * 1024 * 1024, "Oversize data")
        return {n: archive.read(n) for n in names}


def validate_template(name, raw, members):
    cohort, template = name.split("/")
    packet = members[cohort + "/packet.json"]
    row = json.loads(raw)
    require(row["schema"] == "legal-official-source-review-return/v1", "Unknown template")
    require(row["packet_sha256"] == digest(packet), "Template attached to a different packet")
    ordinal = row["queue_ordinal"]
    require(type(ordinal) is int and template == f"return-template-{ordinal}.json", "Wrong ordinal")
    require(0 <= ordinal < len(json.loads(packet)["response_guides"]), "Guide missing")
    reply = row["response"]
    require(all(reply[k] is None for k in ("review_id", "principal_id", "role", "issued_at_utc")),
            "Reviewer data present")
    require(all(v is None for v in reply["exposure_declaration"].values()), "Exposure response present")
    require(all(v == [] for v in reply["process_declaration"].values()), "Process response present")
    answers = reply["answers"]
    require(len(answers) == 9 and len({a["slot_id"] for a in answers}) == 9, "Wrong response slots")
    for answer in answers:
        require(all(answer[k] is None for k in ("disposition", "rationale", "finding"))
                and answer["evidence_refs"] == [], "Answered slot")


def read():
    raw = (HERE / "index.json").read_bytes()
    require(digest(raw) == INDEX_SHA256, "Unrecognized index")
    index = json.loads(raw)
    containers = {}
    for name in ("review-kits.zip", "context.zip"):
        data = (HERE / name).read_bytes()
        matches(data, index["containers"][name])
        containers[name] = entries(data)
    kits = containers["review-kits.zip"]
    context = containers["context.zip"]
    originals = set()
    found = {}
    templates = packets = changed = 0
    for group, definition in index["groups"].items():
        files = definition["members"]
        if definition["kind"] == "kit":
            original = kits.pop(definition["data"])
            matches(original, definition["source"])
            members = entries(original)
            require(set(files) == set(members), "Kit member list mismatch")
            found[group, "@zip"] = original
            for name, raw in members.items():
                matches(raw, files[name])
                originals.add(digest(raw))
                if "return-template-" in name:
                    validate_template(name, raw, members)
                    templates += 1
                if name.endswith(("packet.json", "-packets.json")):
                    obj = json.loads(raw)
                    require(len(obj["response_guides"]) == (4 if name.startswith("original-four") else 2),
                            "Wrong guide count")
                    for flag in ("admitted", "accepted_graph_view_enabled", "autoformalization_eligible",
                                 "backend_executed", "training_qualified", "typed_responses_authenticated"):
                        require(obj["manifest"][flag] is False, "Unexpected authority")
                    packets += 1
                found[group, name] = raw
        else:
            for name, item in files.items():
                raw = context[item["data"]]
                matches(raw, item["distributed"])
                originals.add(item["original"]["sha256"])
                if item["path_substitutions"]:
                    require(len(re.findall(rb"withheld-local-path-[a-f0-9]{24}", raw))
                            == item["path_substitutions"], "Incorrect locator count")
                    require(item["original"] != item["distributed"], "Replacement missing")
                    changed += 1
                else:
                    matches(raw, item["original"])
                found[group, name] = raw
    require(not kits and len(context) == 73, "Unexpected inventory")
    require((len(originals), packets, templates) == (164, 26, 66), "Wrong coverage")
    return found, {"original_member_paths": len(found) - 13, "distinct_originals": len(originals),
                   "packet_occurrences": packets, "blank_templates": templates,
                   "edited_context_occurrences": changed, "legal_approval": False}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("action", choices=["verify", "list", "show"])
    parser.add_argument("selector", nargs="*")
    args = parser.parse_args()
    files, report = read()
    if args.action == "show":
        if len(args.selector) != 2 or tuple(args.selector) not in files:
            parser.error("Provide an exact group and entry from list")
        sys.stdout.buffer.write(files[tuple(args.selector)])
    elif args.action == "list":
        if len(args.selector) > 1:
            parser.error("At most one filename filter is supported")
        for (group, member), data in sorted(files.items()):
            if not args.selector or args.selector[0] in member:
                print(group, member, len(data), digest(data), sep="\t")
    elif args.selector:
        parser.error("verify takes no selectors")
    else:
        print(json.dumps(report, sort_keys=True))


if __name__ == "__main__":
    main()
