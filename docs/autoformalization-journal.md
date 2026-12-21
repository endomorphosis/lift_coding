# Recover the version registry from a compact journal

The [version registry](autoformalization-versions.md) connects each proof cache, dataset release, checkpoint and local result to its exact inputs. A compact journal preserves that history even when another agent advances a name during export. It records each committed change once. The full backup and restore commands for the original format still work.

**Keep journals private.** They contain paths, agent labels, timestamps and references. They do not include source checkouts, data, proof objects, weights, credentials or process state. Copy each segment to durable storage outside the machine. Retain its SHA-256 digest and the final snapshot identifier independently of those files. A digest from an untrusted bundle cannot establish its origin.

## Take a full snapshot

Use Python 3.11 or later on Linux. Choose a new file outside the live store. The directory must already exist.

```sh
mkdir -m 700 history
python3 -BIS scripts/autoformalization_journal.py export history/first.json
```

The command prints a JSON receipt with the snapshot ID, SHA-256 digest, byte count, history length and number of names. The default store is shared with the registry CLI. Supply `--store /path/to/store` to select a different one. To reproduce a particular export include `--at SNAPSHOT_ID`.

## Save changes from several agents

After additional work, request changes since the last saved snapshot. Replace the uppercase placeholders with the values recorded by the publisher. The base is exclusive. The new tip is inclusive.

```sh
python3 -BIS scripts/autoformalization_journal.py export history/next.json --after FIRST_SNAPSHOT
```

The old snapshot must be an ancestor of the selected tip. The command refuses an empty range, a damaged record or a preexisting output file. Concurrent changes remain available for the next segment. Backups do not take the registry writer lock. Agents should still publish using tickets with explicit inputs and outputs.

## Verify before restoring

Supply one full segment followed by every increment in order. For a full segment alone, omit the second `--segment` and use the first snapshot ID as the expected tip.

```sh
python3 -BIS scripts/autoformalization_journal.py verify \
  --segment history/first.json FIRST_SHA256 \
  --segment history/next.json NEXT_SHA256 --expect FINAL_SNAPSHOT

python3 -BIS scripts/autoformalization_journal.py restore --store recovered \
  --segment history/first.json FIRST_SHA256 \
  --segment history/next.json NEXT_SHA256 --expect FINAL_SNAPSHOT

python3 -BIS scripts/autoformalization_versions.py --store recovered list uscode/
```

Verification reconstructs every version and snapshot hash without reading the original artifacts. A multi-output change uses one common set of input versions from just before that commit. Each record retains its own previous version. Reassembling the complete head map at each step detects dropped writes, lost inputs, reordering and edits to older history. The independently retained final ID also detects a missing suffix.

Restore verifies the entire chain first, then recreates the immutable objects in an unused registry. It publishes the current pointer only at the end. If interrupted before that point, run the same restore again. Existing objects must match exactly. A registry with a current pointer stays untouched. Leave enough disk space for the ordinary uncompressed v1 registry, which stores a full map per snapshot.

Metadata recovery does not validate the contents of a missing artifact or authorize a job. Verify the separately retained source, proof and training payloads against their recorded identities. Use a fresh name when a locator has changed. A local proof receipt and a match against a restored checkpoint cannot establish the legal meaning of a rule.
