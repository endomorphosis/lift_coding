# Recover source, checkpoints and proof caches

## Public artifacts verified on 18 December 2026

Use the revision links below to recover an exact file. The [public readback](huggingface-readback-20261218.json) records path, length, SHA-256 and Git blob identity for 677 files totaling 1,225,125,775 bytes. Anonymous downloads at the specified revisions matched the recorded bytes. In a large-file repository, the Git blob ID can identify a pointer. Verify the downloaded contents using SHA-256 and length.

| Archive | Files | Bytes |
| --- | ---: | ---: |
| [Dated response checkpoints](https://huggingface.co/Publicus/legal-ir-autoencoder/tree/a24311ef0e98b1a94a56e5c3a9e0a2c2cfd74a0a/experiments/20261218-ipfs-uscode-dated-v1) | 105 | 89,868,429 |
| [Earlier checkpoint families](https://huggingface.co/Publicus/legal-ir-autoencoder/tree/e592c53f68747492d97cb1821e1c4de691b801d6/experiments/20261218-ipfs-uscode-layouts-v1) | 415 | 426,232,768 |
| [Dated Lean comparisons](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/7c3132867b58f9fc6fe58676fa8a0debe60fb23a/experiments/20261218-ipfs-uscode-dated-v1) | 35 | 4,581,838 |
| [Layout proof cache](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/bd267aca0567739d1bd7d4a4647387391cd2386e/experiments/20261218-ipfs-uscode-layouts-v1) | 19 | 681,956,406 |
| [Earlier controls and failed attempts](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/013c5b4b9ccc34e286f752724c33da21f552886d/experiments/20261218-ipfs-uscode-controls-v1) | 5 | 16,805,707 |
| [V7 build fixture and incomplete viewer](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/a5cd0db7024347d3d44d8f3a5ed33a94a78dc78b/experiments/20261218-retained-v7-native-build-f3b52389-v1) | 98 | 5,680,627 |

The source index is the pinned [justicedao/ipfs_uscode release](https://huggingface.co/datasets/justicedao/ipfs_uscode/tree/91ca1838853ac82d7a12dd4ab47d9686f47667f9). The model packages cover 515 distinct saved states including the 102 states in the dated package. The sets overlap by reference. Keep optimizer and model identities together. Use reviewed loaders and verify the expected source and dependencies before resuming any experiment.

The Lean records cover selected conditional comparisons and engineering fixtures. The control archive retains failures and the V7 viewer reached its watchdog. An archive match only establishes recovery of the recorded bytes. Legal interpretation, whole-Code coverage, model convergence and deployment need separate evidence.

## Working alongside another agent

Use the [existing publication guide](../../../legalir_periodic_publication.md) for the shared queue. A local commit or dirty worktree alone does not enroll a change for publication. Preserve a source snapshot, qualify it locally, and stage the exact commit and evidence with the existing publisher. Check the child repository's published commit before updating its parent. Reconcile any changed base instead of forcing a push. Never stage generated key material, live stores or user configuration.

The [Accelerate archive](https://github.com/endomorphosis/ipfs_accelerate_py/tree/main/docs/agent_supervisor/evidence/source-preservation-20261216) and [Datasets archive](https://github.com/endomorphosis/ipfs_datasets_py/tree/main/ipfs_datasets_py/logic/autoformal/docs/history/worktree-reconciliation-20261216) hold source-specific inventories. The December 16 reports here retain their original scope. The following update accounts for the later workspace inventory.

## Source recovery on 18 December 2026

The inventory for the workspace compared 4 distinct tips outside the history of <code>8d55c4717e89</code>. The [source map](recovered-source-20261218.json.gz) records their 4 commits, tree relationships and available source changes relative to the first parent. The integration adds 1 original commits as ancestors. Other tips are recorded by identity and source disposition. Being indexed does not mean an entire branch was merged.

The [recovery ZIP](recovered-source-20261218.zip) contains 4 complete versions, 3 patches and 0 templates. All 7 selected versions were reconstructed and checked against their original Git blob IDs, SHA-256 digests and byte lengths. The [summary](recovered-source-20261218-summary.json) pins the archive and map. Treat recovered files as historical data. No recovered code was run during this check.

These earlier publication helper variants remain inert. The installed timer and active publishing code are unchanged.

### Recover a specific version

1. Verify the two downloads against the summary. Decompress the map with gzip. Look up a working or staged version in <code>working_and_staged</code>. For a commit, follow <code>records_per_first_parent_tree</code> into <code>source_references</code>. Its rows contain blob ID, mode and original path when available. The map only lists versions outside the anchor's existing history.
2. Use the blob ID in <code>source_bodies</code>. For a full copy, read the ZIP member named by <code>entry</code> as bytes. For a patch, use an empty scratch directory. Write <code>git cat-file blob BASELINE_BLOB</code> output to a file named <code>payload</code>, then run <code>git apply --no-index --unidiff-zero PATCH_FILE</code> there. Extract the patch outside any working repository. Read the resulting <code>payload</code>.
3. For templates, substitute the original local project root for the named marker in a scratch copy. Check the restored length, SHA-256 and <code>git hash-object --no-filters</code> result before using any version. An unknown original root leaves that version unresolved.
4. A retained public commit, an earlier source archive or a published artifact has its own locator. A local-only record provides a fingerprint. Its contents require the private recovery copy. This covers 0 distinct versions in this inventory. Missing paths in partial checkouts were never treated as deletion instructions.
