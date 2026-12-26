# U.S. Code and Constitution draft source history

Recover a specific formalization, compare competing versions, or reconstruct the historical source collection offline. The archive preserves partial programs, rejected experiments, test controls and shared library code alongside successful examples. An exact byte match establishes provenance only. It does not certify a proof or a legal interpretation.

This edition covers [Publicus at 65adb296](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/65adb29617f5356c71706c0bdf8af684a41d7383) and the earlier path inventories listed in the index. It combines **87,870 file paths** into **12,271 distinct files**. These include 85,070 Lean path occurrences and 11,957 distinct Lean files. Identical files at different paths retain every listed name. Different drafts with the same basename remain separate. Counts include infrastructure and fixtures, so they cannot be used as counts of provisions or verified translations.

## Get a draft

Download this directory from one immutable GitHub or Hugging Face revision. Keep the filenames together. On a case-sensitive filesystem with Python 3.10 or later, run the following commands from that directory. The recovery script uses the standard library, works offline and never runs the archived code.

```sh
sha256sum -c SHA256SUMS
python3 -IB recover.py list
python3 -IB recover.py verify all
python3 -IB recover.py restore books ./uscode-books
python3 -IB recover.py restore charter ./constitution-drafts
python3 -IB recover.py restore drafts/assemblies/widelexb/tree ./widelexb
python3 -IB recover.py restore libraries/ipfs-uscode-logic-library-v27 ./library-027
```

For a single source or a smaller group, use `files` to find the necessary parts. Each line gives the SHA-256, length, archive filename and path separated by tabs. The index and reader alone suffice to list files.

```sh
python3 -IB recover.py files books
python3 -IB recover.py files charter/charterlab
python3 -IB recover.py restore charter/charterlab/ArchiveExamples.lean ./one-file
python3 -IB recover.py compare ./one-file/ArchiveExamples.lean
python3 -IB recover.py compare ./uscode-books --scope books
```

A single file restores under its basename. A directory restores relative to its selected prefix. Use a new destination in an existing private parent without links, and keep it free of concurrent writers. The reader refuses existing destinations. An interrupted write can leave a `.restore-incomplete` marker. Use a new destination and verify again before use. The uncompressed full tree is 2,470,573,860 bytes plus filesystem overhead. Use `restore cache` for a flat, content-addressed collection of 1,602,999,766 bytes.

For a proposed addition, run `compare` on a source-only file or directory. Without a scope it checks which file contents are already archived under any name. With `--scope` it checks filenames relative to that directory as well as bytes. Results name missing paths and unmatched files. Exit 0 means every requested file matched, 1 means differences and 2 means a usage or verification error. Compare clean source trees separately from build products, Git internals and symbolic links.

## Find an earlier version

[RELEASES.tsv](RELEASES.tsv) covers 255 public release and experiment prefixes. Columns count directly stored files, archive members, decoded aliases, Lean paths across those three categories and logical bytes. The remaining inventories below supply extra path aliases. [INDEX.md](INDEX.md) explains the integrity checks and field names.

| Selector | Files | What it recovers |
| --- | ---: | --- |
| `books` | 121 | The original [USLM 119-102 books project](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/resolve/b67cdfdac96effd75ec0c4461230c48ebf53bb58/releases/uslm-119-102-files-v1/corpus/books.json) with 61 Lean files, 58 text tables, toolchain and 122-byte project configuration. This is a view of existing files. |
| `hub` | 26,009 | Original paths in the pinned dataset, including 24,998 standalone `.lean` files, selected project inputs and licenses. |
| `members` | 8,236 | Named source files in 461 historical packages. The 7,575 Lean files include 4,171 layout examples and 97 Constitution proposal-cycle sources. The path retains the original archive name. |
| `expanded` | 18 | Plain Lean files decoded from the accompanying original gzip files. |
| `drafts` | 43,718 | The [assembly and edit inventory](https://github.com/endomorphosis/lift_coding/tree/8e14ae24d5c818971f0f3d49ab0e0fda34c93d76/docs/reconciliation/uscode-constitution-drafts/20261226-v1) with its 360 editable sources, trials and example programs. |
| `charter` | 1,577 | [Constitution draft paths](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/482937b4e431be9ea429d2f6f7bd7af4b6f6f2a6/experiments/20261226-ipfs-uscode-constitution-source-drafts-v1) from Charterlab and related runs. |
| `libraries` | 6,781 | Earlier Lean modules across 24 recorded library labels through 0.27. |
| `tracked` | 1,531 | Original Git paths in the [five-repository Lean inventory](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/87b7bfa27b711f63ebae34d03d545623683ead0a/experiments/20261226-ipfs-uscode-lean-source-inventory-v2). |

## Scope and reuse

The snapshot is a source recovery aid. It preserves the original marked-up legal text where embedded, competing readings, earlier mistakes and proof attempts without choosing among them. It omits model weights, live credentials, deployment state, compiled-only packages, most external datasets and later work including library 0.28 onward. Some source programs require the original environment, additional data or supporting tools. No training, publication permission for new material, reviewer decision or proof status follows from restoration.

Retain source notices and applicable upstream terms. Recover the four available repository license files with `python3 -IB recover.py restore hub/experiments/20261226-ipfs-uscode-lean-source-inventory-v2/licenses ./source-licenses`. See the original repositories for additional terms, including [Mcp-Plus-Plus](https://github.com/endomorphosis/Mcp-Plus-Plus). Treat recovered research code as untrusted until inspected. Keep new drafts in new snapshots so prior content identities remain reproducible.
