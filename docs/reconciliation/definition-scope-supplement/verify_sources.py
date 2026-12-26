"""Check the draft files against two local Publicus downloads and a Datasets source tree."""
import argparse
import hashlib
import json
from pathlib import Path, PurePosixPath
import re
import stat


DATASETS = "b33eb3b9e76916b38b4225889705820866925fd4"
LIBRARY = "ipfs_datasets_py/logic/autoformal/lean"
FIXTURE = "tests/unit/logic/autoformal/fixtures/StoppingFeedback.lean"
TREE = "df9ed87dc2bc393648935f8439ed88b91863cee82144724c0edb63d0ec2d757c"
ORIGINAL = "221a6ac415713a82451957d34a8adea5c9ad043542956a6317517e3b2fe596cf"
SUCCESSOR = "2da8a05e632b1e70ac13d88bf48f06b5bd47feecb5e25d7c2efc562f3f0eb16a"
ROLES = {
    "readscopedev.lean.DATA": ("transcripts", "history/refused/InspectDefinitionScopeDecision.lean.DATA"),
    "refusal.json": ("transcripts", "history/refused/record.json"),
    "wideledgera.lean.DATA": ("transcripts", "evidence/wideledgera/Axioms.lean"),
    "decodefields.lean.DATA": ("transcripts", "evidence/decodefields/Fields.lean"),
    "ProofList.lean.DATA": ("library", "ProofList.lean"),
    "RuleChecks.lean.DATA": ("library", "RuleChecks.lean"),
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


def check(root, pin, folders, repository):
    """Return exact correspondence counts. Never execute a downloaded program."""
    data = fetch(root, "inventory.json", 65536)
    require(re.fullmatch("[0-9a-f]{64}", pin) and sha(data) == pin, "inventory digest")
    info = decode(data)
    require(info["schema"] == "definition-scope-supplement/v1" and info["datasets"] == DATASETS
            and info["legal_authority"] is info["training"] is info["new_proof_credit"] is False,
            "inventory scope")
    require(set(info["files"]) == set(ROLES), "role set")
    require(set(info["archives"]) == set(folders) == {"library", "transcripts"}, "archives")
    indices = {}
    for name, folder in folders.items():
        link = info["archives"][name]
        raw = fetch(folder, "index.json", 384 * 1024)
        require(sha(raw) == link["index_sha256"], "archive digest " + name)
        indices[name] = decode(raw)
        require(indices[name]["legal_authority"] is False, "archive scope")
    current = indices["library"]
    require(current["version"] == "0.28.0" and current["source_git"]["ipfs_datasets_py"] == DATASETS
            and current["source_root"].rstrip("/") == LIBRARY, "library identity")
    require(indices["transcripts"]["refused_client"] == ORIGINAL
            and indices["transcripts"]["judge"] == SUCCESSOR, "client identity")

    def paired(kind, name, local):
        blob = fetch(folders[kind], name, 2**20)
        descriptor = indices[kind]["files"][name]
        require(descriptor["path"] == name and blob == local, "byte comparison " + name)
        for prefix in ("", "stored_"):
            require(type(descriptor[prefix + "bytes"]) is int
                    and descriptor[prefix + "bytes"] == len(blob)
                    and descriptor[prefix + "sha256"] == sha(blob), "archive row " + name)
        return sha(blob)

    selected = {}
    for name, (role, path) in ROLES.items():
        blob = fetch(root, name, 2**20)
        expected = dict(archive=role, path=path, sha256=paired(role, path, blob), bytes=len(blob))
        require(canonical(info["files"][name]) == canonical(expected), "draft role " + name)
        selected[name] = blob
    refusal = decode(selected["refusal.json"])
    require(refusal["status"] == "compile_error" and refusal["credited"] is False
            and refusal["legal_authority"] is False and refusal["refused_source"] == ORIGINAL
            and refusal["successor_source"] == SUCCESSOR, "original failure")
    body = fetch(repository, LIBRARY + "/Tools/InspectDefinitionScopeDecision.lean", 2**20)
    line = b"  let x := DefinitionScopeReturn.fixed t y\n"
    require(sha(body) == SUCCESSOR and body.count(line) == 1
            and body.replace(line, b"") == selected["readscopedev.lean.DATA"]
            and sha(selected["readscopedev.lean.DATA"]) == ORIGINAL, "correction")
    names = {n for n in current["files"] if n.startswith(("IPFSLogic/", "Tests/", "Tools/"))}
    names.update(("IPFSLogic.lean", "lakefile.toml", "lean-toolchain"))
    require(len(names) == 531, "package files")
    digests = {}
    total = 0
    for n in sorted(names):
        text = fetch(repository, LIBRARY + "/" + n, 2**20)
        digests[n] = paired("library", n, text)
        if n.endswith(".lean"):
            total += len(text)
    require(sha(canonical(digests)) == TREE and total == 4117088, "published package map")
    paired("library", FIXTURE, fetch(repository, FIXTURE, 2**20))
    return dict(library_lean_files=529, library_lean_bytes=total, configuration_files=2,
                additional_fixtures=1, supplemental_lean_files=5, failure_records=1,
                datasets=DATASETS, legal_authority=False, new_proof_credit=False)


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("inventory_sha256")
    p.add_argument("datasets", type=Path)
    p.add_argument("library", type=Path)
    p.add_argument("transcripts", type=Path)
    args = p.parse_args()
    try:
        print(json.dumps(check(Path(__file__).resolve().parent, args.inventory_sha256,
                               {"library": args.library.resolve(), "transcripts": args.transcripts.resolve()},
                               args.datasets.resolve()), sort_keys=True))
    except (OSError, KeyError, ValueError, TypeError, AttributeError) as error:
        raise SystemExit("Verification failed. " + str(error)) from error
