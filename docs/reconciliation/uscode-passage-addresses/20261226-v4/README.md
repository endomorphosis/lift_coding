# Passage occurrence proofs and draft sources

The [archive](archive/) matches the [four Publicus files](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/5612cab39133573f93de6f483ed7724623374f39/experiments/20261226-ipfs-uscode-passage-occurrence-drafts-v1) byte for byte. The 12 historical Lean variants and 62 files from [IPFSLogic 0.33.0](https://github.com/endomorphosis/ipfs_datasets_py/tree/087809191994dd90d5fc304330c44d583c44ed19/ipfs_datasets_py/logic/autoformal/lean) restore 557 source placements. Six development builds failed, one did not start and two completed. Each outcome is recorded separately. The [earlier supplement](../20261226-v3/) contains the corresponding ledger readers.

The numerical replay reproduced all 13 input and inverse files across six batches. It preserves 543,189 candidate links for 541,565 views, including 2,221 links for 597 ambiguous views. A candidate location does not prove original text identity, statutory coverage or legal meaning. The exercise includes all partitions for accounting only. It grants no authority to train or evaluate a model.

## Verify from a trusted checkout

Run these commands here. The verifier reads the archive without running its contents. See [usage](archive/USAGE.md) for restoring the drafts and replaying the address checks.

    printf '%s  %s\n' 91132ec47be0f5cdaf0b2029dfaa67f0f18b3ed21169e31bec528a1fb85be2d8 archive/verify.py.txt | sha256sum -c - &&
    python3 -BIS archive/verify.py.txt archive b212065ab6d20ae03ece2b5a13d948c7e9f70caff63016ba1e5976cb5d70af41

| File | Bytes | SHA-256 |
| --- | ---: | --- |
| [USAGE.md](archive/USAGE.md) | 3639 | c42f507a8bc5b7103844dfed2c115433004fb95d9a63937d2531e6ad75802ca1 |
| [index.json](archive/index.json) | 8058 | b212065ab6d20ae03ece2b5a13d948c7e9f70caff63016ba1e5976cb5d70af41 |
| [payload.zip](archive/payload.zip) | 378701 | a0b1ee447d13d2c626fc30d861c7ea5ecc7bc104ee3446f581aa76a4a58649e1 |
| [verify.py.txt](archive/verify.py.txt) | 11625 | 91132ec47be0f5cdaf0b2029dfaa67f0f18b3ed21169e31bec528a1fb85be2d8 |
