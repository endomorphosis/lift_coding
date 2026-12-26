# U.S. Code draft readings and open definitions

This is a recovery copy of **historical proposals** for USLM 119-102. It keeps alternate logical readings, draft-to-source coordinates, conditional examples, declaration bindings and the outcomes recorded by the original producers. A successful restoration establishes which bytes survived. It grants no legal review, proof, gold-label or training status.

[Find open definitions](OPEN_DEFINITIONS.tsv) · [Browse files](FILES.tsv) · [Compare profiles](CHECKS.md) · [Check integrity](SHA256SUMS)

The [original public snapshot](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/65adb29617f5356c71706c0bdf8af684a41d7383) includes multiple historical releases. This set preserves **1,736 files** in nine public release directories. A companion archive supplies the program inputs to reproduce 58 additional forward-edition title files.

## Read an individual proposal

Download this directory, including the archive parts. Use Python 3.10 or newer in a trusted, private, case-sensitive directory. The reader uses the standard library and works offline. It reads records as data and never imports the restored material. Verify the reader against a trusted copy of the release before using it.

```sh
sha256sum -c SHA256SUMS --quiet
python3 -IB readings.py list
python3 -IB readings.py files role/definition-graph
python3 -IB readings.py lookup role/definition-graph usc19.xml:10664:0
```

The example returns both alternatives in the same original row. One has a candidate graph. The other records an unsupported reflexive component. The command looks for exact values in `id`, `address`, `declaration.id` and `link.id` in JSON Lines files. It does not select a preferred reading. A match can occur more than once. Exit codes are 0 for success, 1 for an absent ID or a completed comparison with differences and 2 for an unsuccessful operation.

## Restore an exact snapshot

```sh
python3 -IB readings.py verify
python3 -IB readings.py restore all fresh
python3 -IB readings.py compare fresh --scope all
```

Allow 3 GB of free space for all restored data. The destination must be new. Each file is written separately without executable permissions. Every reconstructed file has a length, SHA-256 and Git blob identifier. The final check reopens the entire output and checks the spelling and contents of each path. If interrupted, retain the directory with its `.restore-incomplete` warning and use a new destination.

Use a named role or an exact path from `FILES.tsv` for smaller restores. The `cache` scope writes one file per distinct content digest. Multiple historic names may point to the same content. To check only a folder's contents, supply the same scope to both commands.

```sh
python3 -IB readings.py restore role/sets uses
python3 -IB readings.py compare uses --scope role/sets
```

## Reproduce the 58 title tables and check the joins

Download [programs-v1 from GitHub](https://github.com/endomorphosis/lift_coding/tree/5d417a2e871eafefb47978972fcbf4c550c8c84d/docs/reconciliation/uscode-constitution-drafts/programs-v1) or [the matching Hugging Face archive](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/29a98e72af7c904dfc8c3ed72c6e0867b4a894e6/experiments/20261226-uscode-constitution-draft-programs-v1) as a sibling directory named `programs-v1`. The following commands use the restored term files as immutable inputs.

```sh
(cd ../programs-v1 && sha256sum -c SHA256SUMS --quiet)
python3 -IB ../programs-v1/programs.py restore terms terms
python3 -IB readings.py audit terms
python3 -IB readings.py forward terms forward-edition
```

The first restore produces 464 files. The audit checks seven program profiles and the eighth definition-use profile, including references across titles. The last command reproduces the [66-file forward edition](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/65adb29617f5356c71706c0bdf8af684a41d7383/releases/uslm-119-102-forward-terms-v1) with its own seven manifests and original notice. It verifies every required term and passage digest and the exact output bytes. It uses the recorded per-row markers and original serialization. It runs no new encoder. Use this command to restore the forward edition separately from the direct snapshot.

## Coordinate review

The open-definition table identifies 5,989 original rows with no terminal definition. Each entry gives the recorded reason, relative path in the restored terms, one-based line number, SHA-256 of that raw line **including its terminator** and SHA-256 of the file. For parallel review, partition by title and reason, retain the original edition and hashes, and resolve cross-title references against the complete set. A missing terminal remains unresolved. A nonempty terminal alone cannot establish that a definition governs a statutory use.

For companion Lean modules see [source-history-v1](https://github.com/endomorphosis/lift_coding/tree/a6cfd1ca48860f542e312bec77c19e63c2b22628/docs/reconciliation/uscode-constitution-drafts/source-history-v1). It includes Constitution drafts. This supplemental archive focuses on U.S. Code programs, graph readings and conditional experiments. Preserve each collection's original provenance and licensing.
