# Two recovered October source files

The [original audit](https://github.com/endomorphosis/lift_coding/tree/60bf1188e068c1e1c49b147a637d66e83a65c944/docs/reconciliation/usc-structured-drafts/source-chain-v1) recorded 455 source claims. Git matched 454. One October 14 run used an earlier copy of the parent occurrence adapter, before a change to its dependencies and input-size checks. This supplement recovers that copy and the separate test file identified by the first test receipt.

| Source | Recovered bytes | Committed bytes | Recovered SHA-256 |
| --- | ---: | ---: | --- |
| adapter.py.txt | 31,354 | 33,358 | `d8f3c96440ece17e04a82a45fb45851631b94234f739fc57b0b6ba8fdd286999` |
| tests.py.txt | 32,408 | 35,980 | `810ee70551e65fe083d2ce20405e831bd288f63b29b3c36cc4e292c114286383` |

The adapter is the missing claim. The historical tests supply a second file identity and do not add another claim to the 455. Both files were reconstructed by undoing changes in [the committed version](https://github.com/endomorphosis/ipfs_datasets_py/commit/651322cb00f166191c2b904e67b2b666351f8b18). The recovered texts match the recorded lengths and SHA-256 values. The original audit is unchanged. Git coverage remains 454. This archive does not establish who ran the earlier code or authenticate the source of the law.

## Verify locally

Use Python 3.11 or newer. Set `archive` to the directory with the six files. Obtain the index and verifier digests from the separate GitHub recovery note. Inspect the verifier and confirm both hashes before running the check.

```sh
umask 077
sha256sum "$archive/verify.py.txt" "$archive/index.json"
python3 -BIS "$archive/verify.py.txt" "$archive" "$pin"
```

The reader checks all bytes, applies 11 adapter edits and three test edits in both directions, and checks both Git blob IDs and SHA-256 values. It never imports the recovered code. Use the following optional inputs for a stronger check.

* `previous` is the earlier [archive](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/9bc3138dc7887666dc0de3edb8be7094c8388d71/experiments/20261226-ipfs-uscode-source-chain-drafts-v1) with its original index and payload. Its reports retain the two validation receipts, both producer manifests and the original discrepancy.
* `committed` is a Datasets checkout root at `651322cb00f166191c2b904e67b2b666351f8b18`. Only the two named files are read.
* `--restore` writes both texts under a new directory inside a trusted private parent.

```sh
python3 -BIS "$archive/verify.py.txt" "$archive" "$pin" \
  --previous "$previous" --committed "$committed" --restore history
```

The two October manifests list different source files but identical references to 4,941 records. The corresponding record streams agree across all 6,013,603 bytes. The old receipts report 78 and 84 passing cases, respectively. This check does not run those tests, enable training, supply a proof of legal meaning or authorize use of the earlier adapter in production. The committed version added the profile dependency and earlier limits on serialized inputs. Keep the recovered files as evidence.
