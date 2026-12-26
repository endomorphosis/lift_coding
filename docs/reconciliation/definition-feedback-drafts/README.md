# Proof-guided definition comparisons

This snapshot links source text, Lean checks and GPU training for **one conditional fragment** of U.S. Code definitions. Historical drafts and training source are inert data files. See [USAGE.md](USAGE.md) and [the inventory](inventory.json) for the failed and corrected diagnostics.

## Reproduce the byte comparison

Use the following three immutable directories. Keep the original filenames. No repository token, model loading or Lean installation is required for verification.

| Directory | Files | SHA-256 of index.json |
| --- | ---: | --- |
| [History](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/f413fb666f7312d852c7f870567bfe793c029345/experiments/20261226-ipfs-uscode-definition-feedback-history-v1) | 6 | `7f076c108d30a8f3b93bbd45f36e423f5756635b2e86029012620c1d3c6d19da` |
| [Proof archive](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/3cc89bae55e5cb7ea3de68287035a3fc599a99a5/experiments/20261226-ipfs-uscode-definition-feedback-v1) | 332 | `652c229bf790199279904b4e12e989e709aadc49d6d644edcbff6c1b58e95fe2` |
| [Packed checkpoint archive](https://huggingface.co/Publicus/legal-ir-autoencoder/tree/bf61e1eaeaaf6e4b95dd578ca483ee7641367c44/experiments/20261226-ipfs-uscode-packed-definition-feedback-gb10-v1) | 2 containing 135 | `8973e13e9f9eabe6a5dc52ed6f929aee9603b84fdc7aba35d0bac2ddf8ae6728` |

This Git directory contains all six history objects verbatim. With the other two directories downloaded at the given revisions, run here on Python 3.11 or later after inspecting the reader.

```sh
python3 -BIS verify_snapshot.py "$PROOF_DIR" "$MODEL_DIR"
```

The feature source ends with two newlines. Git stores it as `fit-features.py.DATA.gz` to retain both. The wrapper verifies this compressed file, restores 34,231 bytes with SHA-256 `1df31cbb8ecd735e48c8250ee6fb8ae3465cb32bd45da7506e8094dc0a1b7e6f` in a temporary directory and checks the history reader's SHA-256 `8e27c5ca4eed7c62ac193d06ad19f5802c8ccebb998a45a438586f401bde9d8d` before running it.

The reader checks the three archives, including the model payload SHA-256 `a95b364f844084da9afa2569f6a8c3fcb70baee00886409b083616a56997d7f3`, the inner and outer index equality and the model's link to the proof archive. The three generated Lean audits in this directory must equal their proof archive members. The fit and evaluation programs, feature projection and numeric checks must equal their model members. The archive readers have separate instructions for arithmetic replay.

## What the experiment measured

The [corpus](https://huggingface.co/datasets/justicedao/ipfs_uscode/tree/91ca1838853ac82d7a12dd4ab47d9686f47667f9) supplies text. The [Lean library](https://github.com/endomorphosis/ipfs_datasets_py/tree/07d68980cc5605efc21654a56b3e5095560dc36b/ipfs_datasets_py/logic/autoformal/lean) checks formal comparisons of supplied readings. A grammar provides boundaries and copies operands. A local 1,623-parameter model learns lexical decisions in both directions and predicts proof choices and witnesses. All 267 fit pairs and 33 development pairs are constructed or from the training allocation. This is an internal diagnostic with no blind generalization or legal approval claim.

After 40 steps, perfect direct and round-trip reconstruction still earned payment for only 15 of 33 development pairs per run. By step 240, all three methods paid all 33 in each of three seeds. Forward and reverse lexical losses were 0.000953 and 0.001331 nats with proof rewards. They exclude copied bytes. Charging for length reduced proof cost from 474 to 364 symbols for two seeds, matching the third. Clause cost stayed at 50,532. Selecting the shortest rendering by a fixed weight edit matched full development credit. This limits what can be attributed to learning.

A missing proof, incomplete answer or mismatch of the supplied readings blocks payment before any length discount. A reciprocal permutation of six verbs preserved both round trips while corrupting every direct interpretation. All 267 such controls earned zero. Repeated checkpoints, alternative readings, controls and diagnostic queries add no entries to statutory coverage.
