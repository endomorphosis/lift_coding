# Historical Title 10 review drafts

This collection keeps the source questions and working interpretations for 10 U.S.C. §§ 101, 7213 and 7214 together. It preserves alternative drafts and incomplete work. **None of the 66 response templates has been filled in.** No reviewer, governing interpretation, training permission or legal approval is established by this archive.

## What survived

- `review-kits.zip` holds 13 byte-for-byte original ZIPs. Two have only the two sets of review packets and their instructions. Eleven include six blank forms each. Six of those also include the source markup. Packet hashes bind each form to its own revision.
- `context.zip` keeps three earlier collections of candidate graphs, definitions, source obligations, pending assessments and historical replay records. It stores 73 distinct files for 102 member paths. Thirty-three files had local machine paths replaced by stable opaque labels. The original and distributed hashes are recorded separately. This changes the bytes of those files, so their contents cannot be used as original signed inputs.
- `index.json` identifies each original archive by its SHA-256 and records all 231 member paths. Those paths represent 164 distinct original files across both groups. Counts include repeated drafts and copies of the same source material.
- `read_review_drafts.py` checks the index, both containers, all file hashes and the blank forms using the Python standard library. It does not execute, sign or submit the historical materials. `SHA256SUMS` covers these five distributed files.

## Inspect a draft offline

Keep the six files in one directory. With Python 3.10 or later, run

```sh
sha256sum -c SHA256SUMS
python3 -IB read_review_drafts.py verify
python3 -IB read_review_drafts.py list return-template
python3 -IB read_review_drafts.py show kit-089480e7b339 original-four/return-template-0.json
```

To recover a specific original ZIP, use a group from `list @zip` and redirect its bytes to a fresh file.

```sh
python3 -IB read_review_drafts.py show kit-089480e7b339 @zip > historical-kit.zip
```

For a context file, pass the exact group and member name shown by `list`. Treat historical commands, paths, scripts and proof results only as evidence of that earlier work. An archived implementation check cannot establish that a proposed interpretation of the statute is correct.

The related [interpretation worksheets](https://github.com/endomorphosis/lift_coding/tree/5c7139ff90597089dc1063ea0d8ddc5a51d2dd20/docs/reconciliation/usc-structured-drafts/title10-review-v1) and [definition inputs](https://github.com/endomorphosis/lift_coding/tree/ac1c13692d452ed038e07c5b577665292a48efb4/docs/reconciliation/usc-structured-drafts/definition-inputs-v1) overlap in source material. Do not add their counts to this collection as independent cases.
