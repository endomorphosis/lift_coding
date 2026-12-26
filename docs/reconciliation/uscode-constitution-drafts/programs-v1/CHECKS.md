# Reading the draft evidence

The [inventory](FILES.tsv) names 778 paths with 670 distinct contents. Some original names point to identical bytes. All names restore independently. The 123 compressed parts can reconstruct the full selection offline. They do not depend on the continued availability of the original packages.

## Title-level records

The 464 tables come from [uslm-119-102-files-v1](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/65adb29617f5356c71706c0bdf8af684a41d7383/releases/uslm-119-102-files-v1). Each row below covers 58 archived title and appendix filenames. Blank files keep their original names. Counts describe historical rows, which can overlap across profiles.

| Directory under that release | Records | Lean matches byte for byte | Lean matches after recorded escape comparison |
| --- | ---: | ---: | ---: |
| `passages/v1/terms` | 124,768 | 124,546 | 222 |
| `single-modal/v1/passages/terms` | 99,921 | 99,859 | 62 |
| `chains/v1/passages/terms` | 88,171 | 88,117 | 54 |
| `definitions/v1/context/passages/terms` | 20,408 | 20,407 | 1 |
| `finite/v1/passages/terms` | 13,484 | 13,477 | 7 |
| `references/v1/passages/terms` | 9,000 | 8,998 | 2 |
| `attribution/v1/passages/terms` | 6,313 | 6,311 | 2 |
| `definitions/v1/uses/terms` | 38,183 | definition-use links | no Lean field |
| Total | **400,248** | **361,715** | **350** |

The 362,065 expression rows carry 355,695 unique identifiers, 360,608 distinct identifier and text-hash pairs, and 349,690 unique term hashes. Of these rows, 358,575 were labeled `prediction` and 3,490 were labeled `rule`. Every term row retains `training_allowed=false` and `meaning_selected=false`. The [2,914 alternative records](VARIANTS.tsv) all occur in the definition-context profile. The index keeps two separate term hashes for each repeated passage.

**The audit** recomputes the text and expression hashes and checks the recorded declaration position in each source module. For 335,344 rows it also checks the module hash supplied by the record. For the remaining 26,721 it resolves the original module name in the attribution or definition-context directory and verifies the module against the separate source archive. All 362,065 declaration sites were distinct.

The Lean source uses `\x75` and `\x61` at 299 and 114 positions respectively across 350 expressions. For these particular comparisons the reader checks the recorded expression against the declaration with those escapes interpreted as `u` and `a`. Hashes for both original spellings and line numbers are available in `spelling_pairs` inside the compressed index. It never rewrites the source or the records.

## Constitutional round trips

The [original proposal package](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/65adb29617f5356c71706c0bdf8af684a41d7383/releases/20261226-ipfslogic-constitution-proposal-cycles-ab2f51f1) supplies 21 files. Their historical `.bin` names and delimiters are preserved. Compare both directions with standard byte comparisons after restoring the `constitution` scope.

```sh
cd constitution-programs/text
cmp explain-all/inputs.bin restore-all/result.bin
cmp explain-all/result.bin restore-all/inputs.bin
cmp grid/inputs.bin restore-grid/result.bin
cmp grid/result.bin restore-grid/inputs.bin
cmp doc/inputs.bin doc-back/result.bin
cmp doc/result.bin doc-back/inputs.bin
cmp existing/inputs.bin new/result.bin
cmp existing/result.bin new/inputs.bin
```

All eight pairs matched. For instance, the 34,849-byte program stream and its 72,614-byte prose stream both survived the recorded round trip. This checks the archived inputs and results, without executing a compiler or making a legal judgment.

## Other records and verification

The additional material includes modal, relational, temporal, grouped, nominal, reference and negative examples. Two earlier nominal archives supply four files. Some historical experiment files are ambiguous or include controls. In particular, the 97,195 records in the [reference-scope retrieval target table](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/blob/65adb29617f5356c71706c0bdf8af684a41d7383/experiments/20261220-ipfs-uscode-fit-reference-scope-v1/USAGE.md) are protected retrieval evidence. Their original `.part` gzip bytes are preserved. They are excluded from the Lean expression counts and must remain out of training.

Each restored file is checked against its byte count, SHA-256 and Git blob ID. The compressed index records the original public paths, archive members, release prefixes, segment boundaries and checksums. It is pinned by the reader. Compare `SHA256SUMS` with an independently pinned Git or Hub version before running the reader. Use trusted private restore directories without simultaneous writers. No release identifier, experiment result, proof status or review decision is upgraded by inclusion here.
