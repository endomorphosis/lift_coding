# Recover the passage occurrence drafts

This archive records the Lean sources and numerical checks behind [IPFSLogic 0.33.0](https://github.com/endomorphosis/ipfs_datasets_py/tree/087809191994dd90d5fc304330c44d583c44ed19/ipfs_datasets_py/logic/autoformal/lean). It follows the [earlier ledger readers](https://github.com/endomorphosis/lift_coding/tree/afb13ce47555cc084408525f2d163e0cb84aad91/docs/reconciliation/uscode-passage-addresses/20261226-v3). The nine development versions include six failed builds, one that never started and two that completed their checks. The successful runs recorded 726 and 747 axiom queries. They share declarations, so the counts cannot be added to measure coverage.

## Verify and restore

Download the four archive files together. Use the external index and verifier digests in the GitHub recovery note. Inspect the verifier and confirm its hash before executing it. The following commands use Python 3.12 with its standard library. Choose a new destination inside a trusted private directory.

```sh
umask 077
sha256sum "$archive/verify.py.txt" "$archive/index.json"
python3 -BIS "$archive/verify.py.txt" "$archive" "$pin" --restore snapshot
```

This restores 19 members. They comprise 12 historical Lean source variants, the placement map, four Python files, the input manifest and a numeric report. The verifier reads the contents without executing any of the archived programs. It also reconstructs the compiler input hashes and checks the original run classifications.

For all **557 original Lean file placements**, supply the 0.33.0 Lean root from the Git commit above or the [immutable Publicus library directory](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/777f2606c48dfbb75b4c373cb85eab2539157d3c/experiments/20261226-ipfs-uscode-logic-library-v33). This directory must contain `IPFSLogic`, `Tests` and `Tools`. The verifier reads only the 62 required paths and checks each one. Together with the 12 archived variants these yield 74 distinct sources. Restoring this combination writes 576 files and does not compile them.

```sh
python3 -BIS "$archive/verify.py.txt" "$archive" "$pin" \
  --library "$lean_root" --restore complete
```

## Replay the address check

Use the [pinned replay instructions](https://github.com/endomorphosis/lift_coding/blob/34987aabc7592a0861d9121c1d3b837a781e8373/docs/autoformalization-occurrences.md) to create `audit/views.jsonl.gz` and the three ledgers under `audit/links`. Use the portable coverage stream and the exact catalog at that commit. Keep these inputs local. After reviewing the restored programs, run the following from the private parent directory.

```sh
python3 -BIS snapshot/address/test_addresses.py
python3 -BIS snapshot/address/fixture.py fixture.bin
python3 -BIS snapshot/address/occurrence_wire.py audit/links audit/views.jsonl.gz batches
cmp batches/inputs.json snapshot/address/inputs.json
python3 -BIS snapshot/address/check_addresses.py batches fixture.bin > actual.json
cmp actual.json snapshot/address/observed.json
```

The replay checks the order of the 541,565 views and 543,189 candidate links across 62,931 records and 65,709 section sites. It retains all alternatives for the 597 ambiguous views. The inverse checks numeric addresses. It does not compare original source bytes. The 354,394 unresolved and 72 oversized grammar cases remain visible. No statutory text, model weights or held-out scores are supplied. The counts include all four partitions for structural accounting only. They give no training permission, legal approval, completeness guarantee or evidence about the Constitution.
