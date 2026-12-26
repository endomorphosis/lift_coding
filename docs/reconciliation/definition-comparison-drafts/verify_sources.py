"""Verify Lean working files and every member of the public comparison release."""
import argparse
import hashlib
import json
from pathlib import Path, PurePosixPath
import re
import stat


INDEX = "bcf9cc5368c4951d4a0842dfc2172e82102f3a6330a36809103758cd73bd10b8"
REVISION = "2ad00e7595959285ed2b1f38c651ddaecb4be221"
VERIFIER = "30e1a06e05b1b9fec9ab29b7b6ef3e565c96eb73cdbae65bb2ddb70073b265f5"
READBACK = "fabdcad6edaf5d1e4f29c83d0415d99f57d9c0d9f59c802b7709443d5cf5fd41"
PACKAGE = "experiments/20261226-ipfs-uscode-definition-alternatives-v1"
DATASET = "Publicus/autoformalization-artifacts"

ROLES = {
    **{tag + ".lean.DATA": "history/comparison/" + tag + ".lean.DATA"
       for tag in ("truthcasea", "truthcaseb", "truthcasec", "seecontrast")},
    "history.json": "history/comparison/inventory.json",
    "Axioms.lean.DATA": "evidence/widecontrasta/Axioms.lean",
    "Fields.lean.DATA": "evidence/publiccontrast/Fields.lean",
    "ComparisonChecks.lean.DATA": "evidence/seecontrastb/ComparisonChecks.lean",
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
    return dict(schema="definition-comparison-drafts/v1", dataset=DATASET,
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
    require(index["schema"] == "definition-typed-alternatives/v1" and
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
    require((len(table) + 1, total, lean) == (533, 39021291, 97), "total")
    return dict(files=len(table) + 1, stored_bytes=total, lean_sources=lean,
                historical_lean=4, checked_audit_programs=3, history_inventories=1,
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
