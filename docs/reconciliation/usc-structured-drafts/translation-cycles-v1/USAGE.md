# Recover the legal translation drafts

These are historical drafts of the U.S. Code and Constitution tooling. They include kernel verification, proof pricing, temporal training and provision reconstruction. None grants approval of a legal reading. Each variant records an independent point in development. Applying several in sequence can undo later changes.

The nine patches recover 42 working files from eight checkouts and one earlier guide. Some checkouts had identical changes, giving 36 unique pairs of path and SHA-256. The eight Lean files are also present verbatim under `lean/`. The `.DATA` suffix keeps recovery material outside active builds.

## Read a version

Open [drafts.json](drafts.json). Find the desired entry in `series`. Each one records an exact public base in [ipfs_datasets_py](https://github.com/endomorphosis/ipfs_datasets_py), the corresponding patch and the expected file identities before and after applying it. An intermediate local draft ID for the provision work is recorded for comparison. Restoration uses its public base and the patch.

Use an isolated checkout at that base. Verify the patch digest, then run `git apply --index --check` with the selected patch path and `git apply --index` with the same path. Compare every affected file against its recorded SHA-256, byte count and Git blob ID. The same patch with `git apply --index -R` restores its original files. To view a Lean file without applying a patch, match the SHA-256 under `after` with the filename in `lean/`.

All patches were applied to their exact input files and reversed in private indexes. The independent provision changes also matched all seven files restored from the original draft bundle. These checks establish recoverability. Refer to the current shared source and its own local checks for active implementation decisions.
