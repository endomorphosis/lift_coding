# Share the versions behind a result

Use this command to package the dependency history of one or more results for another worker. Ask for a name from the [version registry](autoformalization-versions.md). A single read of the registry selects the snapshot for all targets.

```sh
python3 -BIS scripts/autoformalization_provenance.py \
  uscode/classes/exposure/paired-v2/prediction-audit/full/run \
  --out evidence.json --check
```

The command creates a new file and prints its SHA-256. Keep that digest in a separate run receipt. The example name is from the local U.S. Code study. Use `python3 -BIS scripts/autoformalization_versions.py list` to find the names available in your store. Without `--out` the command prints JSON.

- `targets` maps each chosen name to the exact record used at the selected snapshot.
- `records` contains those records and every input reached from them. Follow the IDs in `inputs`. A name may appear at several versions in one graph. Unrelated workers and other versions of a target are omitted.
- `newer_at_snapshot` identifies inputs with newer records at that snapshot. Compare each listed ID with the version used by a particular consumer. Publishing a new version never changes the inputs of an older run.

Use `--at SNAPSHOT` to reproduce a past selection. Use `--require-current` to fail if even one reachable record uses an earlier version. This includes deliberate reuse of a prior generation of the same name. Leave the flag off when describing how a historical model was trained. Use `--check` to recheck available local artifacts, including earlier versions. This checks directory identity and Git ID format only for locators. Offline inspection without this option only reads registry metadata.

## Verify after another worker publishes

```sh
python3 -BIS scripts/autoformalization_provenance.py \
  --verify evidence.json --sha256 DIGEST_FROM_THE_RECEIPT
```

Verification uses the original snapshot and requires the registry or its [restored backup](autoformalization-versions.md#recovery). It checks the file digest and regenerates the exact bytes from committed records. For additional payload checks, add `--check`. The receiving agent can read the JSON without the store. The reduced records alone cannot reconstitute the private registry or authenticate an issuer.

The file omits local paths, device and inode numbers, agent labels and job logs. Review logical names, input relationships and repository IDs before sharing. Publishing evidence and reserving work are separate operations. Use a [worker handoff](autoformalization-handoff.md) to pin inputs and record the previous output versions for a compare-and-swap publication. Multiple agents can prepare the same output, and a conflicting result will require reconciliation.
