# Recover a proof cache or model checkpoint

Start from a trusted Git checkout of this repository. The Python 3 commands below use the standard library on Linux. They need neither a running scheduler nor credentials. Use a private destination on a persistent disk so another agent cannot change its directories during a download.

The [coverage replay](autoformalization-coverage.md) reconstructs U.S. Code passage boundaries. The [occurrence replay](autoformalization-occurrences.md) traces the same passages to candidate House XML sections. For IPFSLogic 0.24–0.26, saved Lean runs, the compact Constitution checkpoints and definition and stopping studies, see [the 18 related releases](autoformalization-exchange.md). The [earlier 14-release bundle](autoformalization-bundle.md) retains its original selection. Preview all four selections offline.

```sh
python3 -BIS scripts/autoformalization_exchange.py
python3 -BIS scripts/autoformalization_bundle.py
python3 -BIS scripts/autoformalization_coverage.py
python3 -BIS scripts/autoformalization_occurrences.py
```

## Find an immutable release

```sh
python3 -BIS scripts/autoformalization_catalog.py list hub/dataset/
python3 -BIS scripts/autoformalization_catalog.py list hub/model/
```

The columns give the registry name, file count, byte count and Hugging Face link at the recorded commit. The catalog in `docs/autoformalization-hub.json` records public readbacks from `Publicus/autoformalization-artifacts` and `Publicus/legal-ir-autoencoder`. It omits credentials, local paths and releases without public byte verification. The JSON and its companion digest travel together. Your trusted checkout or a separately trusted digest provides the reference for verification.

## Current pinned recovery snapshot

Snapshot `c1de3b13abf5f62d1666b2bc57147c9e9f0c7ca28f1f67e26dd7c789a881a29c` contains **381 releases** across 268 datasets and 113 model archives. Its 34,966 physical file records total 11,505,256,560 bytes across revisions. The catalog SHA-256 is `b2b3e720ae0aab71e09d3e803ba3c03e4243b63b028172ce1ac9d49310dccd13`.

All 336 previous entries are unchanged. The 45 additions include IPFSLogic 0.27–0.30, historical U.S. Code and Constitution drafts, and checkpoint studies. A fresh, anonymous recovery of these additions verified 6,337 files totaling 1,751,263,348 bytes. Downloading 2,714 distinct files and reusing matching bytes for the remaining 3,623 saved 295,718,585 bytes of transfer. File counts refer to archive paths. Members inside a ZIP count separately when unpacked.

| Selected release at this cutoff | Files | Bytes | Scope |
| --- | ---: | ---: | --- |
| [IPFSLogic 0.30](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/f3c21522bfb1df7416dbafe3202f29abad4634f5/experiments/20261226-ipfs-uscode-logic-library-v30) | 912 | 85,344,651 | [Lean sources](https://github.com/endomorphosis/ipfs_datasets_py/tree/435cc49818f15d372ea8495a0230ad3344462e54/ipfs_datasets_py/logic/autoformal/lean), proof reports and controls |
| [Whole-norm preservation](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/b2d308b5f32714529b711ea109efa48d24d15096/experiments/20261226-native-lean-preservation-whole-norm-870b1a28-v1) | 4 | 41,132,105 | 46 cases and a separate earlier partial run |
| [Pointwise role witnesses](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/413742aa210b1081152b422f3003dfc1f76cb4c0/experiments/20261226-native-lean-pointwise-role-witness-db961b28-v1) | 4 | 28,780,237 | 46 cases and a separate partial run |
| [Reviewed fixture states](https://huggingface.co/Publicus/legal-ir-autoencoder/tree/326e26067795939fe60626a7c827794285c456af/experiments/20261226-legal-ir-reviewed-fixture-states-db961b28-v1) | 1 | 5,316,960 | Historical tests with 69 snapshots and paired fixtures |

To check a specific release locally, select its full name from the list above. For example, this command verifies all 912 files of the 0.30 cache after recovery.

```sh
python3 -BIS scripts/autoformalization_catalog.py fetch hub/dataset/ipfs-uscode-logic-library-v30 ./recovered-files --verify-only
```

A verified archive establishes the identity of the recovered files. It grants no legal approval or training eligibility. Keep the earlier partial runs separate from the completed cases. The two sets of 46 must not be added together as evidence of 92 distinct cases. Private backups and releases after the recorded snapshot are outside this count.

### Previous 336-release snapshot

Snapshot `685740b9bc7d4a332b1f0aec15ca36edc73a84a79ee721ff696a8171f3de08eb` contains **336 releases** across 228 datasets and 108 model archives. The 28,629 physical file records total 9,753,993,212 bytes across revisions. The catalog SHA-256 is `ac26bc144930c2ae106186ed2dc0cb32d359e23728a9deb75bd2840d5a85d1fc`.

All 319 previous entries are unchanged. The 17 additions include 13 new members of the exchange selection and four native diagnostic or proof caches. A fresh anonymous recovery of those 17 and five earlier dependencies checked 3,850 files totaling 460,960,479 bytes. Reuse of 2,215 matching files avoided 187,322,089 bytes of downloads. Two compact model archives each occupy two physical files. Their 138 and 152 restored files count separately in the [exchange checks](autoformalization-exchange.md). This snapshot excludes private restore points and later publications.

### Previous 319-release snapshot

Snapshot `751c1ef9a7621a414b2abf5e495efb5147788ebda7157029831f6fc65390ff3f` contains **319 releases** across 216 datasets and 103 model archives. The 25,962 member records total 9,398,816,470 bytes across revisions. The catalog SHA-256 is `1f25e72e8761d0b663d4e72ed760fa2f646268bef0d01c131e6835850d06477b`.

All 254 previous entries are unchanged. The additional 65 include the [definition references](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/442e05b8b5801d09fca12f41e95a5a3dbbd200e7/experiments/20261226-ipfs-uscode-definition-references-v1) and 64 previously published archives. Fresh anonymous readback verified every one of the 1,578 files in those 64 archives by size, SHA-256 and Git blob identity. The 453 files in the definition archive matched its separate public readback. Two independent empty stores each restored all 319 receipts, added zero on a second pass and reopened the exact receipt bytes. The scope is limited to the recorded public revisions. Private restore points and later releases are outside this snapshot.

The two native Lean v13 caches have separate scopes. Use their full names with `fetch` to keep their source and evaluation boundaries intact.

- [Kernel cache](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/0088eed2e0a67ccb23829b2ec4c75b68de3b6ac2/experiments/20261225-native-lean-v13-kernel-cache-49af6a4d-v1) has 12 files under `hub/dataset/archive-20261225-native-lean-v13-kernel-cache-49af6a4d-v1-0088eed2e0`.
- [Translation cache](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/0ad05c868915b609acb798b620fc701b210b70c3/experiments/20261226-native-lean-v13-translation-cache-6dc3e832-v1) has 6 files under `hub/dataset/archive-20261226-native-lean-v13-translation-cache-6dc3e832-v1-0ad05c8689`.

### Previous 254-release snapshot

Registry snapshot `692c2f49805b3ad697dd0168be24f9d2f5c80af638058d472ceefbf4fae04443` contains **162 dataset releases and 92 model releases**. Its 23,931 member records total 9,061,314,704 bytes across immutable revisions. Repeated paths across releases are not unique corpus or proof counts. The catalog SHA-256 is `3218426fa94c4b96003e7c5499452c6d0958387c1d3a8f6297ab98df0f6fec1f`.

All 176 entries in the preceding public catalog are unchanged; this snapshot adds 78 releases. Every catalog entry reconstructs its original anonymous byte-readback receipt exactly. Independent cold recovery restored all 254 receipts and reopened their exact bytes; a second restore changed neither the registry pointer nor its files.

The selected payload recovery for this refresh covers these four immutable archives (1,720 files, 212,342,958 bytes). Interrupted downloads are retained and resumed only after rechecking existing bytes; the completed recovery is checked again offline. The other payloads were not downloaded again for this refresh; their original readback receipts remain pinned.

- [V20 source roles and grouped split](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/ba033d2799fc93a65c1d1618276fbec51611ce31/experiments/20261221-ipfs-uscode-training-integrity-v20) (`hub/dataset/ipfs-uscode-training-integrity-v20`).
- [V20–V22 GPU grammar-routing checkpoints](https://huggingface.co/Publicus/legal-ir-autoencoder/tree/1f11075d5ea6ecddb395554a6043cd563b4fee2b/experiments/20261221-ipfs-uscode-grammar-gb10-v20-v22) (`hub/model/ipfs-uscode-grammar-gb10-v20-v22`).
- [IPFSLogic 0.20 source and recorded checks](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/0161098aa5831c163a5a9d2f107429271a494a1f/experiments/20261222-ipfs-uscode-logic-library-v20) (`hub/dataset/ipfs-uscode-logic-library-v20`).
- [IPFSLogic 0.24 source and recorded checks](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/74fde38342fa64793bf55236f5e4c67d59d55d8b/experiments/20261223-ipfs-uscode-logic-library-v24) (`hub/dataset/ipfs-uscode-logic-library-v24`).

Recovery checks file identity. It does not rerun Lean, execute recovered code, load a checkpoint, train a model or score the sealed reserve. V20 records actual GPU fitting while retaining `training_qualified=false`. Its grammar routing and literal reconstruction are not legal interpretation or general Lean generation. IPFSLogic 0.24 records forty narrow profiles; catalog membership does not establish full logic parity, statutory coverage or legal admission. Preserve the separate decoder plans, checkpoint parents, source roles and review gaps. Later publications need a later catalog snapshot.

### Earlier recovery snapshot

The 20 December 2026 snapshot contains 110 dataset releases and 66 model releases. Its 5,274 member records total 6,803,582,575 bytes across revisions. Paths can repeat across releases. The previous 5,167 records remain unchanged. The three new releases add 107 files with anonymous readback. The catalog SHA-256 is `2f3b749cf10562845f6a509582e9414c42b1b6c11515991f0dc18ba27236ffe5`.

Use [the proof and checkpoint checker](autoformalization-experiment.md) to recover the nine matched conjunction decoders, both restart epochs and their training and development proof caches. These are experimental checkpoints. The polarity control failed.

Use [the U.S. Code cohort checker](autoformalization-cohort.md) to recover the nine related releases for the paired decoder studies. It refuses historical split-v9 checkpoints for that selection.

## Restore offline and fetch only what you need

```sh
python3 -BIS scripts/autoformalization_catalog.py restore --store ./recovered
python3 -BIS scripts/autoformalization_versions.py --store ./recovered list hub/
python3 -BIS scripts/autoformalization_catalog.py fetch hub/dataset/ipfs-uscode-training-cache-map-v10 ./recovered-files
python3 -BIS scripts/autoformalization_catalog.py fetch hub/dataset/ipfs-uscode-training-cache-map-v10 ./recovered-files --verify-only
```

Restore recreates the public receipts byte for byte and registers missing names together in a local store. It leaves identical names in place and refuses conflicts. The catalog preserves the original snapshot and record IDs for comparison. A recovered store has its own history because the receipt paths have changed. Recover the private [version registry backup](autoformalization-versions.md) separately for agent history, recipe inputs and unpublished work.

Fetch reads only the listed files at a specific commit. It checks the byte count, SHA-256 and Git blob ID for each member, including existing files. It saves verified files under `DIRECTORY/KIND/Publicus/REPOSITORY/COMMIT/` using their repository paths. Rerun after an interrupted download to reuse verified files. If an existing file fails verification, keep that copy for investigation and recover into a new directory. The last command works offline and fails if any member is missing. These commands never load a checkpoint or execute a downloaded program.

The [v10 training map](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/ef042279e26f82f4fd8ce1778c888df8850d3490/experiments/20261220-ipfs-uscode-training-cache-map-v10) separates 1,102 fit, 192 development and 170 reserve positions within TRAIN. Another 1,812 positions remain on hold. Versions before the outer XML section check remain available for historical reproduction. Recovery verifies file identity. Legal interpretation, proof obligations and model quality need separate evidence.

## Record a new public snapshot

```sh
python3 -BIS scripts/autoformalization_catalog.py pack --repo Publicus/autoformalization-artifacts --repo Publicus/legal-ir-autoencoder --out ./next.json
```

Pack reads registered public receipts under `hub/`, checks them locally and prints the new catalog digest. Add `--at SNAPSHOT` to reproduce a particular version. Use a fresh output path. Before publishing a replacement, review the exact changes and independently verify the immutable downloads. Pack itself makes no network requests.

For another catalog, place `--catalog ./next.json --sha256 EXPECTED_DIGEST` before `list`, `restore` or `fetch`. Compare against a digest you received through a trusted channel. Commit the reviewed JSON and matching SHA-256 together. Keep older commits reachable so parallel workers can finish against the versions they pinned.
