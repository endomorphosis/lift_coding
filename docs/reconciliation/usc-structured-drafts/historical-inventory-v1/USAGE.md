# Historical U.S. Code sections, spans and entities

This release mirrors 282 files from [the original GitHub tree](https://github.com/endomorphosis/ipfs_datasets_py/tree/b81c99e7c6b86450b18a87a2afbfb5ba269972a8/docs/implementation/reports/evidence/legal_ir_autoencoder). The files came from anonymous downloads pinned to that revision. Their original paths, SHA-256 hashes, Git blob IDs and lengths are in `row-index.json`. Each of the three outer archives contains 94 files. The inner files retain their original bytes, including the earlier JSON format for two groups. The input files total 162,126,555 bytes before outer packaging.

## Interpreting the rows

The 94 task receipts in the [GitHub draft history](https://github.com/endomorphosis/lift_coding/tree/5d084fd62c77d153392092918c22a2afd72e72ec/docs/reconciliation/usc-structured-drafts/structural-history-v1) and [Hugging Face draft history](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/11f45a9f45c1d80de477253656152bf5c53a84fe/experiments/20261226-usc-constitution-structured-history-v1) point to these files. Both histories identify the earlier [source revision](https://huggingface.co/datasets/justicedao/ipfs_uscode/tree/5016b86a273ce5e4ffd066c5ae9f5fe494dd417e). This snapshot preserves historical input data for U.S. Code drafts. It does not certify any legal interpretation or establish current statutory coverage.

| Observation | Count |
| --- | ---: |
| Original section rows | 60,077 |
| Spans paired with entities | 60,068 |
| Full-text spans | 59,940 |
| Spans limited to the first 1,800 characters | 128 |
| Abstentions for missing source plaintext | 9 |

The 179 records in `LIRAE-USC-T05-P02` lack a source row index. They include the 128 truncated spans. Each span retains the digest of its section’s full text. The verifier checks text and identifiers using the recorded format for each group. The nine records in `LIRAE-USC-TNA` have no span or entity. Every recorded admission and formalization flag is false.

## Offline verification

First compare the local `verify_rows.py` SHA-256 to `458315a6b790f9d59f49aef146e44409ff7e0eea6551da98b79f168eed51a290`. Keep it alongside `row-index.json`.

For Hugging Face downloads put `sections.zip`, `spans.zip` and `entities.zip` in the same directory. The script reads them in memory without extracting files.

```sh
python3 -I -B verify_rows.py cc0675f701ce850b42b2ae1adaa0e8cbf22f052f7d818a22fb5614f1897c635e
```

For a Git copy, use the root of an ipfs_datasets_py checkout containing the original files from `b81c99e7c6b86450b18a87a2afbfb5ba269972a8`. Path matching checks the bytes, so a sparse checkout containing just the recorded directories is enough.

```sh
python3 -I -B verify_rows.py cc0675f701ce850b42b2ae1adaa0e8cbf22f052f7d818a22fb5614f1897c635e --checkout path/to/ipfs_datasets_py
```

Both routes use the same index and checks. They require only the Python standard library. Verification is local and checks the inventory data only.
