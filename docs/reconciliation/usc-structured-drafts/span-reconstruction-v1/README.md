# Ordered spans and native proof-cache drafts

The [Datasets change](https://github.com/endomorphosis/ipfs_datasets_py/commit/20bfab819a3c6d4e0f58bea241810446caaab4ab) checks clause order and multiplicity in a controlled legal grammar. The [Publicus copy](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/445e2f368c77ddbbd08599fc723d34388617c323/experiments/20261226-ipfs-uscode-span-reconstruction-v1) has exactly the two files in `archive/`. The [readback](hub-readback.json) records their anonymous download and hashes.

The index lists 147 occurrences of 78 distinct source files, proof records and observations across 21 runs. The archive includes failed attempts, warm-cache controls, and the source for a repeated rule. The fixture compilation checks and replay exercise the software. They establish no statutory interpretation and add no approved training labels. The software qualification recorded 2,377 distinct passing tests, including 12 native cases. Reopening this archive launches no prover.

## Check a copy

Run in the repository root with Python 3.10 or newer. Use a new destination. The first command validates the archive and only writes files. Inspect the restored reader before running the second command.

```sh
bundle=docs/reconciliation/usc-structured-drafts/span-reconstruction-v1/archive
index=876bd968f6c8889dd2fab5536b9c2a2e31603e3af341f3360aaa3c70cb04bf36
payload=efd671693d1709c30c0d7cc72ec7a857aee85799ba38b1454b706ad1312c0c99
fresh=$(mktemp -d)/ordered-spans
python3 -BIS scripts/autoformalization_lossless.py "$bundle" "$index" "$payload" --restore "$fresh"
python3 -BIS "$fresh/verify.py.txt" "$fresh" "$index"
```

The public check verifies 112 original occurrences byte for byte. In 35 others the toolchain installation path is represented by a token. These templates cannot be imported as proof records. Retained hashes bind the original prefix, lengths and bytes. A private restoration with the original prefix matched all 147. See `USAGE.md` in the restored directory for the optional check. The compiled object files were measured but the original test retained only their sizes and hashes.
