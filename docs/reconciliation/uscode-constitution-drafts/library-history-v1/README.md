# Earlier U.S. Code and Constitution library drafts

This supplement preserves **35 distinct Lean source files** from [20 historical revisions](index.json) of the [IPFSLogic library](https://github.com/endomorphosis/ipfs_datasets_py/tree/07d68980cc5605efc21654a56b3e5095560dc36b/ipfs_datasets_py/logic/autoformal/lean). It includes early Constitution readers, powers and provision definitions, imports and axiom inventories. Open the [index](index.json) to find a specific source path and its original GitHub URL.

| Path under the Lean directory | Versions |
| --- | ---: |
| `IPFSLogic.lean` | 9 |
| `IPFSLogic/Constitution.lean` | 1 |
| `IPFSLogic/Constitution/Powers.lean` | 1 |
| `IPFSLogic/Constitution/Reading.lean` | 1 |
| `IPFSLogic/Provision.lean` | 1 |
| `Tests/Axioms.lean` | 20 |
| `Tools/ReadConstitution.lean` | 2 |

## Recover one version

Download the four files together. Run `sha256sum -c SHA256SUMS` in the download directory. List versions with `unzip -Z1 sources.zip`. Each member starts with the first 12 characters of a commit where the source occurs. This preserves the spelling, whitespace and line endings of the original bytes.

For example, to recover the earlier Constitution reader, write the output to a new file in an empty directory.

```sh
unzip -p sources.zip 2defcc730a6d/Tools/ReadConstitution.lean > ReadConstitution.lean
sha256sum ReadConstitution.lean
git hash-object --no-filters ReadConstitution.lean
```

The two identifiers for that file are `a65a0fa1c093cf8fae61b119c80162eec18be495170f0d9c2e516ba1c173107f` and `0bb4e96fa92a4f9548789027eb5b349ef38db3d5`. For any other file, compare the results with the `sha256` and `git_blob_sha1` fields in the index.

## Scope

A record points to one observed commit for the exact bytes. Earlier or later commits can contain the same file. The archive contains 2,536,636 uncompressed bytes across seven original paths. Use the full upstream commit for imports and build dependencies. The versions span different checkouts and can disagree. Preservation provides no new compilation result, legal review, proof approval or model evaluation.

See the [paired draft directory](https://github.com/endomorphosis/lift_coding/tree/3e56cff3bc8047f8444aa10c7abf566ea22b9f4e/docs/reconciliation/usc-structured-drafts) for related collections.
