# LegalIR checkout drafts

This collection preserves unfinished work on U.S. law from 122 recovery checkouts. It includes alternate translations, test cases, source adapters, definition and scope handling, operational controls, and research notes. A file can represent a failed trial, a test that was never run, or an older approach superseded by later work. These snapshots carry no legal approval, training permission, proof status or deployment decision.

## Inspect a version offline

Keep all five files in one directory. The reader uses Python 3.10 or later with its standard library. It reads the archive without extracting, importing or executing the saved drafts.

```sh
sha256sum -c SHA256SUMS
python3 -IB read_checkouts.py verify
python3 -IB read_checkouts.py find scoped_definition_resolution
python3 -IB read_checkouts.py group checkout-5b3f6a6b20f7fda1
python3 -IB read_checkouts.py show 0355455dc7c61bef35e9877b5e0ac12c7f8abf9b
```

The search prints a group ID, the original Git blob ID and the historical path. The last command writes the corresponding public bytes to standard output. Use the full ID from a search result. For an untrusted draft, redirect output to a file for inspection. Use the distributed digest to check that copy.

## Interpret the history

The inventory contains 181 preserved file versions at 89 different paths. It covers 150 Python versions, 30 Markdown versions and one workflow. One Python file is an empty placeholder recovered without a Git base. The 1,737 file occurrences include repeated copies of the same drafts. They supply no count of independent legal decisions or proofs.

Each of the 84 groups preserves a combination of variants with the same recorded base. The index records the number of observed copies. Its 81 based groups refer to 59 original Git revisions. Three groups from four unfinished checkouts had no recorded commit. They retain their fragments as inert data under a publication anchor. A publication anchor says where we stored the files. It does not identify the revision from which they came.

The archive records the additional versions discovered during the comparison against the public Git histories, including the companion branch-history-v1 collection. It omits previously matched files, bytecode, transient test caches and empty control locks. A missing file in a partial checkout supplies no evidence of an intended deletion. The recovered snapshot commits keep unrelated files from their recorded base unchanged. Use their IDs for historical inspection in endomorphosis/ipfs_datasets_py. Current development should start from the maintained repository.

In index.json, versions maps an original file identity to the distributed identity. The 156 exact copies retain their original bytes. In the remaining 25 files, placeholders replace local home and temporary directory prefixes. The group records distinguish source_parent from its public counterpart when earlier history has a privacy correction. The snapshot_commit field identifies the historical commit and git_path locates the archived file within it. The index and archive can be checked locally without GitHub.

The Datasets license accompanies the archived versions in LICENSE.txt inside versions.zip.
