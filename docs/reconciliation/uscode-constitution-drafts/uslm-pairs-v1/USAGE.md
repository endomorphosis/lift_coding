# U.S. Code draft pairs from USLM 119-102

Use this archive to reconstruct the exact input, prediction, and comparison files that accompanied earlier U.S. Code experiments. The files include competing interpretations, rejected readings, synthetic examples, and retained splits. They provide historical evidence only. This archive grants no training permission, proof credit, holdout clearance, or legal approval.

**Watch the split labels.** The 1,074 rows of `datasets/finite/v1/pairs/development.jsonl` carry `train` in both the original table and the corresponding published program records. This filename does not establish an independent evaluation split. The 4,465 rows of the neighboring `train.jsonl` also carry `train`. All labels and bytes are unchanged.

## Inspect an example offline

Keep the files in this directory together. Python 3.10 or newer with the standard library is sufficient. The reader verifies the index and the requested content before printing it. It never executes Lean, contacts a service, or extracts files into a checkout.

```sh
sha256sum -c SHA256SUMS
python3 -IB read_pairs.py verify
python3 -IB read_pairs.py list
python3 -IB read_pairs.py row datasets/finite/v1/pairs/development.jsonl 1
```

To restore the complete original file into a new location, use `show` and redirect it to a new filename.

```sh
set -C
python3 -IB read_pairs.py show datasets/finite/v1/pairs/development.jsonl > finite-development.jsonl
sha256sum finite-development.jsonl
```

The expected digest is `3dda9aebf1efeecc3a3cf0a5935437ec39d4e3ef8ed5569d5e705dbe375f6be4`. Row numbers start at one.

## What the counts mean

| Original repository | Paths | JSONL rows |
| --- | ---: | ---: |
| [Publicus dataset](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/29a98e72af7c904dfc8c3ed72c6e0867b4a894e6/releases/uslm-119-102-files-v1) | 63 | 143,613 |
| [Publicus model repository](https://huggingface.co/Publicus/legal-ir-autoencoder/tree/6f7188ce1de846f7d1d1f6d5af01ccb2377022ee/releases/uslm-119-102-files-v1) | 9 | 61,243 |
| Combined path count | 72 | 204,856 |

The selection includes the original data and metadata files under every `pairs/` directory in these two release snapshots. The model repository contributes data files only. Two effects tables occur in both repositories. The 70 distinct files contain 200,957 row occurrences after removing duplicate files. Examples can still repeat across tables. These numbers count stored rows, with no claim that each describes a different statute.

## Trace the finite terms

Each line after the header of `finite-links.tsv` identifies an original file and row, its corresponding term table digest and row, and the digests of the UTF-8 Lean expression and statutory wording. All 5,539 links were checked against the 58 finite term tables in [the GitHub programs archive](https://github.com/endomorphosis/lift_coding/tree/5d417a2e871eafefb47978972fcbf4c550c8c84d/docs/reconciliation/uscode-constitution-drafts/programs-v1) and its [Hugging Face counterpart](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/29a98e72af7c904dfc8c3ed72c6e0867b4a894e6/experiments/20261226-uscode-constitution-draft-programs-v1). The pair's `source` is an identifier. Its `source_sha256` covers `wording`. Compare `id`, `wording`, `term`, and `split` to the table's `id`, `text`, `lean`, and `split`, respectively. The offline reader checks the local rows and the pinned link table. Independent comparison to the corresponding release requires that release's files.

## File format

`index.json` lists each original path, source revision, original Git or LFS identity, byte count, SHA-256, and fields. The first path segment selects the repository. Append the remaining segments to the recorded source prefix. Each object occupies a single interval in a decompressed XZ block. Read exactly `bytes` bytes at the zero-based `offset` and compare both SHA-256 and the Git blob ID. Block digests cover both compressed and uncompressed data. The blocks contain the original file bytes, with no directory entries to execute or extract.
