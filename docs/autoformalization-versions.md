# Share autoformalization results across agents

Use `scripts/autoformalization_versions.py` from the project root. Python 3.11 or later on Linux is sufficient. Every checkout using the same home directory sees the same registry. Run `list` from a clean shell to discover the current names.

```sh
python3 scripts/autoformalization_versions.py list uscode/
python3 scripts/autoformalization_versions.py get uscode/corpus/manifest
python3 scripts/autoformalization_versions.py trace uscode/classes/lean/rest --check
python3 scripts/autoformalization_versions.py history uscode/classes/lean/rest
```

Names are chosen by the producer. The examples above refer to an existing U.S. Code campaign. A new registry is empty. Use stable names for stages and a separate name per model family, split, seed or worker where outputs should coexist. Keep candidate, checked and published results separate. The current version of a name is its most recent successful local publication, regardless of file dates or directory order.

## Start a job

Create a fresh private directory for each attempt. The examples use `work/run-42`. Pin before reading any inputs or starting a long computation.

```sh
mkdir -p work/run-42
python3 scripts/autoformalization_versions.py pin work/run-42/inputs.json \
  --agent proof-worker --input uscode/corpus/manifest \
  --output uscode/proofs/shard-42 --output uscode/proofs/shard-42/report
python3 scripts/autoformalization_versions.py get uscode/corpus/manifest \
  --ticket work/run-42/inputs.json --field path
```

Each ticket includes its base snapshot, agent label, exact input versions, previous output versions and checksum. It can travel with the working files across process restarts. Use `get --ticket` for every input, including checkpoints. The input and output can have the same name when advancing a model. A read-only ticket needs only inputs. No lock is held between pinning and publication.

After the existing job has finished, record the new artifacts together.

```sh
python3 scripts/autoformalization_versions.py publish work/run-42/inputs.json \
  --file uscode/proofs/shard-42=work/run-42/proofs.zip \
  --file uscode/proofs/shard-42/report=work/run-42/summary.json
```

Here `publish` updates the local registry. Git and Hugging Face publication still go through their existing owners. Register the verified receipts separately. To bootstrap a name, use the same two commands with only `--output` on the ticket.

- A writer takes a short file lock, compares the declared versions with the latest snapshot and saves all outputs in a single atomic update. Disjoint writes can proceed from the same base.
- A conflict reports the changed names and leaves the head untouched. Keep the working files. Inspect `trace` and `history` and rerun or reconcile against a new ticket when necessary. Replacing an old ticket after a run can mislabel what it consumed.
- If interrupted after publication, retry **the same ticket and same artifacts**. Already installed versions are returned without advancing the head again.
- Keep files in immutable, attempt-specific paths. Only the registry is locked. Reusing a shared output filename can destroy a peer's bytes before the registry detects drift. A directory records its location and identity only.

## Use from Python

```python
from pathlib import Path
from scripts.autoformalization_versions import Versions, describe, encode, parse, write

registry = Versions()
ticket_file = Path("work/model-42/inputs.json")
ticket = registry.ticket(
    ["uscode/classes/lean/rest"],
    ["uscode/models/class-decoder/seed-42"],
    agent="decoder",
)
write(ticket_file, encode(ticket))
inputs = registry.pinned(ticket)
proof_run = Path(inputs["uscode/classes/lean/rest"]["artifact"]["path"])

# A later process can reopen the same ticket after the local trainer finishes.
ticket = parse(ticket_file.read_bytes())
registry.publish(ticket, {
    "uscode/models/class-decoder/seed-42": describe("file", "work/model-42/weights.json")
})
```

Use `snapshot = registry.snapshot()` and `resolve(name, snapshot=snapshot)` for a consistent multi-name view. CLI reads accept `--at SNAPSHOT_ID`. `trace` follows the recorded inputs, even when a newer version of an input exists. A node marked `current: false` was superseded. Pin the original dependencies explicitly when they also need to remain current throughout a run. The transaction compares the declared read and write sets.

## What is verified

| Input | Evidence |
| --- | --- |
| `--file` | Canonical local path, length and SHA-256 of the file |
| `--run` | Existing offline run directory with successful closeout, released resource lease and matching result hash. Pytest summaries also require a unique nonempty roster, no failures or skips and matching report hash |
| `--hub` | Local anonymous readback receipt, exact repository and revision, full set of verified file records and byte total |
| `--directory` | Canonical directory, device and inode. Use separate file records to bind contents |
| `--git` | A full 40-digit commit ID. Record the publication receipt separately for remote verification |

`get` and `verify` check the saved local identities. `trace --check` checks the recorded dependencies recursively. A run record verifies the closeout and result documents. Bind required downstream proof files and checkpoints separately. An agent label identifies the writer for coordination. Authority to run jobs, access files or assert legal meaning stays with the existing owners. A file hash alone cannot establish those facts.

## Recovery

The default directory is `~/.local/state/lift-coding/autoformalization-versions`. To choose another shared local filesystem, pass `--store DIRECTORY` before the command. Writers need reliable POSIX file locking, hard links, atomic rename and directory sync. All writers must share the same store. Independent hosts with separate filesystems do not automatically synchronize.

```sh
python3 scripts/autoformalization_versions.py backup work/versions.json
python3 scripts/autoformalization_versions.py --store work/restore restore work/versions.json --sha256 DIGEST
python3 scripts/autoformalization_versions.py --store work/restore verify
```

Use the digest printed by `backup` and keep it separately. Restore verifies the history and refuses to replace an active registry. Backups contain local paths and provenance. Keep them private, and retain actual artifacts through the existing checkpoint, proof and source publication process. A restored registry expects the original paths to be available.

Run the local controls with `python3 -BS -m unittest discover -s tests -p test_autoformalization_versions.py`.
