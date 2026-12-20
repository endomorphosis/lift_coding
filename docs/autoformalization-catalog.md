# Recover a proof cache or model checkpoint

Start from a trusted Git checkout of this repository. The Python 3 commands below use the standard library on Linux. They need neither a running scheduler nor credentials. Use a private destination on a persistent disk so another agent cannot change its directories during a download.

## Find an immutable release

```sh
python3 -BIS scripts/autoformalization_catalog.py list hub/dataset/
python3 -BIS scripts/autoformalization_catalog.py list hub/model/
```

The columns give the registry name, file count, byte count and Hugging Face link at the recorded commit. The catalog in `docs/autoformalization-hub.json` records public readbacks from `Publicus/autoformalization-artifacts` and `Publicus/legal-ir-autoencoder`. It omits credentials, local paths and releases without public byte verification. The JSON and its companion digest travel together. Your trusted checkout or a separately trusted digest provides the reference for verification.

The 20 December 2026 recovery snapshot has 106 dataset releases and 61 model releases. The 5,022 member records total 6,630,216,046 bytes across revisions. Some paths appear again in another release. A fresh anonymous download check verified all 5,005 earlier records and all 17 v9 records. The catalog SHA-256 for this snapshot is `480613b2dbc6a15c3ad167b65ca4dc8be73f942dc22138b751d6a2ecc3df14dc`.

## Restore offline and fetch only what you need

```sh
python3 -BIS scripts/autoformalization_catalog.py restore --store ./recovered
python3 -BIS scripts/autoformalization_versions.py --store ./recovered list hub/
python3 -BIS scripts/autoformalization_catalog.py fetch hub/dataset/ipfs-uscode-training-cache-map-v9 ./recovered-files
python3 -BIS scripts/autoformalization_catalog.py fetch hub/dataset/ipfs-uscode-training-cache-map-v9 ./recovered-files --verify-only
```

Restore recreates the public receipts byte for byte and registers missing names together in a local store. It leaves identical names in place and refuses conflicts. The catalog preserves the original snapshot and record IDs for comparison. A recovered store has its own history because the receipt paths have changed. Recover the private [version registry backup](autoformalization-versions.md) separately for agent history, recipe inputs and unpublished work.

Fetch reads only the listed files at a specific commit. It checks the byte count, SHA-256 and Git blob ID for each member, including existing files. It saves verified files under `DIRECTORY/KIND/Publicus/REPOSITORY/COMMIT/` using their repository paths. Rerun after an interrupted download to reuse verified files. If an existing file fails verification, keep that copy for investigation and recover into a new directory. The last command works offline and fails if any member is missing. These commands never load a checkpoint or execute a downloaded program.

The [v9 training map](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/2b861eb69ccf2ed84d475e1776dc2099e2d35ea8/experiments/20261220-ipfs-uscode-training-cache-map-v9) separates 1,130 fit, 196 development and 174 reserve positions within the training partition of two earlier experiments. Another 1,776 positions from those experiments are on hold. Preserve the recorded split when comparing jobs. Earlier scores belong to their original splits. Recovery verifies file identity. Legal interpretation, proof obligations and model quality need separate evidence.

## Record a new public snapshot

```sh
python3 -BIS scripts/autoformalization_catalog.py pack --repo Publicus/autoformalization-artifacts --repo Publicus/legal-ir-autoencoder --out ./next.json
```

Pack reads registered public receipts under `hub/`, checks them locally and prints the new catalog digest. Add `--at SNAPSHOT` to reproduce a particular version. Use a fresh output path. Before publishing a replacement, review the exact changes and independently verify the immutable downloads. Pack itself makes no network requests.

For another catalog, place `--catalog ./next.json --sha256 EXPECTED_DIGEST` before `list`, `restore` or `fetch`. Compare against a digest you received through a trusted channel. Commit the reviewed JSON and matching SHA-256 together. Keep older commits reachable so parallel workers can finish against the versions they pinned.
