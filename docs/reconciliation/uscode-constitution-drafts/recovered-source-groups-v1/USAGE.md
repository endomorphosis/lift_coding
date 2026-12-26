# Recovered U.S. Code and Constitution Lean drafts

These sources preserve intermediate work on legal autoformalization, including attempts that were never compiled, fictional inputs, negative controls, partial modules, tools and deliberately altered examples. Treat every file as research data. The archive supplies no legal interpretation, reviewer authorization, proof or model qualification. A name such as `verified` or `official` is an original label.

The December 26, 2026 inventory found 101,159 Lean file occurrences and 24 companion source fragments in retained project directories outside version-controlled checkouts. Their 2,998 distinct byte strings occupy 55,122,982 bytes before compression. The archive preserves the bytes once per SHA-256, with separate names and counts. It includes earlier shared dependencies so the recovered combinations can be inspected offline.

| Directory component | Distinct source contents | Observed paths |
| --- | ---: | ---: |
| USCode | 66 | 7,666 |
| Constitution | 8 | 244 |

Those counts use literal directory names. Additional generated sources, tests, legal syntax and supporting tools live outside the two named directories. Repeated paths measure file observations, never independent proofs or separate reviews.

## Find a draft

Download the six files together. Python 3.10 or later with its standard library suffices. These commands check the inventory and look up two examples.

```sh
sha256sum -c SHA256SUMS
python3 -IB read_drafts.py verify
python3 -IB read_drafts.py find Constitution/Ratification.lean
python3 -IB read_drafts.py find USCode/DefinitionRoles.lean
```

Each matching row gives the group ID, module path and source ID, in that order. To read one exact Ratification source, use the following command.

```sh
python3 -IB read_drafts.py show 301002a75bfc1482ed61c57bb27cb3d525b6430da709157969f2f4c17db0e89f
```

To recover a group, copy its full ID from the first column into `GROUP` and choose a new directory.

```sh
python3 -IB read_drafts.py save "$GROUP" recovered-group
```

The reader writes inert files with an additional `.DATA` suffix and refuses an existing output directory. It never invokes a compiler, imports a recovered module or starts a training job. Inspect the text before trying to run anything. Some sources contain executable Lean commands.

## How the inventory works

* `sources.tsv` lists 3,024 distinct path and content pairs. A path can have many historical versions.
* `index.json` records 1,623 distinct source groups observed in 16,037 directories. Each group ID hashes the sorted compact JSON map from relative path to content ID. Groups retain recognized module directories. Other sources are grouped with their immediate neighbors. Host directories and machine-specific paths are omitted.
* `sources.zip` holds the original bytes under `objects/<sha256>.lean.DATA`. The index carries the original source suffix.
* `read_drafts.py` checks the pinned index, catalog, group identities and all ZIP entries. `SHA256SUMS` covers the five other files.

Groups describe co-located source files. There is no implied build order, chronological ordering, available import closure or assertion of semantic equivalence. For the separate historical assembly collection with editable drafts, see [GitHub](https://github.com/endomorphosis/lift_coding/tree/8e14ae24d5c818971f0f3d49ab0e0fda34c93d76/docs/reconciliation/uscode-constitution-drafts/20261226-v1) and [Hugging Face](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/dfaa309dd96ab016134709ef571b10f9815fa236/experiments/20261226-uscode-constitution-draft-sources-v1).
