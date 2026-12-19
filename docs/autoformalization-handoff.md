# Reuse a job recipe across agents

Give each worker one JSON file. The [shared registry](autoformalization-versions.md) keeps the history and resolves all names from the same snapshot. A worker reads concrete input paths, commit IDs, checksums and output destinations from its file. It needs no shell exports and no access to the conversation that started the job.

## Define roles once

For example, save the following as `review.json`. These input names exist in the U.S. Code research registry. Replace them with your own published names for a different project.

```json
{
  "inputs": {
    "plan": {"kind": "file", "name": "uscode/classes/first/plan"},
    "training": {"kind": "run", "name": "uscode/classes/first/{shard}/run"},
    "weights": {"kind": "file", "name": "uscode/classes/first/{shard}/control/weights"},
    "proofs": {"kind": "hub", "name": "hub/dataset/ipfs-uscode-conditional-class-proofs-v1"}
  },
  "outputs": {
    "review": {"kind": "file", "name": "reviews/{shard}/inputs", "path": "review.json"}
  }
}
```

Each name identifies a shared version. The local role keys such as `weights` stay the same when the upstream experiment changes. Use `{shard}` as a complete name segment. It can refer to a seed, data partition or other independent unit. Omit `--shard` for recipes without that placeholder. No shell expansion or template language is involved.

## Prepare a worker directory

```sh
mkdir -p work
python3 -BIS scripts/autoformalization_handoff.py prepare review.json work/review-3141 \
  --agent proof-review --shard 3141
```

The new directory receives `handoff.json`. Every attempt must have its own directory. Keep the directory private since the file contains local paths.

The worker reads the keys it knows. Here is a complete small consumer that confirms the weight digest and reports which published proof revision the task pinned.

```python
import hashlib
import json
import sys
from pathlib import Path

job = json.loads(Path(sys.argv[1]).read_bytes())
inputs = job["inputs"]
weights = inputs["weights"]
with Path(weights["path"]).open("rb") as stream:
    digest = hashlib.file_digest(stream, "sha256").hexdigest()
if digest != weights["sha256"]:
    raise ValueError("checkpoint changed")

report = {
    "checkpoint_sha256": digest,
    "proof_revision": inputs["proofs"]["revision"],
    "training_result_sha256": inputs["training"]["result_sha256"],
    "plan_sha256": inputs["plan"]["sha256"],
}
with Path(job["outputs"]["review"]["path"]).open("x") as stream:
    json.dump(report, stream, sort_keys=True)
```

Save this as `review.py`. Use your existing execution and verification paths for real model or proof work. The example only checks file identity.

```sh
python3 -BIS review.py work/review-3141/handoff.json
python3 -BIS scripts/autoformalization_handoff.py status work/review-3141/handoff.json
python3 -BIS scripts/autoformalization_handoff.py publish work/review-3141/handoff.json
python3 -BIS scripts/autoformalization_versions.py trace reviews/3141/inputs --check
```

## Coordinate parallel work

- A different worker can prepare this recipe for seed 1729 in its own directory. Both may publish from the same starting snapshot.
- `status` compares the input and output names directly declared by the recipe against the registry. It reports changes since preparation, including a worker's own completed publication. It does not inspect unfinished outputs.
- `publish` verifies the original bindings and writes the entire output set to the **local registry** in one transaction. It refuses changed inputs, redirected output paths and conflicting writes. Rerun the same command after a lost response. Use a new directory for a recomputation.
- To resume a model, the recipe can name the same version as an input and output with different files. Keep the original checkpoint immutable.
- File outputs hold arbitrary bytes. A `git` output is a text file with one full commit ID. A `run` is a directory with the existing successful local closeout and result. A `hub` is a verified anonymous readback receipt. A `directory` binds the path and filesystem identity only. Create nested output directories inside the worker as needed.
- Use the [registry backup and restore procedure](autoformalization-versions.md#recovery) to preserve history. Store payloads through the existing Git and Hugging Face publishers. Agent labels and checksums do not authorize work, sign a legal determination or provide a job scheduler.

For Python callers, use `prepare`, `open_handoff`, `status` and `publish` from `scripts.autoformalization_handoff` with the same `Versions` instance. Run local tests with `python3 -BS -m unittest discover -s tests -p 'test_autoformalization_*.py'` or select the two registry and handoff test files individually.
