# Verify the consolidated releases

Use the [public catalog](autoformalization-catalog.md) for a single release. Use this bundle to check the relationships among 14 specific archives and the Lean source they depend on. Start in a trusted Lift checkout with Python 3.11 or newer on Linux. Credentials, a GPU and a running scheduler are unnecessary.

## Recover and verify

```sh
python3 -BIS scripts/autoformalization_bundle.py
python3 -BIS scripts/autoformalization_bundle.py ./recovered --fetch --out ./download.json
python3 -BIS scripts/autoformalization_bundle.py ./recovered --out ./offline.json
```

The first command checks the selection, public receipt identities and source inventory fingerprints. It prints immutable links and sizes without contacting the Hub. Its `files_checked` field is false. The second command fetches missing files and checks all payloads and joins. The third requires every file to be present and runs offline. Report files must be new. Use a private destination on persistent storage.

A fresh recovery needs **1,721 distinct downloads totaling 309,355,819 bytes**. Reusing matching content avoids another 3,594 transfers totaling 268,405,121 bytes. Keep at least 578 MB plus filesystem and temporary space free for the **5,315 independent files**. Each copy is verified against its own receipt by length, SHA-256 and Git blob ID. This checks byte identity at each destination. It makes no availability claim about every duplicate URL.

Rerun with `--fetch` to resume from verified files. Existing corrupt or redirected files and unlisted files inside the selected release folders stop recovery. Preserve a suspect directory and use a fresh one for a clean check. The command never removes source files or modifies a checkpoint. It reads compressed data within a size limit and treats archived programs as data.

## Compare a Lean checkout

```sh
python3 -BIS scripts/autoformalization_bundle.py ./recovered \
  --lean-source ./external/ipfs_datasets/ipfs_datasets_py/logic/autoformal/lean
```

The package argument is optional. It also works without a recovery directory. The checker identifies one of six exact versions from `lakefile.toml` and verifies the canonical file set including the toolchain, tests and tools. Extra files outside that set do not count. An unknown or mixed version fails. Use a separate source checkout at the datasets commit printed in `source_releases` if your current submodule has moved on.

| IPFSLogic | Source files | Role |
| --- | ---: | --- |
| 0.20 | 382 | First selected native proof cache, anchored to the 0.19 index |
| 0.21 | 398 | Previous index and source lineage |
| 0.22 | 411 | Signed Constitution examples |
| 0.23 | 437 | Previous index and source lineage |
| 0.24 | 456 | Last selected native proof cache |
| 0.25 | 487 | Git source update with the full transcription witness |

The [source manifest](autoformalization-lean-sources.json) records the Lift, hallucinate_app and ipfs_datasets_py commits. The 0.20–0.24 inventories derive from the catalog. The [0.25 source](https://github.com/endomorphosis/ipfs_datasets_py/commit/ce17134ded7aa586fe4383cbd18dcae77f1d9430) adds 31 files and changes three. It has a separate inventory derived from the published Git tree. With that checkout the checker reconstructs the ordered paragraph tape from the 139 Lean literals and matches its digest to the proof inputs. The 0.25 comparison adds no proof-cache or model release to the selected archives.

## What the reports establish

The [selection](autoformalization-bundle.json) pins each receipt, revision and archive index. The 0.19 predecessor is an index anchor only. The library report separates the archived theorem inventory and recorded local test counts from any new execution. The 0.24 inventory has 291 modules and 3,163 theorem names across 40 scoped profiles. Full logic parity remains open.

| Selected archives | Verified relationships | Scope |
| --- | --- | --- |
| Five IPFSLogic archives | Compiler identity, source fingerprints and predecessor index copies | Historical release lineage |
| Clause tape, templates, definition sites and references | 80 view shards, physical addresses, partition totals and saved parent indexes | Structural and lexical observations |
| Training integrity V20 and grammar V20–V22 | Panel hashes, train-only allocation, plans, programs, numeric receipts and all 81 weight files | Historical GPU studies |
| Constitution proof paths, policy and readout | Paragraphs, proposed readings, shared components, nine signed panels, 10,948 certificate rows and 36 weight files | Previously inspected examples with synthetic cases |

The GraphRAG edition is `justicedao/ipfs_uscode@91ca1838853ac82d7a12dd4ab47d9686f47667f9` at `us/pl/119/102`. The structural archives cover 62,931 physical records and 541,565 views. They record 33,678 candidate definition readings and 157,328 lexical links at 113,545 locations, including 26,590 with competing readings. The bundle reconciles archived addresses and totals. [Replay the source and account for gaps](autoformalization-coverage.md) to reconstruct the original view tapes, definition candidates and lexical links from the wording archive. Both commands can share the same recovery directory.

| Partition | Physical records | Views |
| --- | ---: | ---: |
| Train | 50,406 | 432,956 |
| Validation | 6,240 | 51,960 |
| Holdout | 3,092 | 27,774 |
| Canary | 3,193 | 28,875 |

Keep the all-partition structural data separate from model inputs. The V20 study reports 7,536 fit and 975 development examples within Train, 916 challenge examples, 205 duplicates and 2,566 exclusions. The checker joins fit and development hashes, checks separation and reproduces the recorded V22 scaling threshold from V21 fit misses. It distinguishes 54 optimizer snapshots from 27 edited copies. Training qualification remains false. The original grammar source differs from 0.24 in `Surface.lean` and `Topic.lean`. The definition-reference archive contains six modules absent from 0.24. Substituting a newer source version changes those dependencies.

The Constitution check accounts for all 42,669 projected bytes in 35 divisions, 139 paragraphs, 251 intervals and 410 **proposed** readings. It keeps paragraphs sharing wording or targets in the same partition. The 206 fit and 45 internal lessons have 8,573 and 2,375 synthetic certificate rows respectively. The 18 optimizer snapshots and 18 edited policy copies remain distinct. These are historical, previously inspected inputs.

A successful report establishes consistency of the recovered records. The command does not rerun Lean, deserialize tensors, execute training, score held-out data, approve a legal interpretation or establish that every statute is formalized. Keep the [earlier cohort](autoformalization-cohort.md) and [conjunction experiment](autoformalization-experiment.md) with their original decoder plans and negative results. Restore the [private version history](autoformalization-versions.md) separately for local jobs and agent lineage.
