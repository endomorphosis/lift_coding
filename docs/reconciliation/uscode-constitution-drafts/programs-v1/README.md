# U.S. Code and Constitution draft programs

Find a passage, compare its alternative Lean expressions, or recover an earlier program even when an experiment directory is gone. This snapshot keeps **778 files from 72 public release prefixes**. It complements the [Lean source history on GitHub](https://github.com/endomorphosis/lift_coding/tree/a6cfd1ca48860f542e312bec77c19e63c2b22628/docs/reconciliation/uscode-constitution-drafts/source-history-v1) and [the same history on Hugging Face](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/74b9af1b9128409a5a790257ec05d288f1d636b1/experiments/20261226-uscode-constitution-source-history-v1).

**Keep this archive out of training and reward inputs.** It includes held-out examples, failed alternatives, historical predictions, controls and intentionally negative cases. The original selection, split and review restrictions still apply. The checks establish file identity and correspondence to recorded Lean declarations. They do not assess legal fidelity, select a reading or prove a theorem.

## Find a passage

Use the files in this directory together. The reader uses only the Python 3.10+ standard library, needs no network access and does not execute recovered code. Run it on a case-sensitive filesystem.

```sh
sha256sum -c SHA256SUMS
python3 -IB programs.py list
python3 -IB programs.py lookup usc02.xml:1351:0
```

The example prints two JSON lines. Each contains the original record, its source table and its 1-based row. The two records have identical passage text but different Lean terms. [VARIANTS.tsv](VARIANTS.tsv) lists both alternatives for **1,457 such pairs**, with text and term hashes, table rows and module line numbers. The key is the combination of the original identifier **and** the text hash. Using only the identifier would lose other distinct records. Preserve the original case in identifiers such as `usc05A.xml:89:673` and `usc11a.xml:24:322`.

[FILES.tsv](FILES.tsv) gives each archive path, role, byte count and SHA-256. [RELEASES.tsv](RELEASES.tsv) groups them by the original release prefix. [CHECKS.md](CHECKS.md) describes the comparison and its limits.

## Recover or compare drafts

```sh
python3 -IB programs.py verify
python3 -IB programs.py files constitution
python3 -IB programs.py restore constitution ./constitution-programs
python3 -IB programs.py compare ./constitution-programs --scope constitution
python3 -IB programs.py restore terms ./term-tables
python3 -IB programs.py restore hub/releases/uslm-119-102-files-v1/definitions/v1/context/passages/terms/usc02.xml.jsonl ./one-title
```

Use an empty private parent and a **new** destination for each restore. The reader verifies compressed files, ordered segments, reconstructed contents and destination paths. It refuses to overwrite. An interrupted directory can have a `.restore-incomplete` marker. Keep it separate and restore into a fresh location. A restore of `all` writes 1,490,730,006 bytes in regular files. Allow additional space for the downloaded archive, directories and filesystem overhead.

| Scope | What it restores |
| --- | --- |
| `terms` | 464 U.S. Code title tables across eight profiles, including 14 empty files |
| `uslm` | Those tables and 81 associated programs, predictions and controls |
| `constitution` | 21 files with candidate comparisons, text round trips and corpus references |
| `all` | 753 direct public files under `hub/` and 25 archived members under `members/` |
| `cache` | 670 distinct original byte sequences, named by SHA-256 |
| An exact path or directory from the table | One file by basename or the selected subtree |

`compare` with a scope checks relative file names and contents. Without a scope it checks only whether the given contents occur in this snapshot. A match is exit code 0. A mismatch or an absent passage in a known title is 1. Invalid input or a failed integrity check is 2.

## Follow an expression to Lean

Put the companion source archive in a sibling directory named `source-history-v1`. Only its reader, index and the parts for the U.S. Code release are required. The following commands use paths relative to this directory.

```sh
python3 -IB ../source-history-v1/recover.py restore hub/releases/uslm-119-102-files-v1 ./lean-uslm
python3 -IB programs.py audit ./lean-uslm
```

This checks all 362,065 expressions against 1,089 recorded modules and accounts separately for 38,183 definition-use links. A removed, changed or symlinked required module fails verification. The reader does not fetch a substitute. The 350 cases with source escape spellings retain their exact bytes in both archives.

## Scope and lineage

The input snapshot is [Publicus/autoformalization-artifacts at 65adb296](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/65adb29617f5356c71706c0bdf8af684a41d7383). This collection preserves the selected term tables, earlier programs, proposals and related controls. Other releases, weights, build outputs and independent proof records remain in their own repositories. Consult the original package instructions when interpreting any field. All new drafts should keep distinct content hashes and release names so a later selection cannot replace an earlier alternative.
