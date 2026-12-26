"""Verify Lean working files and every member of the public common consequence release."""
import argparse
import hashlib
import json
from pathlib import Path, PurePosixPath
import re
import stat


INDEX = "0e566190490d1f90084823f25249ec7a3b9428aa9c753a7d854a4836e854631d"
REVISION = "8ffeeb6f917159c03607646ca85bf94c1c96f201"
VERIFIER = "9533347e2f8147afd0bff4c8f4e074c0372a917936814f034f6961ef0a4dbf27"
READBACK = "1afcec4254c8a54876ac6ce39126296d11cf1a0ff65e055274fca3ea641ac110"
PACKAGE = "experiments/20261226-ipfs-uscode-definition-common-v1"
DATASET = "Publicus/autoformalization-artifacts"

ROLES = {
    **{tag + ".lean.DATA": "history/common/" + tag + ".lean.DATA"
       for tag in ("commonusea", "commonuseb", "commonusec", "commonused", "commonusee")},
    "history.json": "history/common/inventory.json",
    "Axioms.lean.DATA": "evidence/widecommona/Axioms.lean",
    "Fields.lean.DATA": "evidence/publiccommon/Fields.lean",
    "CommonChecks.lean.DATA": "evidence/seecommon/CommonChecks.lean",
}


def require(ok, label):
    if not ok:
        raise ValueError(label)


def sha(blob):
    return hashlib.sha256(blob).hexdigest()


def fetch(root, name, limit):
    rel = PurePosixPath(name)
    require(not rel.is_absolute() and ".." not in rel.parts and name == rel.as_posix(), name)
    path = root / name
    info = path.lstat()
    require(path.resolve() == path and stat.S_ISREG(info.st_mode) and 0 < info.st_size <= limit, name)
    with path.open("rb") as f:
        blob = f.read(limit + 1)
    require(len(blob) == info.st_size, name)
    return blob


def unique(items):
    result = {}
    for k, v in items:
        require(k not in result, "duplicate field " + k)
        result[k] = v
    return result


def decode(body):
    return json.loads(body.decode("utf-8"), object_pairs_hook=unique)


def canonical(item):
    return (json.dumps(item, ensure_ascii=True, sort_keys=True, allow_nan=False, separators=(",", ":")) + "\n").encode()


def inventory(blobs):
    return dict(schema="definition-common-drafts/v1", dataset=DATASET,
                prefix=PACKAGE, revision=REVISION, index_sha256=INDEX,
                reader_sha256=VERIFIER, anonymous_receipt_sha256=READBACK,
                legal_authority=False, model_training=False, extra_proof_credit=False,
                files={n: dict(path=key, bytes=len(blobs[n]), sha256=sha(blobs[n]))
                       for n, key in ROLES.items()})


def check(root, pin, archive):
    """Compare the complete stored release with its independent index, including history."""
    meta = fetch(root, "inventory.json", 65536)
    require(re.fullmatch("[0-9a-f]{64}", pin) and sha(meta) == pin, "inventory pin")
    source = {n: fetch(root, n, 1048576) for n in ROLES}
    expected = inventory(source)
    require(canonical(expected) == meta, "inventory does not match working files")
    index_file = fetch(archive, "index.json", 1048576)
    require(sha(index_file) == INDEX, "archive index")
    index = decode(index_file)
    require(index["schema"] == "definition-common-consequence/v1" and
            index["training"] is index["legal_authority"] is index["formalized"] is False,
            "scope")
    require(index["files"]["verify.py.txt"]["stored_sha256"] == VERIFIER, "reader")
    table = dict(index["files"])
    require("USAGE.md" not in table and "index.json" not in table, "manifest overlap")
    table["USAGE.md"] = index["documentation"]
    names = {k: n for n, k in ROLES.items()}
    require(len(names) == len(ROLES) and names.keys() <= table.keys(), "working files absent")
    total, lean = len(index_file), 0
    for name, row in sorted(table.items()):
        require(name == row["path"], "path")
        body = fetch(archive, name, 4 * 1024 * 1024)
        require(row["stored_bytes"] == len(body) and sha(body) == row["stored_sha256"], name)
        total += len(body)
        if name in names:
            require(source[names[name]] == body, "different copy " + name)
        if name.endswith(".lean"):
            lean += 1
    require((len(table) + 1, total, lean) == (703, 51378528, 141), "total")
    return dict(files=len(table) + 1, stored_bytes=total, lean_sources=lean,
                historical_lean=5, checked_audit_programs=3, history_inventories=1,
                native_rerun=False, legal_authority=False, extra_proof_credit=False)


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("inventory_sha256")
    p.add_argument("archive", type=Path)
    args = p.parse_args()
    try:
        print(json.dumps(check(Path(__file__).resolve().parent, args.inventory_sha256,
                               args.archive.resolve()), sort_keys=True))
    except (OSError, KeyError, ValueError, TypeError, AttributeError) as error:
        raise SystemExit("Verification failed. " + str(error)) from error
