# Primary GraphRAG drafts for the U.S. Code

The [October 13 reconstruction method](https://github.com/endomorphosis/ipfs_datasets_py/blob/20bfab819a3c6d4e0f58bea241810446caaab4ab/ipfs_datasets_py/logic/autoformal/legal_primary_graph_reconstruction.py) and the [October 15 export evidence](https://github.com/endomorphosis/ipfs_datasets_py/blob/38b70060af59c95f62299d7052b2e61a1f8b5162/docs/autoencoders/evidence/legal-primary-corpus-export-20261015/validate01/corpus-original-bound-validation.json) describe the two drafts preserved in this pair. The same two files are on [Hugging Face](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/b6c3fe69b8f17ac571d3be55967f56117de13481/experiments/20261226-ipfs-uscode-primary-graph-drafts-v1). [Download verification](hub-readback.json) records the exact revision, paths and hashes.

There are 119,134 nodes and 178,691 edges. All 297,825 original rows matched the candidate, lineage and exported Parquet records. Nodes include 59,520 sections. The graph retains **13 unresolved citations** as explicit placeholders. This check covers transport and structural identity. It establishes no statutory interpretation, legal approval, proof completion or training eligibility.

Both captured repository revisions list the same selected graph files. All 74 matched byte for byte between the independent copies. The release pins remain distinct. The historical snapshot paths were missing, so the check used an isolated copy of the retained content-addressed bodies. The 407 excluded files recorded in October were left out. See the archived `USAGE.md` and `evidence/` for the source comparisons.

## Read a copy

From the repository root, start with an empty private parent. The first two commands below use Python 3.10 or newer and the standard library. Review the extracted reader before invoking it.

```sh
pair=docs/reconciliation/usc-structured-drafts/primary-graph-v1/archive
index=324e85a47e9f61ac9e45e4dc9f4be07dfc64d7b220c025b5ae80db77cf8d64e0
payload=b43ed4df678b9c678f11f92c9b44e7923cfc46d95e3781e2e5669fed0a281fd3
work=$(mktemp -d)
python3 -BIS scripts/autoformalization_lossless.py "$pair" "$index" "$payload" --restore "$work/input"
python3 -BIS "$work/input/verify.py.txt" "$work/input" "$index"
```

Use a Python environment with PyArrow for full checking. Version 25.0.1 was used in the recovery. The first command below streams the reconstructed bytes through SHA-256. The second also writes and rereads every original. Use either one. Allow at least 2.5 GB of available disk space for the second.

```sh
python3 -BI "$work/input/verify.py.txt" "$work/input" "$index" --full
python3 -BI "$work/input/verify.py.txt" "$work/input" "$index" --restore "$work/recovered"
```

The two-file archive is 49,092,195 bytes. Its full restore was compared directly against all 592 original files totaling 2,105,922,463 bytes. This includes the 586-file export, the original complete and stopped candidates, and four supporting JSON files. The stopped prequalification contains the first 16,400 rows. It remains rejected and contributes no additional coverage.
