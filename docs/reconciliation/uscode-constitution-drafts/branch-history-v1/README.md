# Recovered LegalIR draft history

Use this collection to compare earlier ways of representing the U.S. Code and constitutional provisions. It includes competing approaches, regression tests, partial experiments and deliberately failing examples. A historical draft does not establish the meaning of a provision, authorize training or demonstrate that its tests passed.

## Start with a question

With all five files together, use Python 3.10 or newer. These commands verify the offline copy, locate versions of a definition adapter, display one source draft, and find the commits that discuss parent nominations.

```sh
sha256sum -c SHA256SUMS
python3 -IB read_history.py verify
python3 -IB read_history.py list legal_source_definition_bridge
python3 -IB read_history.py show 1f46319f82fe525fa80f8d8157e7f85597b160eb
python3 -IB read_history.py history "parent nomination"
```

The reader only reads files. It never imports the historical modules or applies their patches.

## What you can recover

| File | Use |
| --- | --- |
| `drafts.zip` | Read 637 historical source and test texts from 166 paths. The files use the inert suffix `.py.DATA`. The original Datasets license is included as `LICENSE.txt`. |
| `index.json` | Trace 2,402 first-parent path changes across 395 earlier commits. The map gives original and public IDs, parents, trees, changes, and adjustments. It covers the code and support changes beyond the offline text selection. |
| `read_history.py` | List paths and search by commit, title or filename without a checkout. |
| `SHA256SUMS` | Check the other four files after download. |

The offline selection covers the legal language, source, graph, compiler, proof and evaluation modules and their associated tests. It also includes scripts for U.S. Code and decoder experiments. For supporting code outside that selection, follow the public GitHub commit links from `history`. The maintained implementation and the current qualification records remain on each project's main branch.

Of the 395 commits, 362 came from checkout or reference records and 33 from an additional search of local Git objects. The keys are D for Datasets, A for Accelerate, H for Hallucinate and P for the parent workspace. Of these, 366 retain their original commit IDs. Removing previously private local paths and host identifiers changed some archived copies. Those edits also changed the IDs of descendants and references to those descendants. The index lists the adjustments for every affected commit.

The map preserves the old identifiers for lookup. It does not require a private machine or a local absolute path. Of the 637 offline texts, 621 are byte-exact and 16 have local paths replaced with placeholders. The index records both versions' sizes and hashes. Use the distributed hashes to check the downloaded files. These copies preserve historical work for inspection and comparison. Consult the current project before running code from older snapshots.
