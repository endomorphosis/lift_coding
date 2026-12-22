# Keep older version indexes small

Each completed agent job updates a few names in a shared snapshot. At scale the copies of unrelated names cost more than the job records themselves. The optional storage command keeps every 32nd snapshot in full. For the intervening snapshots it stores just the changes since the preceding anchor when that takes less space. A lookup needs at most one delta and one anchor. The reader reconstructs canonical v1 bytes and checks the original snapshot digest. The current pointer, all record objects, tickets, model files, proofs and their IDs remain unchanged.

## Choose a closed prefix

First update every reader that might read an old snapshot. Use the version of `scripts/autoformalization_versions.py` shipped alongside `scripts/autoformalization_storage.py`. A checkout with just the older v1 reader still reads a full current snapshot but cannot use archived tickets or historical lookups. Upgrade the client or expand the prefix if needed.

Save a [verified journal](autoformalization-journal.md) outside the registry and keep an independent copy with its checksums. Choose a verified snapshot that has a later committed successor. For a journal with a full segment and one increment the invocation is as follows. Replace each variable with the corresponding value from your journal receipts and local registry.

```sh
python3 -BIS scripts/autoformalization_storage.py inspect \
  --store "$STORE" --through "$HISTORICAL_SNAPSHOT" \
  --segment "$BASE_FILE" "$BASE_SHA256" --segment "$INCREMENT" "$INCREMENT_SHA256"
```

Supply every segment through that snapshot, in order. Inspection checks the complete journal chain, the presence of the same ancestor in the live store, all referenced record bytes and each historical snapshot. It reports the number of candidates and logical byte totals. It creates only the local maintenance lock. No artifact paths are opened. Filesystem overhead and retained anchors mean that disk use will differ from the reported totals.

## Pack and recover

With the same arguments use `compact` in place of `inspect`. The operation serializes maintenance while agents can publish newer snapshots. The reader checks the durable delta against the anchor, reconstitutes the exact original bytes and checks the live original before retiring that one redundant file. After interruption retry the same invocation. A full file left beside a delta always wins and a damaged full file causes an error.

Use `expand` to restore ordinary v1 snapshot files. Ensure sufficient free space for the original bytes. Expansion retains the small deltas for readers that already started a lookup. Run `inspect` again to check the prefix. If any file differs, stop and investigate. Use the independent journal restore command with a fresh destination to recover a complete v1 copy, including the later segments needed for the chosen recovery point.

Metadata cannot restore a checkpoint, source blob or proof cache by itself. Retain the corresponding revision and payload backups separately. Registry data and journals contain private machine paths and should stay local.
