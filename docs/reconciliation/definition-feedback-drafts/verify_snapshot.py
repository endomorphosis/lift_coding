"""Compare this local Git snapshot with the two local Publicus archives."""
import argparse
import gzip
import hashlib
import json
from pathlib import Path
import stat
import subprocess
import sys
import tempfile


INDEX = "7f076c108d30a8f3b93bbd45f36e423f5756635b2e86029012620c1d3c6d19da"
VERIFIER = "8e27c5ca4eed7c62ac193d06ad19f5802c8ccebb998a45a438586f401bde9d8d"
FEATURES = "1df31cbb8ecd735e48c8250ee6fb8ae3465cb32bd45da7506e8094dc0a1b7e6f"
COMPRESSED = "bdacf39ebcb55511f426ecb5da93b89faa56698223187e2a04b3485c12469d2e"
FILES = (
    "index.json", "inventory.json", "USAGE.md", "verify.py.txt",
    "prooftwina.lean.DATA", "prooftwinb.lean.DATA", "Axioms.lean.DATA",
    "Fields.lean.DATA", "ConstructiveChecks.lean.DATA", "fit-experiment.py.DATA",
    "eval-experiment.py.DATA", "numeric.py.DATA", "fit-features.py.DATA.gz",
)


def checked(blob, expected):
    if hashlib.sha256(blob).hexdigest() != expected:
        raise ValueError("Digest mismatch for " + expected)
    return blob


def verify(root, proof, model):
    # Work only in a fresh directory. The feature function ends in two newlines.
    with tempfile.TemporaryDirectory() as d:
        path = Path(d)
        for name in FILES:
            src = root / name
            meta = src.lstat()
            if not stat.S_ISREG(meta.st_mode) or not 0 < meta.st_size < 131072:
                raise ValueError(name)
            with src.open("rb") as stream:
                part = stream.read(131072)
            if len(part) != meta.st_size:
                raise ValueError(name)
            if name.endswith(".gz"):
                part = checked(gzip.decompress(checked(part, COMPRESSED)), FEATURES)
                name = name.removesuffix(".gz")
            elif name == "verify.py.txt":
                checked(part, VERIFIER)
            elif name == "index.json":
                checked(part, INDEX)
            (path / name).write_bytes(part)
        p = subprocess.run(
            [sys.executable, "-BIS", str(path / "verify.py.txt"), INDEX, "--proof",
             str(proof.resolve()), "--model", str(model.resolve()), "--sources"],
            cwd=path, capture_output=True, check=True, timeout=90,
        )
        result = json.loads(p.stdout)
        if p.stderr or result.get("checked_git_copies") != 7 or result.get("index") != INDEX:
            raise ValueError("Incomplete readback")
        return result


if __name__ == "__main__":
    args = argparse.ArgumentParser(description=__doc__)
    args.add_argument("proof_dir", type=Path)
    args.add_argument("model_dir", type=Path)
    inputs = args.parse_args()
    try:
        print(json.dumps(verify(Path(__file__).resolve().parent, inputs.proof_dir, inputs.model_dir),
                         sort_keys=True))
    except subprocess.CalledProcessError as e:
        raise SystemExit(e.stderr.decode(errors="replace")) from e
