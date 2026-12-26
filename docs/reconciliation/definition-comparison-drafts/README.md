# Comparing possible definitions in Lean 4

[Download the proof cache and evidence](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/2ad00e7595959285ed2b1f38c651ddaecb4be221/experiments/20261226-ipfs-uscode-definition-alternatives-v1) from the pinned Publicus revision. It contains 93 modules, the comparison program, three audit programs, recorded results and the four development attempts kept here. These local copies use `.DATA` so a compiler will not discover rejected attempts as package modules.

## What changed

The program compares candidate readings that share a heading in the same record and edition of [ipfs_uscode](https://huggingface.co/datasets/justicedao/ipfs_uscode/tree/91ca1838853ac82d7a12dd4ab47d9686f47667f9). Each direction either has an implication in this fragment or a separating model that satisfies one definition and refutes the other. It retains every candidate and checks the inverse translation of its selected text.

Of 13,474 pairs across 3,369 records, 39 were equivalent in the projection. For 300 pairs the later reading entailed the earlier one only. For the other 13,135 there were counterexamples in both directions. Address order does not rank the readings. The analysis decided zero questions of legal applicability.

## How to recover the files

With this directory and the unpacked archive, compare both copies and check every stored member. The directory passed to the command must contain regular files, including `index.json`. Use Python 3.11 or later.

```sh
python3 -BIS verify_sources.py 5d1a725bdb33ba8c5165245269a8294316ec80eb02c9809098e182e3d2d55421 /path/to/unpacked-release
```

The expected result has 533 files, 39,021,291 bytes and 97 Lean sources. The reader checks stored bytes and requires no network access or Lean installation. For an independent replay of the evidence follow `USAGE.md` in the archive, after comparing its reader and index against the hashes below.

| Evidence | SHA-256 |
| --- | --- |
| Release index | `bcf9cc5368c4951d4a0842dfc2172e82102f3a6330a36809103758cd73bd10b8` |
| Evidence reader | `30e1a06e05b1b9fec9ab29b7b6ef3e565c96eb73cdbae65bb2ddb70073b265f5` |
| Anonymous download record | `fabdcad6edaf5d1e4f29c83d0415d99f57d9c0d9f59c802b7709443d5cf5fd41` |

## Development history

| File | Outcome |
| --- | --- |
| `truthcasea.lean.DATA`, `truthcaseb.lean.DATA` | Rejected during development |
| `truthcasec.lean.DATA` | Combined diagnostic succeeded, counted separately |
| `seecontrast.lean.DATA` | Rejected due to an incorrect expected ordering of the three pairs |
| `ComparisonChecks.lean.DATA` | Corrected that fixture and checked 56 named examples against the same implementation |
| `Axioms.lean.DATA` | 935 named checks on the compiled library slice |
| `Fields.lean.DATA` | 37 named checks on the new executable definitions |

`history.json` binds the four development attempts to their original outcomes. `inventory.json` links the seven Lean files and that history to the exact paths on the Hub. Earlier diagnostic runs contribute no additional proof counts. The mixed-partition archive is evidence for review and must stay out of model training.
