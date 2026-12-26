# Definition scope source supplement

These files complete the source correspondence for the [IPFSLogic 0.28 library](https://github.com/endomorphosis/ipfs_datasets_py/tree/b33eb3b9e76916b38b4225889705820866925fd4/ipfs_datasets_py/logic/autoformal/lean), the [published proof cache](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/cf1749d55386f1d29a5064e50f9d5ba92d7b6f0d/experiments/20261226-ipfs-uscode-logic-library-v28), and the [earlier transcript study](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/fd46898df85dc2da57626c572e79f0b25dff2a8d/experiments/20261226-ipfs-uscode-definition-transcripts-v1).

## What was preserved

| Source | Original role |
| --- | --- |
| `readscopedev.lean.DATA` | The original decision client. Lean reported a compile error. Its complete outcome summary is in `refusal.json`. |
| `wideledgera.lean.DATA` | Earlier generated theorem audit for 118 modules. |
| `decodefields.lean.DATA` | Earlier generated queries for 106 definitions. |
| `ProofList.lean.DATA` | Generated audit of 3,641 named library theorems. |
| `RuleChecks.lean.DATA` | Combined 1,562 fixture checks. |

The suffix preserves the exact submitted bytes outside the library build. The current client in `Tools/InspectDefinitionScopeDecision.lean` adds the missing local binding. The check compares the corrected file with the failed one line by line through an exact byte edit. The [nine earlier decoder drafts](https://github.com/endomorphosis/lift_coding/tree/1cadda36fc0dd7711d1ec29732e47bda6de2400c/docs/reconciliation/definition-scope-drafts) remain separate.

## Check the correspondence offline

Use a checkout of the linked Datasets commit and both unpacked archive directories from the revisions recorded in `inventory.json`. Keep original relative paths. Use ordinary files, since the reader rejects symbolic links inside these trees. From this directory, run the following with Python 3.11 or newer, substituting the three local directories.

```sh
python3 -BIS verify_sources.py e5638a0e454e0b346f389805da5b8f7e8972a2f9a028bb12923c2887f59a8ae0 DATASETS_ROOT LIBRARY_ARCHIVE TRANSCRIPT_ARCHIVE
```

The check compares the 529 package Lean sources, two configuration files, one additional stopping fixture, the five saved Lean files and the failure record. It checks the bytes selected from both downloads. Each download also includes an independent full archive reader with usage instructions. No compilation, new proof, model result, statutory interpretation or legal authorization follows from the source comparison.
