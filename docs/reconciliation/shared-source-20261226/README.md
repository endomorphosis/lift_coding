# Shared source after recovery

Use a fresh working branch from the current `origin/main` in your repository.
For a coordinated checkout, use the submodule versions recorded in Lift.
Keep independent edits on separate working branches. The December recovery
directories are retired. The archived snapshots preserve earlier drafts.

## Published revisions

| Repository | Revision at integration | Retired project checkouts | Distinct checkout commits |
| --- | --- | ---: | ---: |
| Datasets | [bae08c1122fdf48a3b81d553dd2a7e0f05b3509f](https://github.com/endomorphosis/ipfs_datasets_py/commit/bae08c1122fdf48a3b81d553dd2a7e0f05b3509f) | 829 | 599 |
| Lift | [d771f00cefed327abe13326493d1f433e167ef70](https://github.com/endomorphosis/lift_coding/commit/d771f00cefed327abe13326493d1f433e167ef70) | 36 | 36 |
| Accelerate | [09ed5485a1224eb70d948d8b475e44c34fa0303c](https://github.com/endomorphosis/ipfs_accelerate_py/commit/09ed5485a1224eb70d948d8b475e44c34fa0303c) | 6 | 5 |
| Hallucinate | [575e845d22d380af6eef8c2c2d814fe8df310e81](https://github.com/endomorphosis/hallucinate_app/commit/575e845d22d380af6eef8c2c2d814fe8df310e81) | 0 | 0 |

All 871 project checkout heads are in the corresponding main histories.
Of the other 45 directories, 30 had no initial commit, six were test
repositories, and nine held locally generated evidence. No project upstream
was available for those directories. Their recoverable contents remain in
the local archives. The inventory also distinguishes two annotated tag
objects and five generated test bundle tips. No tags were moved.

The [integration record](integration.json) lists the 640 distinct checkout
commits, their trees and multiplicities, and the 658 distinct main-history
targets from the additional reference inventory. The 360 project bundle tips
can overlap both inventories. Counts across inventories are not additive.

## How the recovered changes were resolved

Earlier integrations brought the event deadlines, checked trace, corpus,
proof, scheduling and training changes onto main. The
[original branch bundle](../retained-counted-trace-history-20261226/README.md)
preserves its original history. The [path decisions](path-decisions.json)
list 441 file changes in 108 commits after the shared base. Of the 115
paths, 87 were integrated through seven earlier ports, 17 kept the newer
implementation, four matched exactly, two moved, and five use the
[physical XML implementation](https://github.com/endomorphosis/ipfs_datasets_py/commit/464e3f89e80bcf4f9d62481959659f3a2ad4387d).
The separate [paired length experiment](https://github.com/endomorphosis/ipfs_datasets_py/commit/1a5008b275bc8a028d1878f2d58c1d51e6b0c688)
is reachable through the second merge. Its optional policy remains outside
the default trainer.

The two merges retained the integrated Datasets tree
`8bc967e12d881ea29e465e98ea52092bd68d316c`. Review the path decisions for the rationale.
Git ancestry establishes recoverability. It does not establish behavioral
equivalence between editions, legal approval or permission to train.

## Verify locally

Use full Git clones with the recorded history on `main` or `origin/main`.
Run the command in this directory with paths to those clones. For the
Datasets checks alone, provide only the first path.

    python3 -BIS verify_history.py.txt DATASETS --parent LIFT --accelerate ACCELERATE --hallucinate HALLUCINATE

The checker uses read-only Git operations without fetching. It checks the
checkout, reference and bundle targets, historical changes, two merge
parents, recorded path decisions, submodule pointers and the final tree.
The [checker](verify_history.py.txt) has SHA-256
`a136bfcc06c512f07b643a3cd312d4acce5880ad9e8a0aa61f1c5e2c1b96179a`. The first merge message binds the comparison
to SHA-256 `20593162961d7be41f31917e9385cca64fa3a3429fb4b836a8e25a0e813de941`.

## Drafts and experimental artifacts

The linked releases preserve source variants, test outputs and learned
states separately. Each GitHub entry gives the scope and recovery procedure.
The integration record also lists the index and payload digests for the
corresponding Hugging Face releases. A preserved trial can include failed or
incomplete results.

| GitHub guide | Hugging Face archive |
| --- | --- |
| [Independent translator drafts](https://github.com/endomorphosis/lift_coding/tree/96d42d8144f22753bd442726fae331640d1525e4/docs/reconciliation/usc-structured-drafts/translation-cycles-v1) | [Publicus](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/b21f4310ccb67b08b7c3c14345ef622a2957288c/releases/20261226-uscode-constitution-translation-drafts-v1) |
| [Recovered source variants](https://github.com/endomorphosis/lift_coding/tree/4490286f9a617f5a4cbe6e834f2b108110797361/docs/reconciliation/usc-structured-drafts/recovered-worktrees-v1) | [Publicus](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/e75fcaa78e044da7cc6a2880e599dfb25782bf1e/releases/20261226-uscode-constitution-recovered-files-v1) |
| [Lean checks and experimental proof records](https://github.com/endomorphosis/lift_coding/tree/f923e64571339fb33cfc0e422fab3351013dccde/docs/reconciliation/usc-structured-drafts/checked-recovery-v1) | [Publicus](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/bab16afaf3f39b8bca1c96c324454ed98e7131d6/releases/20261226-legalir-checked-recovery-v1) |
| [Calendar translations, proof caches and studies](https://github.com/endomorphosis/lift_coding/tree/121591b90ad24ac1043b3b61476d046ea1d958ad/docs/reconciliation/usc-structured-drafts/calendar-training-recovery-v1) | [Publicus](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/1c09e8c9e4fde636fdff3dc933813e08ae20f9c7/releases/20261226-recovered-legalir-calendars-and-studies-v1) |
| [Historical checkpoints and optimizer states](https://github.com/endomorphosis/lift_coding/tree/53e8886f036f995c0a53631cc4998af673aa35a3/docs/reconciliation/usc-structured-drafts/calendar-training-states-v1) | [Publicus](https://huggingface.co/Publicus/legal-ir-autoencoder/tree/a73811b9eb87f6e885f5cfc9118be63b1d7c6fd1/releases/20261226-recovered-legalir-training-states-v1) |
| [Two-row Adam continuation and replay](https://github.com/endomorphosis/lift_coding/tree/9475758ec169cc7008e05848270aaa5f21548e1f/docs/reconciliation/usc-structured-drafts/compact-legalir-replay-v2) | [Publicus](https://huggingface.co/Publicus/legal-ir-autoencoder/tree/c50aa3957d5b6b6b9c7fdde1b500ae1eb2c5821c/releases/20261226-compact-legalir-replay-v2) |
