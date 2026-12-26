# What follows from competing definitions

The [Lean proof cache](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/8ffeeb6f917159c03607646ca85bf94c1c96f201/experiments/20261226-ipfs-uscode-definition-common-v1) covers 137 modules and an executable checker. This supplement preserves the development diagnostics, including rejected drafts, as inert `.DATA` files.

## What was checked

The input is the [pinned GraphRAG release](https://huggingface.co/datasets/justicedao/ipfs_uscode/tree/91ca1838853ac82d7a12dd4ab47d9686f47667f9). At each of 113,545 locations the checker asks which proposed definitions follow from **every** supplied alternative. It keeps a single choice of definition across all objects in an interpretation. A proposition that follows for some objects under one alternative and other objects under another can fail this stronger requirement.

Of the 26,590 locations with competing candidates, 1,183 have support for every candidate. The remaining 25,407 have none supported by every alternative. Single-candidate locations contribute 86,955 more. Across all locations the checker kept the original 157,328 links for audit and used 153,310 representatives for inference. It recorded 67,118 counterexamples. These are conditional results. The input procedure cannot decide which definitions apply to a statute.

## How to recover the files

Compare these working files to the unpacked release. Pass a directory containing the complete archive including `index.json`. The verification command uses Python 3.11 or later and runs offline.

```sh
python3 -BIS verify_sources.py ca5c6899dae705ba10544585eb496aa6d7aba76accbdf7f32b282fcc63ef12bf /path/to/unpacked-release
```

Expect 703 files, 51,378,528 bytes and 141 Lean sources. For an independent replay of the evidence follow `USAGE.md` in the archive, after comparing its reader and index against the hashes below.

| Evidence | SHA-256 |
| --- | --- |
| Release index | `0e566190490d1f90084823f25249ec7a3b9428aa9c753a7d854a4836e854631d` |
| Evidence reader | `9533347e2f8147afd0bff4c8f4e074c0372a917936814f034f6961ef0a4dbf27` |
| Anonymous download record | `1afcec4254c8a54876ac6ce39126296d11cf1a0ff65e055274fca3ea641ac110` |

## Development history

| File | Outcome |
| --- | --- |
| `commonusea.lean.DATA`, `commonusec.lean.DATA` | Rejected during development |
| `commonuseb.lean.DATA`, `commonused.lean.DATA`, `commonusee.lean.DATA` | Combined diagnostics passed independently |
| `Axioms.lean.DATA` | 1,327 named checks on the compiled library |
| `Fields.lean.DATA` | 50 checks on definitions |
| `CommonChecks.lean.DATA` | 55 checks on examples |

`history.json` records the five development outcomes. `inventory.json` links the eight Lean files and that history to their exact paths on the Hub. Diagnostic attempts add no proof credit. Keep this mixed-partition archive out of training.
