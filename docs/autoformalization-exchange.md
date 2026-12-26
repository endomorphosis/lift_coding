# Recover the IPFSLogic 0.24–0.26 releases and related studies

Use the [18-release selection](autoformalization-exchange.json) to check recorded Lean builds and trace model checkpoints to their training inputs, comparison groups and parent releases. The [offline report](autoformalization-exchange-report.json) gives immutable links, file counts, evidence and limitations for each study. It records **zero legal approvals**. A successful run verifies the saved evidence. It neither executes proof archives nor loads weights.

For the full U.S. Code denominator, start with the [source coverage replay](autoformalization-coverage.md). The [earlier bundle](autoformalization-bundle.md) retains the clause and definition archives, V20–V22 study and the preceding Constitution policy. The [public catalog](autoformalization-catalog.md) lists the other releases.

## Reproduce the report

Use a trusted checkout on Linux with Python 3.11 or newer. Run these commands from its root. Keep the destination private and use new output paths outside the selected release folders.

```sh
python3 -BIS scripts/autoformalization_exchange.py
python3 -BIS scripts/autoformalization_exchange.py ./recovered --fetch --out ./transfer.json
python3 -BIS scripts/autoformalization_exchange.py ./recovered --out ./offline.json
cmp ./offline.json docs/autoformalization-exchange-report.json
```

The first command checks the pins and recomputes the three Git package trees from catalog identities. Its `files_checked` is false. The second retrieves missing files anonymously and refuses changed or unlisted members. The third reads local files only. Use the same checkout for the comparison, since the report records the catalog snapshot. If interrupted, rerun with `--fetch`.

The 18 releases contain **3,611 physical files** totaling 442,246,000 bytes. A clean recovery needs 1,524 distinct files totaling 267,025,186 bytes. Repeated files receive separate verified copies. The 0.23 predecessor supplies an index pin only. The four additional native caches from this catalog update can be recovered individually.

To compare a local Datasets checkout, pass its root, including the repository's `tests` directory.

```sh
python3 -BIS scripts/autoformalization_exchange.py ./recovered \
  --datasets-source ./ipfs_datasets_py --out ./with-source.json
```

The [Git source manifest](autoformalization-exchange-sources.json) distinguishes the published Lift, hallucinate_app and Datasets commits from the tested Datasets commit. The comparison covers the pinned files. Extra local files receive no credit. The tracked `.gitignore` contributes to each Git tree and is checked separately. The 0.26 stopping fixture lives outside the package and has its own identity. The source comparison adds fields to the report.

## Interpret the evidence

| Release | Package files | Compiled modules | Theorem names | Audit queries | Fixture queries | Recorded local tests |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| [0.24](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/74fde38342fa64793bf55236f5e4c67d59d55d8b/experiments/20261223-ipfs-uscode-logic-library-v24) | 456 | 291 | 3,163 | 6,692 | 1,347 | 1,659 |
| [0.25](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/b6b055af25e61a2efd1e2e38891e672a04002b7b/experiments/20261226-ipfs-uscode-logic-library-v25) | 487 | 318 | 3,365 | 7,073 | 1,377 | 1,660 |
| [0.26](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/fc33bda58588e01b746a31d1d6055dd70b6f21eb/experiments/20261226-ipfs-uscode-logic-library-v26) | 502 | 329 | 3,464 | 7,248 | 1,450 | 1,663 |

The theorem roster is a subset of the audit queries. Counts overlap across versions. The reader reassembles each compiled object from its cache, checks the recorded compile order, compiler identity, process completion, exact inputs and products, and compares each saved axiom response with the declared query. It checks 40 named catalog obligations per version. Full parity across the logic families remains open. The 0.26 archive adds 15 paths and changes six, preserves the 0.25 Constitution tape and includes 24 separate stopping queries.

All three versions reuse the same 122 historical witness jobs across 43 tools. The reader checks the transitive imports against 215 unchanged objects and accounts for 127 products, including ten reconstructed inverse streams. In that earlier ordered-marker study, 14,444 of 16,356 examples reproduced their bytes. The other 1,912 retained explicit refusal markers. This is a separate sample from the 541,565-view corpus replay.

The 0.25 source inventory covers 1,127 Datasets paths and 64 paths in two Lift artifact directories. It separates 485 package Lean files from 700 historical paths pointing to 43 stored objects. Six paths point to two withheld objects. Historical material receives no proof credit. The file inventory does not cover every historical Lift directory.

### Model lineage and gaps

- **Constitution bytes.** The two studies share 139 paragraphs, 251 intervals and 410 proposed readings. Nine training runs resumed from their exact earlier checkpoints. Each round contains 18 checkpoint totals and 4,518 individual judgments. The best simultaneous forward and reverse count rose from 36 to 84 of 206 fit intervals. All checkpoint counts were zero on the 45 previously inspected internal intervals. One failed CUDA probe and one refused evaluation remain visible. An exact byte match does not establish applicability or legal meaning.
- **Definition dispatch.** Only 57 of 7,536 fit views and 17 of 975 development views from V20 TRAIN supplied eligible windows. The fit panel combines the 57 source windows with **116 constructed windows** for a total of 173. The report keeps all remaining views in the denominator. The reader checks 27 base checkpoints, 36 edited copies, 126 score panels and the recorded count of 1,106,784 numerical comparisons. It identifies 97 identical Lean sources and six final-newline variants against 0.26. No new tensor calculations or prediction runs are claimed.
- **Stopping clauses.** Two dataset and model pairs retain the historical donor, six initial arms and sixteen feedback arms. The saved labels include 24 unsupported cases per arm. The reader checks three cache parts and nine feedback checkpoint joins. Of 92 private Lean sources, 91 match 0.26 exactly and the root import file differs. The projected feedback receipts lack complete native lifecycle evidence. Earlier initialization and conditional training remain external references.

The 0.26 definition example uses constructed inputs and simulated decisions. None of these studies authorizes training on validation, holdout or canary records. Passing a formal check establishes only the checked statement under the recorded definitions.

## Recover an individual compact checkpoint archive

Each packed model uses an unchanged `index.json` and a byte-pinned `payload.zip`. The exchange command checks both in memory. For a separate on-disk V2 copy, use the verified recovery directory and the following command.

```sh
python3 -BIS scripts/autoformalization_lossless.py \
  ./recovered/model/Publicus/legal-ir-autoencoder/d09cb2dddb312069562384ac9b523f0da7e02f8f/experiments/20261226-ipfs-uscode-packed-constitution-bytes-gb10-v2 \
  e7f0ecd5743e85e5105a73cc8a4c889f7f2b0d96195de4da1ea3082a795587ae \
  fb9cab0989f8582e53a6f361930e24aed00f56c8c5a7e51b39780427c9b36263 \
  --restore ./constitution-v2
```

Use a new directory under an existing private parent. V1 restores 138 logical files, V2 restores 152. Find each pair's location and index digest under `roles.packed1` or `roles.packed2` in the offline report. The ZIP digests appear under `checks.packed`. Restoration checks the duplicate index, directory framing, member names, storage method, sizes, canonical re-encoding and both stored and expanded identities. It executes no member.

To include the real recovered archives in local tests, run the following from the same checkout.

```sh
AUTOFORMALIZATION_EXCHANGE_ARCHIVES="$PWD/recovered" \
  python3 -BS -m unittest discover -s tests -p 'test_autoformalization_*.py'
```
