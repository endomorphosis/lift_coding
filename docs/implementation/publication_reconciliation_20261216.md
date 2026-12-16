# Repository and Publicus publication reconciliation — 2026-12-16

This publication preserves recovered work from the parent checkout, initialized
submodules, registered worktrees, independent recovery checkouts, local branches,
and surviving `/tmp` worktrees. It publishes retained checkpoint containers and
proof-cache evidence to their existing Publicus owners. It does not promote every
historical experiment into the current runtime.

The machine-readable [publication inventory](reports/evidence/publication-reconciliation-20261216/)
records exact revisions, artifact hashes, source dispositions, and limitations.
The original checkouts, branches, worktrees, labels, and active owners were
preserved. Publication used isolated integration checkouts and normal Git pushes.

## Source coverage

- All 102 original local parent branch heads were already ancestors of fetched
  `origin/main` at `fecc7089be2d2e8d918d5eedd3ea6366e9082652`.
- Of 86 reviewed parent source/documentation files, 83 matched the current main
  tree and three matched older blobs in its history. The newer main versions were
  retained. This is a scoped source audit, not a claim that every generated file
  in the workspace belongs in Git.
- Both surviving `/tmp/211-ai-implementation-worktrees` checkouts were clean,
  had no untracked files, and pointed to an ancestor of published main.
- Source variants with conflicting or incomplete qualification are retained as
  explicitly historical archives or patches. These records are not an assertion
  that every old branch head was merged as executable code. Sanitized historical
  commit mappings and exact published blob coverage are recorded separately from
  actual Git ancestry.
- Historical remote branches with distinct variants are indexed by immutable
  commit and blob identities. Failed, rejected, and diagnostic variants retain
  their original status.

The datasets archive is maintained under its existing
`ipfs_datasets_py/logic/autoformal/docs/history/` owner. The accelerator archive is
maintained under its existing `docs/agent_supervisor/evidence/` owner. The parent
repository contains the integration pins and publication index rather than a
second implementation copy.

| Repository | Published revision | Result |
| --- | --- | --- |
| [ipfs_datasets_py](https://github.com/endomorphosis/ipfs_datasets_py/commit/6863c282ec1de2f749c920512593b9619090d139) | `6863c282ec1de2f749c920512593b9619090d139` | Historical source archive, eight equivalent ancestry merges, four qualified scoring source/test postimages |
| [ipfs_accelerate_py](https://github.com/endomorphosis/ipfs_accelerate_py/commit/bc112d2cb254a16fe50b2ebf523233bc365e0d7b) | `bc112d2cb254a16fe50b2ebf523233bc365e0d7b` | Source preservation and recovered advisory-filter patch, preserving concurrent main |

The datasets source history package contains 164 hash-addressed historical
bodies across four archives. Its 265 original local heads are accounted for by
254 prior ancestors, eight unchanged-tree ancestry merges, and three raw
snapshots with exact content coverage. Six nested snapshots are also content
covered. The 117 remote-only historical alternatives remain immutable references,
not active implementations. Thirteen outside recovery worktrees were inspected;
missing files in sparse or damaged checkouts were not treated as deletions.

The only scoring behavior adopted by this reconciliation makes blank generated
text abstain in extended roundtrip evaluation and marks partial I/O measurement
coverage incomplete. Its four source/test postimages exactly match the recovered
qualification: 1,075 roundtrip cases with 26 separately reported subtests and 307
throughput cases passed on their original base. The four and two deliberate
baseline failures are retained. Those results were not rerun and do not qualify
the later combined concurrent tree as a new end-to-end experiment.

Another writer published the Grok/Terra route integration and reviewed nested
definition projections while this reconciliation was in progress. Those commits
were preserved by advancing the isolated integration checkout to the new main.
Statements that accelerator runtime/defaults were unchanged apply to the source
preservation commit `e60581b9ea25d8c5000519baa5ecf6c59e2dc091`, not to the other
writer's subsequent route integration. Its qualification remains with its own
receipts.

## Checkpoints and proof caches

The [Publicus publication receipt](reports/evidence/publication-reconciliation-20261216/huggingface-publication.json)
records **193 original checkpoint and lineage containers**, representing
278,376,114 original bytes. The release added **210 files**, including manifests
and one recovered native cache record with its original context, transferring
38,111,094 compressed bytes. Every new file was verified at its exact remote
revision. Existing repository visibility, previous releases, model defaults, and
root READMEs were preserved.

| Publicus repository | Newly preserved checkpoint containers | New files |
| --- | ---: | ---: |
| `autoencoder-decoder-checkpoints` | 9 | 10 |
| `intent-ir-autoencoder` | 62 | 64 |
| `legal-ir-autoencoder` | 51 | 54 |
| `security-ir-autoencoder` | 28 | 30 |
| `ui-ux-ir-autoencoder` | 43 | 45 |
| `autoformalization-artifacts` | 0 | 7 |

These counts do not mean 193 newly trained models. They include initialization
and parent-lineage anchors, historical diagnostics, and 125 full original
checkpoint containers that supplement earlier weights-only state capsules.
Original selection, admission, rejection, and failure flags remain attached.
The three additional diagnostic checkpoints preserve their recorded optimizer
steps; an untrained synthetic 4096-dimensional control and a mutated fixture are
excluded from training counts.

Deduplication verified 364 existing compressed checkpoint copies against the
original bytes. Four historical Git evidence archives, totaling 625,978,536
bytes, already matched immutable Publicus payloads and were not uploaded again.
Their [coverage receipt](reports/evidence/publication-reconciliation-20261216/huggingface-historical-archive-coverage.json)
includes original Git object IDs, SHA-256 hashes, sizes, and immutable download
URLs. Existing `codebase-ir-proof-index` content was preserved.

The [nested dependency archive check](reports/evidence/publication-reconciliation-20261216/thirdparty-existing-hf-public-summary.json)
also reconstructed all 709 selected third-party source blobs, totaling 8,326,583
bytes, from eight existing archive shards. Each shard's compressed hash matched
the immutable Publicus identity; every selected chunk and reconstructed source
hash matched. These third-party snapshots are preserved in existing archives,
not merged into their upstream projects.

The newly recovered native cache record is historical evidence from a fictional
source fixture, not a new native proof or a qualification of statutory semantics.
No new training, generation, or native proving was performed for publication.
The original source READ leases used by the typed publisher were released.

## Validation and limitations

Validation distinguishes source recovery, hash verification, existing qualified
results, newly executed metadata checks, and remote publication. Recovered test
receipts are not relabeled as tests executed by this publication task.

GitHub rejected an initial accelerator publication because an old log embedded
in a historical patch contained a credential pattern. The raw log content was
removed from the proposed publication, its exclusion was recorded, and the
unpublished commit was rebuilt. The subsequent normal push succeeded without
force or a requested secret-protection bypass.

The accelerator's remote Documentation Gates job did not start: GitHub reported
an account billing lock. Its three existing offline metadata gates passed
locally. The push response also reported that the credential bypassed an expected
status check; this is recorded as server behavior, not as a passing remote check.
No repository rule was changed.

Credential-bearing material, raw provider logs, active control databases,
downloaded third-party weights, mutation fixtures, and unrelated generated
outputs were excluded. Active control databases were not opened or exported.
An earlier reported missing Qwen TRAIN3 payload remains missing; no replacement
was generated. Unreadable or disappeared files are not claimed recovered.

For future work, start with the canonical module and these publication receipts.
Historical source archives are for provenance and selective integration after
review, not alternate production modules or additional training campaigns.
