# Title 10 §101 review preparation, 2024 edition

The [index](archive/index.json) and [payload](archive/payload.zip) match
[Publicus](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/9d9e2bbc1d8f3f006c993d5a45874b40f42dbba1/experiments/20261226-ipfs-uscode-section101-review-drafts-v1)
byte for byte. The [readback](hub-readback.json) identifies the two files
by revision, size, SHA-256 and Git blob ID.

The 224 historical paths preserve the full normalized text, ordered sampler,
blank review packets, both literal scans, their checks and earlier drafts.
The source is a 2024 GovInfo observation of one U.S. Code section. It carries
no claim of equivalence to the GraphRAG release or later publication points.

| Checked material | Result |
| --- | --- |
| Normalized text | 71,598 characters, 72,592 UTF-8 bytes |
| Record CIDs and source spans | 1,681 records, 560 blocks |
| Source partition | 134 candidate paragraphs, 426 context controls |
| Pending context questions | 3,360 across all blocks, 804 on candidates |
| Blank forms | 134 with 938 source and 804 meaning questions |
| Overlapping literal observations | 396 earlier, 397 later |
| Candidate paragraphs without a tracked definition operator | 66 in both scans |
| Actual reviews, admitted meanings and Lean admissions | 0 each |

The second scan added one literal match at block 138. Both versions keep all
candidate paragraphs, including the 66 without a definition operator. The
[review validator](https://github.com/endomorphosis/ipfs_datasets_py/commit/1fd99fdb3c2a22b7300a35b1f1460665a62b8d52)
now rejects changed JSON types and oversized sealed responses. The saved
sampler and two [later guide copies](../definition-inputs-v1/) regenerated
unchanged. The historical forms remain unsigned. No findings, semantic
edges, labels or training targets were inferred.

## Inspect locally

From the Lift repository root, choose a private directory with new output
names. Check the reader source before running it.

```sh
archive=docs/reconciliation/usc-structured-drafts/section101-preparation-v1/archive
index_sha=4216c776ed20d0905fe83356fe07ff1d4993db3adee9a5b34e53a8a995ef4425
payload_sha=0fbcd9dcfda46d4bb76d961c14d1120cdb9a5c9d49899cfc01695e252ca9f13d
work=$(mktemp -d)
python3 -BIS scripts/autoformalization_lossless.py "$archive" "$index_sha" "$payload_sha" --restore "$work/members"
printf '%s  %s\n' '1796cc572ee5b2e24bf2cb283a4424e4c8e45b0701f1a76a8e59488bac30a741' "$work/members/verify.py.txt" | sha256sum -c -
python3 -BIS "$work/members/verify.py.txt" "$work/members" --index-sha256 "$index_sha" --templates "$work/drafts"
```

Start with `$work/drafts/complete-source-context.md` and
`$work/drafts/packets/unit-0009.md`. The reader verifies 224 templates and
162 original digests without local path information. All 224 original
files passed private byte comparison. The 54 negative checks covered
changed offsets, dropped controls, fabricated responses, unearned
admission and other alterations. Historical recipes are inert data.

The [earlier structural archive](../structural-history-v1/) holds the raw
document. No raw markup or XML test logs are embedded here. See
`$work/members/USAGE.md` for the exact member references, reconstruction
instructions and scope of the source checks.
