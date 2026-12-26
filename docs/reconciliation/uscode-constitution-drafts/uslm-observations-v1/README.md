# U.S. Code drafts at release point 119–102

This directory restores every file in one [historical USLM release](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/65adb29617f5356c71706c0bdf8af684a41d7383/releases/uslm-119-102-files-v1). It preserves 9,708 archive paths, 8,607 different file bodies and 7,106,010,274 restored bytes. It keeps original filenames, including case. Existing packs supply 5,801 paths. New packs supply the other 3,907.

**Draft status.** A recovered theorem name records where the author placed text. A matching observation records a table saved by the producer. Neither establishes that a theorem was checked or that a statute received the correct interpretation. The archive preserves alternatives, unsupported cases, and historical failures. It confers no approval to use a record for training or evaluation.

## Find a draft

Use Python 3.10 or newer with its standard library. The reader works offline. Start with `uslm.py`, `index.json.xz` and `DECLARATIONS.tsv.xz`. Review the script and compare its SHA-256 with `adb12d3b10acf996f5c570b7e5983aaff44f215c874d573ee72a51c4f9eeac70` before use.

```sh
python3 -IB uslm.py summary
python3 -IB uslm.py locate USCodeFiniteCases.activation
python3 -IB uslm.py show USCodeFiniteCases
python3 -IB uslm.py list trace/USCodeFiniteCases
python3 -IB uslm.py parts trace/USCodeFiniteCases
```

The example declaration occurs in two paths at line 193. The trace points to seven paths with three distinct byte sequences. For this trace, keep `observations-63c62dc111ce5999b7.tar.xz` here and put `source-de3c196d26c21a94d4.tar.xz` in a sibling folder called `source-history-v1`. These two packs total 4,202,892 bytes. The last command lists the checksums, byte counts, directories and files for any selection.

```sh
python3 -IB uslm.py verify trace/USCodeFiniteCases
python3 -IB uslm.py restore ../case-study trace/USCodeFiniteCases
python3 -IB uslm.py compare ../case-study trace/USCodeFiniteCases
```

Use `name/USCodeFiniteCases.activation` to retrieve every matching source and theorem-name file. Use `trace/USCodeFiniteCases` for the observed tables, corresponding modules and their readers. You can also use the exact path of a module, reader or observation after `trace/`. The reader preserves all associated paths in the selected relationship. It never ranks options by filename.

## Restore the snapshot

Download all local files and the three earlier collections listed below. Use either host or a combination. Keep each collection in its own folder. The GitHub layout already has the expected sibling names. For a minimal download use `PARTS.tsv` or `python3 -IB uslm.py parts all`. Only the listed parts from earlier collections are required. No files are needed from a live model, database, SDK or supervisor.

| Sibling folder | Needed parts | GitHub | Hugging Face |
| --- | ---: | --- | --- |
| source-history-v1 | 28 | [History](https://github.com/endomorphosis/lift_coding/tree/a6cfd1ca48860f542e312bec77c19e63c2b22628/docs/reconciliation/uscode-constitution-drafts/source-history-v1) | [History](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/74b9af1b9128409a5a790257ec05d288f1d636b1/experiments/20261226-uscode-constitution-source-history-v1) |
| programs-v1 | 116 | [Programs](https://github.com/endomorphosis/lift_coding/tree/5d417a2e871eafefb47978972fcbf4c550c8c84d/docs/reconciliation/uscode-constitution-drafts/programs-v1) | [Programs](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/29a98e72af7c904dfc8c3ed72c6e0867b4a894e6/experiments/20261226-uscode-constitution-draft-programs-v1) |
| readings-v1 | 201 | [Readings](https://github.com/endomorphosis/lift_coding/tree/6365fe2748cb4c3f6f6828a7b5dd4829b6d6419d/docs/reconciliation/uscode-constitution-drafts/readings-v1) | [Readings](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/bb812042cd2fb2255f5023579c05a09e019a0a0b/experiments/20261226-uscode-constitution-draft-readings-v1) |

Use the actual data bytes for each part. Git LFS pointer files will fail the length and digest checks. Store this archive in a dedicated directory on a case-sensitive filesystem. Use a private parent directory with sufficient free space, and give each writer a distinct restore path. For example, with the sibling layout, run from this directory.

```sh
sha256sum -c SHA256SUMS
python3 -IB uslm.py verify all
python3 -IB uslm.py check-declarations
python3 -IB uslm.py restore ../uslm-119-102 all
python3 -IB uslm.py compare ../uslm-119-102 all
```

For another layout put `--history PATH --programs PATH --readings PATH` before the command. You can substitute a file or directory relative to the historical release root for `all`. An exact selected path retains all its original parent names. `verify local` checks the 3,907 paths provided by this directory without loading earlier collections.

The reader verifies archive parts before reading their contents and writes new, non-executable regular files. It refuses existing destinations. Never treat a directory containing `.restore-incomplete` as complete. Keep an interrupted output separate and choose a fresh destination. `compare` checks an existing copy by path and content. With the entire snapshot selected, it also rejects extra files and directories. A scoped comparison allows other files outside that selection. Review the restored files before using any code. No restored program runs as part of verification.

## What the indexes measure

- `FILES.tsv` binds all archive paths to the content hash, length, Git blob identity, source object and storage location. The 490 selected compressed parts occupy 898,524,480 bytes across all four collections. Treat path counts as overlapping with the earlier releases.
- `OBSERVATIONS.tsv` joins 1,519 observed table paths to 1,522 pairs of modules and readers. Of these tables, 901 use a local layout, 561 match other table bytes and 57 use a group layout. Three matched tables have a second pair of paths. The inventory keeps 908 distinct triples of content hashes.
- `DECLARATIONS.tsv.xz` contains 162,978 entries from 349 theorem-name maps. They have 162,779 different qualified spellings, including 113 with multiple locations. The 336 indexed modules with observations also occur in the observation table. `check-declarations` reads the exact original maps and modules, reconstructs the generated namespace spelling at each line, and compares the sets. This limited scanner is for this pinned inventory only. It does not elaborate Lean or check dependencies.
- All 9,708 paths are portable with the four collections. No original-only files are required. The offline reader leaves all historical versions and proof status intact.
