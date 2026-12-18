# Legal autoformalization progress backup

This folder preserves three committed Datasets changes as inert patch data. The changes cover linked String source association, incremental Lean cache publication, and the recurring backup worker. The manifest records the original commit identities and exact patch digest.

To recover the original change sequence, use the base commit in the manifest and apply the patch series in an isolated Datasets worktree. The Datasets main branch requires a separate reconciliation against its current source and dependencies.

Checkpoint and proof-cache releases are maintained in the established Publicus Hugging Face repositories.
