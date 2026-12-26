# U.S. Code entity index and citation intake drafts

This directory and [Publicus](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/9217a412852144414751f78d081bd57232e1bed0/experiments/20261226-ipfs-uscode-entity-intake-drafts-v1) carry identical copies of the [index](archive/index.json) and [payload](archive/payload.zip). The [readback](hub-readback.json) records the anonymous check. The archive contains 105 records in 101 distinct bodies, including both physical versions of the entity index, the eight-row paired sample, census drafts, a failed qualification, a successful closeout, supervisor evidence and new comparisons.

**Keep flat-index edges out of the primary graph.** The two files agree across 12 fields and 1,960,876 ordered rows. All 1,722,395 edge records have empty endpoints. The 38,092 citation edges exclude two relation declarations. All 119,134 nodes without IDs match the ordered primary node triples. This gives a reproducible comparison, with no authenticated producer crosswalk or recovered edge identities. The [citation intake correction](https://github.com/endomorphosis/ipfs_datasets_py/commit/40ac0fd7b31adc83bb4a72eb18833889aa815e1b) refused those inputs and preserved prior context. The separate [primary graph](../primary-graph-v1/) yielded 39 citations, including 13 unresolved.

The census retains 16 row references with 150 occurrence candidates across 13 span CIDs. No occurrence was selected. Source bindings remain unreviewed, both masks are zero and legal meaning is unverified. See [the subsequent span work](../span-graph-v1/) and [the alignment correction](../span-reconstruction-v1/). Counts across these collections can overlap.

## Restore

From the Lift repository root, use a private, unused destination for each output. Check and inspect the reader before running it.

```sh
archive=docs/reconciliation/usc-structured-drafts/entity-intake-v1/archive
index_sha=97911e11ffde2e8bd000721f12e4ff786112615bdd88a4808945ffa03e87f2ec
payload_sha=c9e13eaec5619b75dac57b76ccf8f1d4438461c9e10044bbb9c994962072a1b2
python3 -BIS scripts/autoformalization_lossless.py "$archive" "$index_sha" "$payload_sha" --restore "$bundle"
printf '%s  %s\n' '9565ec62eccfe8892967ba793b342825c0607ec093ba5bcdfa2ec8f6a34ca827' "$bundle/verify.py.txt" | sha256sum -c -
python3 -BIS "$bundle/verify.py.txt" "$bundle" --index-sha256 "$index_sha" --templates "$inspection"
```

The standard-library reader verifies all stored bodies, 40 original file digests and the correspondence checks. The remaining 65 original digests require reversible host or test text substitutions. All 105 passed private byte comparison against retained files and Git objects. No original terminal receipts were recovered for S3 through S5. Refer to `USAGE.md` inside the decoded archive for private recovery, the optional PyArrow comparison, and verification against the pinned primary archive. No proof, training or review authority is conveyed.
