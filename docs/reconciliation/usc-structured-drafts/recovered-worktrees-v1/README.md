# Recovered U.S. Code and Constitution drafts

Use [Datasets main](https://github.com/endomorphosis/ipfs_datasets_py/tree/main) for current work. These historical source files came from a comparison of 916 retired checkouts. The [inventory](versions.json) distinguishes revisions of the same path. It includes 405 additional file versions across 143 paths, with 610 observations. See [the recovery guide](USAGE.md) for the scope and exclusions.

Browse the [36 Lean files](lean) here or restore the complete archive. Some versions were superseded or rejected. Recovery carries no legal approval, proof credit or permission to train.

## Restore and verify

The [Publicus release](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/e75fcaa78e044da7cc6a2880e599dfb25782bf1e/releases/20261226-uscode-constitution-recovered-files-v1) holds the same two files. Download both to this directory if you are restoring from Hugging Face. Check the following SHA-256 values before running the reader.

| File | SHA-256 |
| --- | --- |
| lossless_bundle.py.txt | 32bcdfacc53eb772c14fe10cd1a57368ca7ef9fec9f07f8eed9a2f855883dfb8 |
| index.json | c8371aff1a21c50ed40c0b645514ae414283c66472ff072328160ac050d3ba06 |
| payload.zip | 605d33ef03615d659944ed0df70673a4636ce68a12a9c9980cc8c1788f7198b7 |

With Python 3 and Git installed, run these commands from this directory. Use a fresh directory for the extracted files and a local Datasets repository containing commit `8a5f17a2138b3dff7101ab13a53dad6a8a422838`.

    python3 -BIS lossless_bundle.py.txt . c8371aff1a21c50ed40c0b645514ae414283c66472ff072328160ac050d3ba06 605d33ef03615d659944ed0df70673a4636ce68a12a9c9980cc8c1788f7198b7 --restore NEW_DIRECTORY
    python3 -BIS NEW_DIRECTORY/verify.py.txt --datasets PATH_TO_DATASETS

Verification reconstructs 230,994,783 original bytes, compares each SHA-256 and Git blob ID and checks 87 guide patches in both directions. Add `--restore NEW_PRIVATE_DIRECTORY` to the second command to retain the originals separately.
