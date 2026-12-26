# IPFSLogic 0.33.0 generated checks

[Publicus](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/777f2606c48dfbb75b4c373cb85eab2539157d3c/experiments/20261226-ipfs-uscode-logic-library-v33) and GitHub now have matching copies of all **598 Lean and build files** from this release. The [source map](sources.json) lists every path, byte count, SHA-256 and Git blob ID. The remaining files in the 1,031-file cache include receipts, reports and data. They are outside this source comparison.

| Files | GitHub source |
| ---: | --- |
| 594 | [Datasets](https://github.com/endomorphosis/ipfs_datasets_py/tree/087809191994dd90d5fc304330c44d583c44ed19) includes 591 Lean files in the package, two build files and one external test fixture. |
| 2 | [Earlier refusal programs](https://github.com/endomorphosis/lift_coding/tree/478cb31b9246ff4b5b6041ae171048d23b556e2a/docs/reconciliation/uscode-passage-addresses/20261226-v2/generated/refusals) were unchanged. |
| 2 | [ProofList.lean](generated/ProofList.lean) and [RuleChecks.lean](generated/RuleChecks.lean) are the exact generated programs used by the 0.33.0 build and fixture checks. |

The earlier [draft history](../20261226-v4/) covers the development builds. The two generated lists here contain 4,106 library queries and 1,909 fixture queries. Their predicted empty-dependency output matches the recorded Lean 4.34.1 output byte for byte. The separate 8,429-query audit overlaps the library list. The release reported 10,338 distinct queries in all. None of these counts measure statutory coverage, establish the meaning of a law or authorize a training run.

## Check the files offline

From this directory in a trusted checkout, use Python 3.11 or newer. The first command checks the two generated programs against the pinned file list and reconstructs the two recorded output hashes. It does not invoke Lean.

```sh
python3 -BIS verify.py
```

For the full comparison provide the Datasets checkout root at the pinned commit above, a Lift checkout containing the two earlier files and a local copy of the Publicus directory above, including its `index.json`. Supply real directories without symbolic links. The command expects 598 pairs.

```sh
python3 -BIS verify.py --datasets "$datasets" --lift "$lift" --hub "$hub"
```

The expected SHA-256 for `sources.json` is `23fb55d5a9957fa2b9d6e320d01f78f02008948218785faa71fda45bfb3fee32`. For an independent cache check use the verifier at the pinned Publicus revision. Its SHA-256 is `c74264721dd46b4db632a81a18ece81c762cccfc29b136083211a14a77023c42` and its index SHA-256 is `b6af1759a66ff82b6fd486320d4b225ed8947b0e2d2c3b8da3d50018c4bf4421`.
