# Lean drafts and evidence from the recovered calendar experiments

Use the [recovery guide](USAGE.md) and the [file map](records.json) to trace the original studies. This directory contains 2,430 distinct [Lean source files](lean), including experiments that were never accepted. It preserves the [source and training reports](studies), [proof-cache examples](proof-records) and [project configurations](projects). The current implementation is in [ipfs_datasets_py](https://github.com/endomorphosis/ipfs_datasets_py/commit/055bcfdacd9838f0726302730dec01c16845b36f).

## Restore the original layout

Download `payload.zip` from [the pinned Publicus release](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/1c09e8c9e4fde636fdff3dc933813e08ae20f9c7/releases/20261226-recovered-legalir-calendars-and-studies-v1) to a separate, empty directory. Copy this directory's `index.json` there as well. The payload supplies the compiled bytes. Validate the files with the checksums below before running any code.

| File | SHA-256 |
| --- | --- |
| index.json | 59f728654801c73f833b72b557542cf4def937530a9d76e1480721dbf08431f9 |
| payload.zip | 585f9d34eae373addcf4855deb44f973f3d66d084ad7b8e213dcde4246653d95 |
| lossless_bundle.py.txt | 32bcdfacc53eb772c14fe10cd1a57368ca7ef9fec9f07f8eed9a2f855883dfb8 |
| verify.py.txt | 7cc5b17890a0726a5801649f7fc68dbe9e1e0a8112b4c6d8de21ea611899ea00 |

Run these commands from the GitHub directory. Use a new directory for each output.

    python3 -BIS lossless_bundle.py.txt PAIR_DIRECTORY 59f728654801c73f833b72b557542cf4def937530a9d76e1480721dbf08431f9 585f9d34eae373addcf4855deb44f973f3d66d084ad7b8e213dcde4246653d95 --restore EXTRACTED
    python3 -BIS EXTRACTED/verify.py.txt --datasets PATH_TO_DATASETS --restore NEW_DIRECTORY

The second command verifies and restores 8,621 files from 4,945 distinct byte sequences. Retained diagnostics include tests of expected rejection. A restored file carries no new claim of proof validity, model quality or legal interpretation.
