# Archived prediction witnesses

Three October 2026 decoder experiments left six Lean files on Hugging Face. The two span-head runs reused the same positive and negative files. This directory gives all four distinct files stable GitHub paths and records all six origins in [index.json](index.json).

Each pair compares two formulas in a two-world example. The negative variant appends a claim that contradicts an earlier example. Both versions are intentional. The labels follow the original experiment directories. These are historical model diagnostics. They carry no statutory interpretation or new compiler result.

| Experiment | Variant | Archive copy | Original |
| --- | --- | --- | --- |
| grouped-boundary-20261006 | negative | [boundary-negative.lean.DATA](boundary-negative.lean.DATA) | [PredictionWitness.lean](https://huggingface.co/Publicus/legal-ir-autoencoder/blob/6f7188ce1de846f7d1d1f6d5af01ccb2377022ee/experiments/grouped-boundary-20261006/run-01/native-negative/PredictionWitness.lean) |
| grouped-boundary-20261006 | positive | [boundary-positive.lean.DATA](boundary-positive.lean.DATA) | [PredictionWitness.lean](https://huggingface.co/Publicus/legal-ir-autoencoder/blob/6f7188ce1de846f7d1d1f6d5af01ccb2377022ee/experiments/grouped-boundary-20261006/run-01/native-positive/PredictionWitness.lean) |
| grouped-span-head-20261006 | negative | [span-head-negative.lean.DATA](span-head-negative.lean.DATA) | [PredictionWitness.lean](https://huggingface.co/Publicus/legal-ir-autoencoder/blob/6f7188ce1de846f7d1d1f6d5af01ccb2377022ee/experiments/grouped-span-head-20261006/run-03/evidence/native-audit-01/negative/PredictionWitness.lean) |
| grouped-span-head-20261006 | positive | [span-head-positive.lean.DATA](span-head-positive.lean.DATA) | [PredictionWitness.lean](https://huggingface.co/Publicus/legal-ir-autoencoder/blob/6f7188ce1de846f7d1d1f6d5af01ccb2377022ee/experiments/grouped-span-head-20261006/run-03/evidence/native-audit-01/positive/PredictionWitness.lean) |
| grouped-span-head-v2-20261006 | negative | [span-head-negative.lean.DATA](span-head-negative.lean.DATA) | [PredictionWitness.lean](https://huggingface.co/Publicus/legal-ir-autoencoder/blob/6f7188ce1de846f7d1d1f6d5af01ccb2377022ee/experiments/grouped-span-head-v2-20261006/run-02/evidence/native-audit-01/negative/PredictionWitness.lean) |
| grouped-span-head-v2-20261006 | positive | [span-head-positive.lean.DATA](span-head-positive.lean.DATA) | [PredictionWitness.lean](https://huggingface.co/Publicus/legal-ir-autoencoder/blob/6f7188ce1de846f7d1d1f6d5af01ccb2377022ee/experiments/grouped-span-head-v2-20261006/run-02/evidence/native-audit-01/positive/PredictionWitness.lean) |

The archive uses a `.DATA` suffix to keep controls out of Lean builds. Each copy is byte-identical to the linked source. For a local check, download this folder and run the following command from it. Python reads the files as bytes.

```sh
python3 -IB - <<'VERIFY'
from hashlib import sha256
import json
from pathlib import Path

index = json.loads(Path("index.json").read_bytes())
for row in index["paths"]:
    name = row["file"]
    if Path(name).name != name or not name.endswith(".lean.DATA"):
        raise SystemExit("Unexpected archive name")
    raw = Path(name).read_bytes()
    if len(raw) != row["bytes"] or sha256(raw).hexdigest() != row["sha256"]:
        raise SystemExit(f"Mismatch in {name}")
print("All six source references match the four archived files.")
VERIFY
```
