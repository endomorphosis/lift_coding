# Restore the Constitution drafts accompanying IPFSLogic 0.32

This archive extends the [0.29 snapshot](https://github.com/endomorphosis/lift_coding/tree/5f708cb864e63ce30819f56d718bf5b86d4f5042/docs/reconciliation/constitution-drafts-v29) by 596 paths. The complete map covers 2,708 paths in this series, 679 distinct Lean texts and 39,032,128 bytes after restoration.

Of those new paths, 392 refer to earlier texts, 161 to 39 sources now in 0.32, three to two generated audit programs, and two to previously mirrored refusal fixtures. The remaining 38 paths share 19 earlier drafts preserved here as inert data. These comprise four intermediate modules, seven cases and eight combined diagnostics. A recovered draft may fail to compile or represent a discarded approach. Keep the restored directory separate from any library build.

## Verify this archive

Use a trusted external SHA-256 of `index.json` as `INDEX_DIGEST`. Obtain the archive at its pinned revision. Verify the checksum of the reader against the independently published value before executing it. The reader uses only the Python standard library and has no network operation. It never runs the restored sources.

| File | SHA-256 |
| --- | --- |
| verify.py.txt | `bd6be7825a91f05082f52ee1bb05aa003bbf3c24413be93a2136c640130427f3` |
| paths.json | `30d008a49ac2cd4a2ddd8f9d3c0f60e5900cbffbbfbe6c8a882953d8d35bb37d` |
| sources.json | `5d816293ec2c56bbeb12069b78272551cb7ff609548792a8b70961aa5cead09f` |
| bases.json | `78acb7789f86c034e0c889608b9c3e05188a354b13660f98bcc65d66e6d82120` |

```sh
python3 -BIS verify.py.txt INDEX_DIGEST
python3 -BIS verify.py.txt INDEX_DIGEST --restore NEW_DRAFT_DIRECTORY
```

These recover just the 19 bodies and 38 paths from this release. The first command verifies without writing. Each restoration needs a fresh destination outside all inputs with an existing private parent directory.

## Recover the complete 2,708 paths

`paths.json` associates each observed relative path with a content digest. `sources.json` locates each distinct body on both sites. `bases.json` records immutable releases and the measurements used to select them. `this` always refers to the current archive.

For the Hugging Face route, preserve the experiment prefixes in a local dataset tree. Fetch only the files referenced by the `hub` records at the specified revisions. No model or checkpoint is required.

```sh
python3 -BIS verify.py.txt INDEX_DIGEST --hub LOCAL_DATASET_ROOT --restore NEW_HUB_DIRECTORY
```

For GitHub, use the Lift tree containing this archive and these three Datasets trees. The `parent`, `previous` and `clients` paths are relative to the Lift root and must still have their historical contents. The `supplement` paths are relative to `docs/reconciliation/constitution-drafts-v32` within that tree. Their `derived` files mirror ProofList and RuleChecks from the 0.32 dataset. Run from the `release` directory. The Datasets trees, in argument order, use these exact revisions.

1. `03aff04703c29e3dd9a8696d4e5fbcd78f233651` for `current`
2. `1de60bd5f19047aaf5140545ffc2fa95bf71b83a` for `datasets`
3. `59b2915e353cd6036dce787101276181e4cbf9b2` for `older`

```sh
python3 -BIS verify.py.txt INDEX_DIGEST --git LIFT DATASETS_032 DATASETS_029 DATASETS_027 --restore NEW_GIT_DIRECTORY
```

Omit `--restore` to verify without creating output. Both complete routes must report 2,708 paths and 679 bodies. A successful result establishes byte identity across the observed scope. It grants no legal authority, semantic acceptance, corpus completeness or proof status to these drafts.
