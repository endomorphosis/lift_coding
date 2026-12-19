# Track versions across agents

An agent can start with a [handoff recipe](autoformalization-handoff.md) and the [local version registry](autoformalization-versions.md). To review the work, generate a portable snapshot from any checkout with these scripts.

```sh
python3 -BIS scripts/autoformalization_lineage.py --html versions.html
```

Open the new file in a browser. It runs offline. Search by name, agent, commit or digest. Select a version to see the exact inputs it used and the results that used it. Follow **Previous version** to inspect the history of a name. The URL fragment selects a particular record. Keep the report private because it contains project names, identities and relationships. It omits local paths, device and inode numbers, credentials and artifact bodies.

**Latest** means the version recorded at the snapshot time, shared by all workers using that registry. Another publication can advance it. Generate a new file to see the new state. Existing reports are never overwritten.

## Resume without a chat history

1. Use the **Comparison snapshots** section or the JSON output to retain the full snapshot ID when handing work to another agent. The default comparison is against the preceding publication.
2. Pass the earlier ID to `--since` to see what was added or updated across multiple publications. Use `--at` for an exact past view. Both options accept full snapshot IDs. An empty comparison with the same ID is valid. An unrelated or later comparison is refused.
3. Select **Latest with earlier inputs**. This shows direct input pins that differ from the snapshot's current names. A checkpoint may intentionally continue from an earlier checkpoint. Inspect the exact inputs before deciding whether to recompute. An input that returns to its former bytes still has a distinct record of the intervening publications.
4. Before starting a job, prepare a new handoff against the live store. For an artifact check, use `python3 -BIS scripts/autoformalization_versions.py trace NAME --check`. Snapshot reports do not read payloads, fetch remote branches, reserve resources, authorize work or declare a proof valid.

## Read the same comparison in Python

```python
from scripts.autoformalization_lineage import report
from scripts.autoformalization_versions import Versions

result = report(Versions())
print("Snapshot", result["snapshot"])
for name in result["added"] + result["updated"]:
    version = result["heads"][name]
    row = result["records"][version]
    print(name, row["agent"], version, row["earlier_inputs"])
    for child in row["used_by"]:
        print("  used by", result["records"][child]["name"], child)
```

Without `--html` the CLI emits this same JSON. The `before` table maps updated names to their versions at the comparison snapshot. Each record links to its immediate predecessor in `previous`, to its exact input records in `inputs` and to its direct consumers in `used_by`. This includes earlier consumers. Use `heads` to identify current ones.

The report is for inspection. Use the registry's [backup and restore procedure](autoformalization-versions.md#recovery) to preserve the actual version store and maintain separate copies of the artifacts.
