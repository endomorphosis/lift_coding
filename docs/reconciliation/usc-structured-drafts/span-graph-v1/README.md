# U.S. Code span-to-graph evidence, S6 through S11

This directory and [the Publicus mirror](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/268499be33302346a47f8248fd94d93247b96de1/experiments/20261226-ipfs-uscode-span-graph-drafts-v1) contain the same [index](archive/index.json) and [payload](archive/payload.zip). [Anonymous readback](hub-readback.json) covers both files. The six campaigns have partial acceptance. All source correspondences remain unresolved.

The [upstream graph](../primary-graph-v1/) supplies the section index. [Span reconstruction](../span-reconstruction-v1/) covers the later software corrections. This archive preserves intermediate proposals, the historical supervisor outcomes and the unresolved review queue. The exact source for the [bridge](https://github.com/endomorphosis/ipfs_datasets_py/blob/20bfab819a3c6d4e0f58bea241810446caaab4ab/ipfs_datasets_py/logic/autoformal/legal_span_section_bridge.py) and [review handoff](https://github.com/endomorphosis/ipfs_datasets_py/blob/20bfab819a3c6d4e0f58bea241810446caaab4ab/ipfs_datasets_py/logic/autoformal/legal_source_review_handoff.py) is pinned separately from the original campaign commits.

## Restore the public copy

From the Lift repository root, use a private scratch directory with enough room for the bundle and the expanded files. Review the reader after checking its digest. The optional original-byte mode in `USAGE.md` requires the historical local prefix. Keep original paths private.

```sh
archive=docs/reconciliation/usc-structured-drafts/span-graph-v1/archive
index_sha=8a121652abc2044a84bff78be1b76bfaab4750c71894faa51c9ace8178d4d26b
payload_sha=c57c30eae78663b0e0eee59bdf2bbc569cc1f9878aed1b48e72353347a1ae26f
scratch=$(mktemp -d)
bundle="$scratch/bundle"
portable="$scratch/portable"
```

```sh
python3 -BIS scripts/autoformalization_lossless.py "$archive" "$index_sha" "$payload_sha" --restore "$bundle"
printf '%s  %s\n' '99b9f2aaca9303d6d0056703485c785bcca592b0cd9103b0a587c52f93ed3875' "$bundle/verify.py.txt" | sha256sum -c -
python3 -BIS "$bundle/verify.py.txt" "$bundle" --index-sha256 "$index_sha" --export "$portable"
```

The 152 logical files have 147 distinct bodies and 139,321,589 original
bytes. The public run verifies the full template inventory, joins 20 record
and raw-row digests in order, rechecks all span counts, validates gap-free
character and byte slices, recomputes review identifiers and checks all
4,180 open obligations. It verifies 65 exact original byte hashes directly.
Machine-specific prefixes in 87 records use `@@SOURCE_HOME@@`. Where those
prefixes occur inside an encoded report, the data field refers to that
report through `@@REPORT_ZLIB9_BASE64@@`. Test names containing markup
use reversible angle-bracket markers only in the affected test records.
The legal text samples contain no embedded XML or HTML tags.

Custodians who already know the historical home prefix may set
`USC_ORIGINAL_HOME` locally and repeat the last command with `--originals`
and a new private destination. This reconstructs embedded reports with
zlib level 9 and verifies all 152 originals, the exact supervisor Git blobs
and execution digests. A different historical prefix or compressor output
fails the original hash check. Keep any rehydrated machine paths private.

## Provenance and scope

Use `index.json` locations to distinguish the 18 completion reports, their
18 supervisor task results and 18 independent validation receipts from
21 prequalification records and one interrupted attempt. The 892 test case
passes came from the completed historical tasks. They are not a count of
unique tests across revisions or new replay cases. Other members preserve
the related input manifests, earlier drafts, standalone views and diagnostics.
S8R1 and S10R1 are the recovery campaigns. Superseded and interrupted
observations receive no additional credit.

The campaign heads and task result paths refer to
`endomorphosis/ipfs_accelerate_py` and `endomorphosis/ipfs_datasets_py`.
`source.json` records the observed public tips and ancestry checks with
local object reuse. `stages.json` provides the original delivery and
completion hashes. Full orchestration and private host records stay outside
the package. `replay.json` records the two new offline checks at Datasets
`20bfab819a3c6d4e0f58bea241810446caaab4ab`. The first rebuilt the graph bridge and
proposals. The second used the existing source-review validator and the
physical inputs. The portable reader rechecks saved observations. Repeating
the physical checks also requires the pinned raw Parquet and GovInfo inputs.
Those source bodies, active state, markup documents and model weights are
outside this release. The upstream graph is available from Lift
`ad3becbeafaa17b4ee84a30adfbe9e469b648895` under
`docs/reconciliation/usc-structured-drafts/primary-graph-v1` and Publicus
`autoformalization-artifacts` at
`b6c3fe69b8f17ac571d3be55967f56117de13481`.

## What the counts mean

The same 20 cache records recur in paired8 and evidence12. Eight records
match an authored projection. They cannot serve as independent training or
evaluation examples. Counts across these views must never be summed.

| Stage | Population and observation | Limit |
|---|---|---|
| S6 | 297,825 graph rows indexed. 18 of 20 spans have a section candidate. | All 20 correspondences unresolved. The v01 policy and drafts precede the release-point-aware profile. |
| S7 | Direct comparison found 20 occurrences in 7 of 20 records. | No selection. |
| S8R1 | Comparison views found 22 occurrences in 9 records. | Qualified v02 has 20 unresolved lineage records. An earlier draft credited eight local declarations and is superseded. |
| S9 | Six physical parent rows decoded. Eight local producer declarations traced, twelve unresolved. | The declaration check does not authenticate an edition or identify the governing legal text. |
| S10R1 | 96 matches across six single-hit and four multi-hit rows. Ten rows with no hit. | No occurrence selected. The six parent texts include non-operative material. |
| S11 | Six parents by ten comparison documents. 60 comparisons, 850 block alignments and 3,261 comparison pieces. | These are comparison results only. All three standalone alignment exports are byte-identical. |

The separate source partition has 280 pieces covering all 20,230 characters
(20,457 UTF-8 bytes), 534 boundary observations and 128 unresolved references.
The queue combines the 280 pieces, 128 references and ten statutory-block
opportunities into 418 units. All ten questions per unit are open. Review
requires qualified source and legal assessment, including edition,
applicability, definitions, exceptions, temporal scope and reference targets.
None of these counts measures corpus-wide coverage or model quality.
