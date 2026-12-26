# Trace AP1 views to candidate USLM sections

The [selection](autoformalization-occurrences.json) and [offline replay](autoformalization-occurrences-report.json) cover the 62,931 physical records of `justicedao/ipfs_uscode@91ca1838853ac82d7a12dd4ab47d9686f47667f9` at `us/pl/119/102`. Every one of the 541,565 AP1 views has at least one candidate source section. **597 views have ambiguous assignments**, and 2,778 of the 65,709 House section sites have no associated record. These are different gaps.

This is structural evidence. It establishes neither legal equivalence nor a complete transcription of enacted law. The Constitution has a separate [paragraph and proof-path audit](autoformalization-bundle.md). This replay includes all four partitions and grants no training or evaluation authority. Keep the ledgers separate from model inputs.

## Replay locally

Use a trusted checkout and Python with Unicode 15.0.0, such as CPython 3.12. The preview uses only the checked-in selection and catalog. It verifies their agreement and reports `files_checked=false`.

```sh
python3 -BIS scripts/autoformalization_occurrences.py
```

Supply a local copy of the [House XML archive](https://uscode.house.gov/download/releasepoints/us/pl/119/102/xml_uscAll@119-102.zip) as `HOUSE_ZIP`. It must be 108,610,077 bytes with SHA-256 `55c8d19543c4a972a33e33532b592ac3984c83fdcb04de9f5a64ef1f8483d300`. Matching the archive commitment establishes byte identity with the selection. Authenticating the archive's origin requires independent evidence.

The three selected Publicus datasets contain lexical replay (LW), the AP1 passage ledger and the reversible section cache. Together they occupy 174,085,657 bytes in 320 files. An empty recovery requires 311 distinct downloads totaling 161,094,838 bytes. The existing catalog reader can reuse nine identical files. The [coverage reader](autoformalization-coverage.md) needs its own seven selected archives, two of which overlap with this selection.

With the archives already present, the complete workflow is offline.

```sh
umask 077
mkdir -m 700 ./audit
python3 -BIS scripts/autoformalization_coverage.py ./recovered \
  --ledger ./audit/views.jsonl.gz --out ./audit/coverage.json
python3 -BIS scripts/autoformalization_occurrences.py ./recovered \
  --house-zip "$HOUSE_ZIP" --views ./audit/views.jsonl.gz \
  --ledgers ./audit/links --out ./audit/occurrences.json
```

For an initial recovery, add `--fetch` to each command that needs missing Publicus files. This opts into anonymous catalog retrieval. The House archive and coverage ledger remain local inputs. Use new output paths and a private parent for the link directory. Omit `--ledgers` to calculate the same hashes without keeping the three files. The recorded run took about three minutes on one CPU and peaked near 1.2 GiB of memory.

The two accepted coverage streams are pinned by their full decoded SHA-256, length and header hash. The portable stream above has null title and term fields. The bound stream was produced with both original GraphRAG shards and the pinned AP1 packet snapshot. It has term fingerprint arrays on all rows. This checker verifies the exact stream, reconstructs every lexical record, and checks the body boundaries, packet lengths, identifiers, digests, tags, alternatives and order. It does not rerun the AP1 producer, Lean proofs or models. Other combinations of optional inputs need separate pins.

## Read the denominators

A candidate counts as unique only when one record points to one site and that site points back only to that record. Of 62,931 records, 62,794 meet this condition and 137 have ambiguous assignments. The 63,321 record–site pairs expand to 543,189 view–site links because all alternatives are retained. Count views by `(record, view)` to avoid multiplying the denominator.

| AP1 status | Literal | Non-whitespace support | Unicode support | Ambiguous | No candidate | Views |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| T, at least one term | 81,350 | 105,415 | 253 | 81 | 0 | 187,099 |
| U, no term | 95,852 | 257,447 | 579 | 516 | 0 | 354,394 |
| X, oversized | 0 | 67 | 5 | 0 | 0 | 72 |
| All | 177,202 | 362,929 | 837 | 597 | 0 | 541,565 |

AP1 grammar ambiguity is independent of source ambiguity. The 23,372 T views with multiple readings remain within the T row. Source links leave the 354,394 unmatched views and 72 oversized views in their existing AP1 categories. Of 165,015,191 source bytes, 164,349,054 are in view bodies and 666,137 are padding.

### Account for the unlinked sections

The replay traverses all 65,709 USLM `section` elements in archive order. These include sections inside other sections and quotations embedded in notes. It tests the full ancestor path for a USLM `quotedContent` element within a USLM `note` or `notes` element. The status column counts a direct or inherited `status` attribute once per site.

| Candidate records | Quoted in a note | Other context | Total sites |
| --- | ---: | ---: | ---: |
| One or more | 5,005 | 57,926 | 62,931 |
| None, with status | 2 | 2,564 | 2,566 |
| None, without status | 212 | 0 | 212 |
| All | 5,219 | 60,490 | 65,709 |

All 2,778 unlinked sites remain in the target ledger. Of those, 214 are quotations in notes, including two that also carry a status. These attributes describe XML context. They do not decide legal effect or justify excluding a site. Three archive members contain no USLM `section` elements (`usc11a.xml`, `usc28a.xml` and `usc50A.xml`). The section denominator leaves their other elements outside this check.

### Preserve every ambiguous match

Records with the same set of possible sites form a group. All 45 ambiguous groups in this release have equally many records and sites. Within each group every record matches every site, and no other record matches those sites. There are 22 groups of size two, 12 of size three, six of size four, two of size five and one each of sizes six, seven and ten. Together they contribute 137 records, 527 record–site pairs, 597 views and 2,221 view–site links. No arbitrary pairing is selected.

Of the 45 groups, 32 are confined to TRAIN, five to validation and eight to holdout. This describes the candidate relation only. Other kinds of overlap across partitions need their own tests. The same number of linked sites and records does not establish a one-to-one correspondence.

## Interpret an occurrence

The three gzip JSONL files contain hashes, offsets and structural observations. Numbering starts at zero and ranges are half-open.

- `records.jsonl.gz` maps `record` to the physical identifier, partition, shard coordinates, previous route, full candidate list and AP1 views in ordinal order.
- `targets.jsonl.gz` maps `site` to an archive member, the path of child indexes to the outer section (`top_address`), the path within it (`address`), section status, omission counts and all matching identifiers.
- `view-targets.jsonl.gz` joins the first two by `record`, `view` and `site`. Check `unambiguous_candidate` before interpreting any mode. `source_chars` and `source_utf8` address the reconstructed record text. `wire_bytes` addresses the AP1 packet within its partition. `parsed_chars` and `parsed_utf8` address the concatenated `ElementTree.itertext()` of that section, including omitted text. They cannot locate bytes in the serialized XML or the ZIP.

The projection reproduces the archived omission policy for notes, references, source credits, footnote references and XHTML anchors. It keeps parsed character origins while applying NFKC and removing whitespace. The archived projection digest, omissions, contexts and both directions of every candidate relation must agree.

- `exact_contiguous` means the complete parsed extent equals the view literally.
- `nonspace_support` means ordered, identical non-whitespace characters. Its bounding extent can contain intervening text or different whitespace. `support_sha256` binds the runs of matching non-whitespace characters.
- `unicode_support` records a forward relation through character decomposition, canonical ordering and composition. `relation_sha256` binds the edges from each non-whitespace source character to its parsed origins. A closed relation can still have multiple origins or outputs. No unique inverse is established.
- `unicode_support_partial` would mark a shared expansion crossing a view boundary. A refused trace stays `unicode_projection_only` with a reason and no parsed offsets. Neither occurred in the pinned replay.

The earlier replay left 27,021 views at projection level. The current reader rehashes the previous representation in its original order, retains `previous_mode` on each changed link and records the old totals in `checks.previous`. Tracing recovered 8,023 literal matches, 18,161 with non-whitespace support and 837 with Unicode support. The largest affected parsed section has 846,800 characters. The occurrence reader bounds each input and the decomposed sequence separately at one million units and checks its trace against the runtime's whole-string NFKC.

Compare the decoded digests in `checks.ledgers` across replays. Compressed hashes can vary with the compression library. Each of the three earlier decoded hashes and the current link digest is pinned in the reader. A changed denominator, altered role, unlisted archive member, changed ledger, missing candidate or incompatible Unicode version fails verification.
