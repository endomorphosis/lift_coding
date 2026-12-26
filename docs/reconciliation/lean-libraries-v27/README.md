# Recover the U.S. Code logic library and Constitution drafts

This snapshot preserves Lean sources through IPFSLogic 0.27. It covers 24 library editions with paired publication receipts and the Constitution work listed in [the draft map](drafts/lean-drafts.json). It contains early drafts and failed experiments alongside sources that passed checks. For the maintained build use the [0.27 Datasets project](https://github.com/endomorphosis/ipfs_datasets_py/tree/59b2915e353cd6036dce787101276181e4cbf9b2/ipfs_datasets_py/logic/autoformal/lean).

| Source set | Paths counted | Distinct byte sequences | Where to look |
| --- | ---: | ---: | --- |
| Paired library editions | 6,781 | 673 | [Source and edition catalogue](drafts/libraries.json) |
| Constitution draft selection | 1,577 | 556 | [Draft map](drafts/lean-drafts.json) |
| New draft content within that selection | 59 | 40 | [Draft files](drafts) |

The counts overlap. The pinned Datasets tree supplies 508 sources, including the external stopping fixture. The adjacent [library directory](library) supplies 165 more, including the two generated audit programs. Of the 556 distinct draft bodies, 516 match earlier editions. The other 40 remain labeled as drafts. Twelve generated files retain extra trailing newlines in gzip form. The reader restores the original bytes.

## Restore using local Git files

Use the full directory containing this guide and a separate plain [Datasets source tree](https://github.com/endomorphosis/ipfs_datasets_py/tree/59b2915e353cd6036dce787101276181e4cbf9b2) at commit `59b2915e353cd6036dce787101276181e4cbf9b2`. The reader checks every required file, including the fixture outside the Lean package. Other Datasets paths are outside this check. Use Python 3.11 or newer on a case-sensitive POSIX filesystem. Check the reader digests against the independently recorded release before running code.

| File | SHA-256 |
| --- | --- |
| `from-git.py.txt` | `cb73b47c3fde0f8dde0c437c5de1f6a8a7f11d0d4e2518a441aae36c7d9daf94` |
| `drafts/verify.py.txt` | `2ff5e0dca9c281ab04f10514115fb7fe6e632d9933e2ab3d2474c700e4e0f211` |
| `drafts/index.json` | `cc324b5ede21d84c551b300f1f21de3d6963b72f9c27fb81819d5a22e4df3e68` |

From this directory, replace the example paths below. Each destination must be new, in a private directory you own outside the input trees.

```sh
python3 -BIS from-git.py.txt /path/to/Datasets
python3 -BIS from-git.py.txt /path/to/Datasets --edition ipfs-uscode-logic-library-v27 --restore /private/work/v27
python3 -BIS from-git.py.txt /path/to/Datasets --all-drafts --restore /private/work/charter
```

The first command checks 673 library bodies and 40 additional draft bodies offline. The second writes 510 edition paths. The third reconstructs all 1,577 recorded draft paths, including one ending in `.lean.DATA`. To select another edition, use its exact release name from `drafts/libraries.json`. The reader runs no Git, Lean or training jobs. Get build settings, compiler versions and proof results from the associated release.

## Publicus archives

[Release links and digests](releases.json) records the source commits, immutable revisions, manifests, indexes, download checks and checkpoint payload hashes. [Recovery instructions](drafts/USAGE.md) explain how to use the downloaded library in place of a Datasets tree. All links below point to revisions that were read back anonymously.

| Release | Files | Bytes |
| --- | ---: | ---: |
| [constitution-clause-replay-v1](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/a3aa13ed435d960112790938efe115dceac825ba/experiments/20261226-ipfs-uscode-constitution-clause-replay-v1) | 56 | 4,162,058 |
| [lean-source-inventory-v2](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/87b7bfa27b711f63ebae34d03d545623683ead0a/experiments/20261226-ipfs-uscode-lean-source-inventory-v2) | 282 | 3,021,994 |
| [logic-library-v27](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/f4aadb89a1ab42bfaab4cfe1fd16a5f846341d33/experiments/20261226-ipfs-uscode-logic-library-v27) | 789 | 75,806,044 |
| [constitution-source-drafts-v1](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/482937b4e431be9ea429d2f6f7bd7af4b6f6f2a6/experiments/20261226-ipfs-uscode-constitution-source-drafts-v1) | 49 | 4,154,356 |
| [constitution-byte-judgment-v1](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/60d9f24168fbc3391e2aceb0251225f52559a440/experiments/20261226-ipfs-uscode-constitution-byte-judgment-v1) | 55 | 1,448,180 |
| [packed-constitution-bytes-gb10-v1](https://huggingface.co/Publicus/legal-ir-autoencoder/tree/8f042e4d6257037881c2474685dd247d39f0896a/experiments/20261226-ipfs-uscode-packed-constitution-bytes-gb10-v1) | 2 | 22,035,185 |
| [constitution-byte-judgment-v2](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/e8f34c82f13e56db4a36464f4522aa44c049554b/experiments/20261226-ipfs-uscode-constitution-byte-judgment-v2) | 55 | 1,304,197 |
| [packed-constitution-bytes-gb10-v2](https://huggingface.co/Publicus/legal-ir-autoencoder/tree/d09cb2dddb312069562384ac9b523f0da7e02f8f/experiments/20261226-ipfs-uscode-packed-constitution-bytes-gb10-v2) | 2 | 29,376,082 |
| [constitution-byte-judgment-v3](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/5470345f3de9972dbdafcffe982cdfc73ef240a1/experiments/20261226-ipfs-uscode-constitution-byte-judgment-v3) | 55 | 1,228,776 |
| [packed-constitution-bytes-gb10-v3](https://huggingface.co/Publicus/legal-ir-autoencoder/tree/c7eb666dafd82ce87d8f1fbf8ee5886314fed583/experiments/20261226-ipfs-uscode-packed-constitution-bytes-gb10-v3) | 2 | 55,571,038 |

The [scope table](drafts/scope.md) and [theorem locations](drafts/scope.json) distinguish 40 formal profiles. The 0.27 library has 333 modules and 3,516 named theorems. A separate [source-copy diagnostic](drafts/observations/combined.json) checked 37 declarations in one combined run. Empty axiom reports describe dependencies of the named Lean declarations. They cannot establish the correct legal interpretation of a clause.

The three local GPU studies used the same 206 fit and 45 previously inspected development intervals. The wider model reached exact reconstruction in both directions on all 206 fit examples in its best runs. It reached **0 of 45** on development. Those examples have influenced experiments and cannot serve as a fresh holdout. Each checkpoint archive preserves its payload and index. The clause replay checks 54 snapshots on 251 intervals. No legal approval or complete formalization follows from those tests.
