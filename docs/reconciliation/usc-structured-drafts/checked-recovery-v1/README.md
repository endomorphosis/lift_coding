# Retained Lean translations and conditional checks

Browse [the 105 distinct Lean sources](lean) or use [the lookup table](records.json) to find input versions by test. A test can compile an intentionally wrong proposition to check that Lean refuses it. The sources include partial translations, semantic comparisons, counterexamples, readers and proof attempts. The [recovery guide](USAGE.md) explains the scope.

## Recover the compiled modules, cache and run evidence

The [Publicus release](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/bab16afaf3f39b8bca1c96c324454ed98e7131d6/releases/20261226-legalir-checked-recovery-v1) stores the complete archive, including the same sources, 38 distinct compiled modules and their available support files. Verify the two files against the following SHA-256 values before recovery.

| File | SHA-256 |
| --- | --- |
| index.json | 7e5990ce185670224a895fdb6895b768a35a31fa3b949bf8502209e0d7514499 |
| payload.zip | a50b625ebd5a47fb5b30f495f60a6c6f93421caeb014d3745d4132c7f3daedac |
| lossless_bundle.py.txt | 32bcdfacc53eb772c14fe10cd1a57368ca7ef9fec9f07f8eed9a2f855883dfb8 |

From this directory, put the downloaded payload beside the included index. Run both checks with Python 3 and a local Datasets repository containing the guide revision identified in USAGE.md.

    python3 -BIS lossless_bundle.py.txt . 7e5990ce185670224a895fdb6895b768a35a31fa3b949bf8502209e0d7514499 a50b625ebd5a47fb5b30f495f60a6c6f93421caeb014d3745d4132c7f3daedac --restore NEW_DIRECTORY
    python3 -BIS NEW_DIRECTORY/verify.py.txt --datasets PATH_TO_DATASETS

The second command verifies 395 records and 25,868,952 bytes. It also checks that every Lean input named in six command logs can be recovered by hash. The checks operate on files without executing any recovered Lean code. The archive confers no legal, model or proof approval.
