# U.S. Code and Constitution translation drafts

This folder preserves independent development versions of the Lean reader, training and proof checks. The drafts are for recovery and comparison. The active implementation belongs to [Datasets](https://github.com/endomorphosis/ipfs_datasets_py). No draft is a signed legal interpretation.

[Recovery instructions](USAGE.md) describe each patch. The [source manifest](drafts.json) records the corresponding base commit for each set. After verifying the files, run the included checker against a local Datasets repository that contains those base commits.

    python3 -BIS verify.py.txt PATH_TO_DATASETS

The checker uses temporary Git indexes. It verifies 43 observations, 36 distinct path and content pairs, and eight complete Lean files. It never runs the proposed implementations.

## Independent archive

The [Publicus dataset](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/b21f4310ccb67b08b7c3c14345ef622a2957288c/releases/20261226-uscode-constitution-translation-drafts-v1) stores this material as an index and a ZIP payload. All 22 restored files were checked after anonymous download. This page is the extra GitHub navigation file.

| File | SHA-256 |
| --- | --- |
| index.json | f0f92ab86a797170dd0570668cafdcc5623beed02aa5d63520c87affd0172b92 |
| payload.zip | 395cd08875c743d6fa9beaaa4d207bd093b17b62637925c43d40bf653b6fb36c |

To restore from that pair, download both into one directory and use the included reader. Choose a new output directory.

    python3 -BIS lossless_bundle.py.txt PAIR_DIRECTORY f0f92ab86a797170dd0570668cafdcc5623beed02aa5d63520c87affd0172b92 395cd08875c743d6fa9beaaa4d207bd093b17b62637925c43d40bf653b6fb36c --restore NEW_DIRECTORY
