# Definition and use drafts, source coordinates and graph records

These historical materials preserve alternate readings of Title 10 alongside their input data. No alternative was selected. The archive also retains earlier unverified graph variants, an isolated retired-list scope request for §7346, and one deliberate rejection control.

## Read the evidence in order

1. Open `pilot/open-items.json` for the unresolved choices and `pilot/definition-choice-*.json` for two approaches to the definition in §101. One preserves the whole phrase as a single predicate. The other separates two phrases while leaving the shared-noun question open.
2. Use `title10/guides/` for the original blank forms. The two serializations of each bundle parse to the same records. Counting each bundle once yields 560 forms for §101, 26 for §7213 and 41 for §7214. All 627 are blank. The [independent review snapshots](https://github.com/endomorphosis/lift_coding/tree/5c7139ff90597089dc1063ea0d8ddc5a51d2dd20/docs/reconciliation/usc-structured-drafts/title10-review-v1) cover a different set of questions. None of these counts represents completed reviews.
3. Look in `title10/packet/` for the three retained Parquet rows, their corresponding JSON observations, and 11 lexical anchors for §7214. The offsets are half-open intervals in the decoded text field. The release checks both Unicode character positions and UTF-8 byte positions. They establish no positions in raw HTML or compressed Parquet bytes. Six context slots and six lexical issues remain open. The 2024 material records a source edition only.
4. Inspect the nine documents in `tagged/` for the two §7213 readings, their older and later contexts, an authored linkage example, and their source lineage. The names `prior` and `current` follow the two October snapshots, both historical. Files named `.DATA` are inert research inputs. Embedded byte fields use hexadecimal text. Across these records the reader checks 318 byte-field occurrences from 59 distinct original contents. The two nonempty assessment objects in the authored linkage example are pending and blocked, with zero reviews, no keys and no signatures.
5. Each of the twelve `graphs/` folders keeps the manifest, snapshot, node table and edge table together. The files include six authored smoke examples, four historical source probes or review subjects, one prior definition graph and a preflight example. Across these folders the 227 node rows and 485 edge rows matched their snapshot records at assembly. These are row observations, with repeated data across variants. No graph is admitted. The sole `controls/` payload changes the first byte of one Parquet file. PyArrow could still decode the same rows, so verify the file hashes as well as the records.

## Scope and portability

This supplement includes 109 files, with some repeated content from the [earlier history](https://github.com/endomorphosis/lift_coding/tree/5d084fd62c77d153392092918c22a2afd72e72ec/docs/reconciliation/usc-structured-drafts/structural-history-v1) so the checks work locally. The files together contain 697,730,222 uncompressed bytes. The verifier reads one large record at a time, without running Lean, a model or input code. It verifies the Parquet identities and comparison snapshots using the recorded bytes. The separate row-by-row decode at assembly used PyArrow.

The public copies omit host details. The archive records 9,159 path substitutions overall. These include 1,104 inside encoded byte fields, which are decoded, transformed and re-encoded. An inverse check against the private originals was made before packaging. The two tagged definition replays include the original tagged definitions and context inputs. Their operational lineage is represented by selected counts and status fields only. The open-items excerpt keeps the historical status and remaining choices. For these three excerpts, `source` describes the retained field selection and `original_record` identifies the complete input. Use the distributed digest for recovery. Embedded data is for inspection and does not authorize use as an accepted interpretation, a positive training example or an executable validation request.

## Verify a copy

Download `drafts.zip`, `index.json`, and `verify.py` from the same revision. The archive is inert. The verifier checks it in memory with the Python standard library.

```sh
python3 -I -B verify.py efc87c21bc3113936fd0b7a97b077630f3a885ff874101b13ac3ec33b2ea3175
```

The archive has 109 entries. Its SHA-256 is `a306e29cdd1a65f7ef8e2c502d396fc2fa434a6981506d48d831dd1f0adbde50`. The verifier's SHA-256 is `b894fefc1e50eb52b1c0376f6e0316566154d77388c7690f65f47521f35b9ad6`. Verify those pins against a trusted copy of the release note. Do not run any archived code.

The member table records byte counts, SHA-256 and Git blob IDs for the original and distributed bytes. A nonzero `host_path_substitutions` means local filesystem paths in strings or map keys were replaced by `localpath-sha256-` and the SHA-256 of the path. Historical identifiers and internal digests still refer to the original records. These portable copies are for inspection only. A valid archive digest conveys no approval, signature, runtime permission or training eligibility.
