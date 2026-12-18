# Durable autoformalization artifact publication

A job can finish in a temporary checkout before its checkpoint or proof cache
reaches the Hub. The agent that owns publication can reconcile a pinned
artifact manifest independently of the training or proof worker. Store the
manifest and reconciler state on durable storage during the handoff.

Each manifest selects one existing Publicus model or dataset repository. Its
`files` list contains an absolute local `source`, a repository-relative `path`,
`bytes`, `sha256`, and `git_blob_sha1` for each original container and each
supporting provenance file selected for that release. Compute the Git blob
identity over `blob <bytes>\0` followed by the file bytes. Use the owning
repository and release path recorded by the run. Keep qualifications, source
identities, and proof-cache dependencies in the release provenance files.

```sh
python scripts/publish_publicus_artifacts.py manifest.json --state "$HOME/autoformalization-publication" --stage
```

`--stage` preserves the handoff without network access. Running without a
mode reports which destination objects are missing at a pinned revision. Use
`--apply` to retain the exact manifest and the missing payloads under `--state`,
commit the missing objects against the observed parent, and verify every
selected path at the resulting revision. The receipt records that revision and
every selected digest. Public repositories are verified anonymously. Existing
repository visibility is preserved.

If the worker checkout disappears after staging, pass the saved manifest from
`manifests/` to the same command. A staged payload is addressed by its SHA-256,
and a verified remote payload can be reused even if its original source path
has disappeared. After a concurrent change or interrupted request, the next
invocation checks the current revision and reconciles missing objects. A
conflicting destination is reported instead of replacing its contents.

## Verified release evidence

The [December followthrough receipts](reports/evidence/autoformalization-publication-followthrough-20261216/)
record anonymous full-body readback of the pinned Publicus paths for the four
checkpoint experiments and four native proof-cache variants. The receipts
retain the failed overall `ci-native6` outcome with its passing cache case.
These experiments used authored inputs, and the native case attestations apply
to fictional fixtures. The recovered decoder cache report already matched a
published Publicus path and was reused.

The earlier [reconciliation index](publication_reconciliation_20261216.md)
records historical repository and Publicus coverage. The new publisher can
resume one selected manifest at a time without reuploading that history.

The parent and direct submodules were compared with live GitHub main tips.
Both surviving `/tmp` worktrees have published base commits. All 17 patches
whose durable checkout paths were missing matched exact Git blobs in the
published parent tree. The local source snapshot and artifact scans did not
recover loose checkpoints or proof caches from `/tmp`.

The Accelerator source pin advances to the independently published CLI help
and owner-input recovery documentation. Eleven affected local tests and all
four Documentation Gates passed locally. GitHub accepted the normal push and
reported that its expected `documentation-gates` check had been bypassed by
the account. Qualification for this pin comes from the local runs.

The Datasets parent pin advances to the independently restored 18-commit
reviewed retrieval bundle. Its 109 changed paths match the bundle tree, and
460 selected tests passed locally. Another 101 structured tests sat outside
that selection. The [source publication receipt](reports/evidence/autoformalization-publication-followthrough-20261216/source-publication.json)
records the two repository tips and the scope of the local results.

Eight trained fixture checkpoints, two initialization checkpoints, and the
original provenance descriptor have exact authenticated readback in the
existing private Publicus checkpoint repository. The current archive excludes
two failed-run records that were initially staged in an earlier private
revision. The records remain recoverable in that revision. Fixture outputs
carry no production training or statutory qualification.

### LegalIR source coordinates and compiler checks

The [Datasets update](https://github.com/endomorphosis/ipfs_datasets_py/commit/5bf708e12e56618079654ae629493130429c3c65)
adds checks for source coordinates, comparative deadline wording, the Lean
and Lake executables, and the amount of proof text generated for a whole
norm. A fresh Git download matched all 86 changed files across 68 commits.

The [source receipt](reports/evidence/autoformalization-publication-followthrough-20261216/coordinate-language-native-source.json)
records 755 distinct passing local software cases. A separate shared Lake
run stopped after 41 of 325 cases and contributes no passes to that count.
These results cover software fixtures. They leave installed Lean execution,
hosted CI and substantive statutory review unverified for this selection.
The Accelerate pin and Hub assets are unchanged.

### LegalIR source trust and replay

The [four-commit update](https://github.com/endomorphosis/ipfs_datasets_py/compare/5bf708e12e56618079654ae629493130429c3c65...71958d1ebfe94173e84092e03da17c8dc1a38bfb)
carries caller-selected review trust through source replay and V5 training
lineage. It also rejects error diagnostics in reviewed Lean captures,
conflicting labels for the same relation, and saved V12 generations whose
token boundaries disagree with the pinned tokenizer.

A fresh Git download matched the commit, tree and all 13 changed files.
The [verification record](reports/evidence/autoformalization-publication-followthrough-20261216/source-trust-and-replay.json)
covers 354 distinct passing local software cases. These used fictional
signed inputs, authored diagnostics and tokenizer fixtures. The installed
Lean selection stopped before execution because its validation configuration
was missing. Hosted CI, statutory review and new model training remain
unverified for this update. The Accelerate pin and Hub assets are unchanged.

### LegalIR physical source review and fidelity

The [four-commit update](https://github.com/endomorphosis/ipfs_datasets_py/compare/71958d1ebfe94173e84092e03da17c8dc1a38bfb...b244486450642ec854776724dd6a076fca4366ff)
checks signed source review through V4 release cleanup and verifies the
complete retrieval context before scoring. It also requires a clean Lean
version probe and preserves actor identifiers when capitalization would
change their meaning.

A fresh Git download matched the published commit, tree and all ten changed
files. The [verification record](reports/evidence/autoformalization-publication-followthrough-20261216/physical-source-review-and-fidelity.json)
covers 1,595 distinct local passes and nine skipped native tests. The
fixtures used fictional signed inputs, a simulated viewer and authored Lean
results. Independent Title 10 reviews remain pending. This update leaves
the Accelerate pin and Hub assets unchanged.

### LegalIR official source history and evidence fidelity

The [four-commit update](https://github.com/endomorphosis/ipfs_datasets_py/compare/b244486450642ec854776724dd6a076fca4366ff...dd4359ad87ca7cce7112d1481b90fe7a19189411)
replays direct official-source applications through signed history.
Lean proof receipts require confirmation that the recorded compiler process
finished cleanup. Reconstruction preserves typed exceptions and evaluation
rejects conflicting decompiler evidence.

A fresh Git download matched the published commit, tree and all ten
changed files. The [verification record](reports/evidence/autoformalization-publication-followthrough-20261216/official-history-and-evidence-fidelity.json)
covers 2,577 ordinary passes. All nine tests skipped in that run passed
in the separate installed Lean 4.34.1 report. The [existing Publicus fixtures](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/dec410a1a6936fb532aae7200c8730481ee6d2f6/releases/20261217-installed-lean-custody-dd4359ad)
contain fictional cache and policy evidence. Direct official-source binding
and independent Title 10 review remain open. The Accelerate pin is unchanged.

### Direct official source binding

[Datasets 2bf4e008](https://github.com/endomorphosis/ipfs_datasets_py/commit/2bf4e008d8e8c758daeb8a1be2b5b37cac51e036)
now carries direct official occurrences through signed source binding.
A replacement context must match the signed declaration and retain the
original references. Applicability evidence can cite a different document
in the verified population. Separate meaning review and permission checks
still govern downstream use.

An independent download matched the commit, tree and all six changed
files. The [verification record](reports/evidence/autoformalization-publication-followthrough-20261216/direct-official-source-binding.json)
covers 22 local tests on this revision. The 541 checks on an earlier
draft are recorded separately. The fictional examples reached graph and
preservation preparation without running Lean. The Title 10 review
remains open. This update leaves Accelerate and Publicus unchanged.

### Recover one archived U.S. Code training example

The [recovery record](reports/evidence/autoformalization-publication-followthrough-20261216/uslm-feedback-recovery.json)
pairs the [decoder checkpoint and saved forecasts](https://huggingface.co/Publicus/legal-ir-autoencoder/tree/2fd56b0569bfed6f72875111e99ff362370e7314/releases/20261218-uslm-proof-policy-replay-parent-v1)
with the [proof cache and two rejected variants](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/7aaa6e8c064b7efff581687838dcfda3fd802b33/releases/20261218-uslm-proof-feedback-one-train-v1).
Both proof recipes apply to **one machine-extracted reading**. The shorter
body received the higher recorded score. Neither proof establishes legal
meaning or permits statutory training.

The check recovered 76 ordered training rows, 209 paired examples and
all 76 saved predictions. For `usc05.xml:906:0`, the existing reader
reconstructed both proof requests and their scores. Changing the modality
or duplicating a word was rejected. Twelve changes to the selected
context or obligation also failed for each proof. No model or Lean
process was needed.

**Keep the original compiler hashes.** Running the archived training
rows through [Datasets 441b4191](https://github.com/endomorphosis/ipfs_datasets_py/commit/441b4191def3fc83aabeeaa1eddc8bb9f5e3ad76)
changed both syntax evidence hashes on every row even though the other
regenerated proposal fields matched. The reader reported
`weak source evidence changed`. All required historical source bytes
were recovered from GitHub. The cohort producer is the first 17,030 bytes
of the 35,255-byte training producer.

<details>
<summary>Repeat the saved proof and policy check offline</summary>

1. Use a disposable copy of the Datasets revision in `software.base`.
   In that copy only, take the eight files in `software.sources` from the
   listed commits. Use the complete training producer. The prefix is
   checked separately.
2. Fetch the 17 public files in `files` from their pinned revisions.
   Keep each under its `local` path in a new directory. This preserves both
   manifests and the relative cache paths. No validation or holdout files
   are needed.
3. Run the following Python 3.12 snippet in a fresh process with the
   Datasets dependencies. Pass the recovery JSON, the downloaded files
   directory and the disposable Datasets root as the three arguments.
   It uses the saved forecasts and checks only the selected proof slot.
   This is an archival comparison. A new run needs its own current
   source, split and review checks.

```python
import hashlib
import json
import sys
from pathlib import Path

if not __debug__:
    raise RuntimeError("Run with Python assertions enabled")
record = json.loads(Path(sys.argv[1]).read_bytes())
root = Path(sys.argv[2]).resolve()
code = Path(sys.argv[3]).resolve()

def digest(raw):
    return hashlib.sha256(raw).hexdigest()

for item in record["software"]["sources"]:
    assert digest((code / item["path"]).read_bytes()) == item["sha256"]
prefix = record["software"]["cohort_producer"]
body = (code / prefix["path"]).read_bytes()
assert digest(body[:prefix["prefix_bytes"]]) == prefix["sha256"]
for item in record["files"]:
    raw = (root / item["local"]).read_bytes()
    assert len(raw) == item["size"] and digest(raw) == item["sha256"]

sys.path.insert(0, str(code))
from ipfs_datasets_py.logic.autoformal import uscode_proof_feedback as feedback

def read(name):
    return json.loads((root / name).read_bytes())

rows = [json.loads(line) for line in (root / "pairs-02/train.jsonl").read_bytes().splitlines()]
cohort = digest((root / "pairs-02/manifest.json").read_bytes())
summary = read("feedback/evidence.json")
assert summary["cohort_sha256"] == cohort and summary["limit"] == 1
assert summary["split"] == "train" and summary["holdout_read"] is False
saved = read("normalized-h64-1/train.json")
observations, tool = feedback._replay_slots(root / "feedback", summary, rows, saved, cohort)
(row, scores, rejected), = observations
policy = read("policy/policy.json")
assert row["id"] == policy["events"][0]["id"] == record["observed"]["source_id"]
assert tool == policy["policy"]["toolchain_hash"]
assert scores == policy["events"][0]["reward"] and len(rejected) == 2
print(row["id"], scores)
```

</details>
