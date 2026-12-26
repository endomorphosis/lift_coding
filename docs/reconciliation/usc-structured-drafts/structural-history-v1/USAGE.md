# U.S. Code and Constitution draft history

This snapshot preserves earlier readings, definition candidates, typed relations, draft graphs, refusals, unanswered questions, inference outputs and source inventory records. Some items are synthetic controls. They have no standing as a legal decision, accepted proof, or training label.

## Finding an item

Start with `index.json`. Each member has a short label, a group, its original and distributed digests, and any matching paths observed in two fixed GitHub trees. The keys D and P resolve through `repositories`. An empty `github` list means this comparison did not find the original bytes in those trees. It makes no claim about other revisions.

| Archive group | Records | Contents |
| --- | ---: | --- |
| candidates-and-graphs | 147 | Candidate definitions, relationships, subjects and graphs |
| scope-and-correspondence | 144 | Source alignment, scope, binding and review evidence |
| uscode-inventory | 94 | Section and span inventory receipts |
| constitution | 84 | Source text, inventory, two earlier censuses and the coverage change |
| experimental-spans | 81 | Historical predictions, declarations and pending examples |
| supplement | 71 | Context, partial interpretation and candidate records |
| documentary | 27 | Source material and related review drafts |

There are 648 records. Of these, 396 retain their original bytes and 246 differ only by replacement of local paths. Six mixed operational reports contribute selected documentary fields only. For these six, `enclosing_public_record` identifies the complete historical GitHub object and `selected_fields` describes the excerpt. The `source` hash covers that excerpt serialized as sorted, indented UTF-8 JSON with a final newline before any path replacement. All other source hashes cover the original file. Member names use the complete original SHA-256. Inline host paths were replaced 15,980 times across the portable copies. Internal signatures, paths and file references must not be replayed from a changed copy.

Read the HTML and text members as inert data. Two synthetic response examples are labeled `synthetic-negative-control`. Other fixtures, provisional parses and source samples also remain outside the admitted corpus. Duplicates within this snapshot use one member per original byte identity, independent of the number of observed paths.

## Constitution

The `history` section identifies the before, proposal and after records for the same source text. The earlier inventory covered 153 unique spans. The later inventory added exactly 83 ancillary spans. Its 36 receipts account for 236 distinct spans, with 149 uncompiled, 84 non-operative and three inactive. Every span has false admission, formalization and round-trip flags. The verifier checks the exact added IDs.

Two earlier 231-span snapshots use a separate census with 166 gaps, 62 non-operative entries and three inactive entries. Both report zero compiled results. Do not combine their counts with the 236-span inventory.

## U.S. Code

The 94 inventory receipts use [a fixed source revision](https://huggingface.co/datasets/justicedao/ipfs_uscode/tree/5016b86a273ce5e4ffd066c5ae9f5fe494dd417e). The task table identifies each of the 282 original input files by its [Datasets repository](https://github.com/endomorphosis/ipfs_datasets_py/tree/b81c99e7c6b86450b18a87a2afbfb5ba269972a8/docs/implementation/reports/evidence/legal_ir_autoencoder) path and digest. Those files are separate from this ZIP. This verifier checks their references against the receipts. It never downloads remote data.

The historical records cover 60,077 rows. They include 60,068 spans and 60,068 entities. The nine rows labeled NA have no plaintext, span or entity. The labels include titles 1 through 52 and 54. No row was invented for 53. In the second Title 5 group, 179 rows lack a row index and 128 of those spans contain just the first 1,800 characters. Preserve the section text and its hash when interpreting these excerpts. All section, entity and span admission and formalization flags checked here were false. This inventory cannot establish completeness of any current edition.

See the [separate Title 10 archive](https://github.com/endomorphosis/lift_coding/tree/5c7139ff90597089dc1063ea0d8ddc5a51d2dd20/docs/reconciliation/usc-structured-drafts/title10-review-v1) for the four unresolved readings and their pending assessments.

## Verify a copy

Download `drafts.zip`, `index.json`, and `verify.py` from the same revision. The archive is inert. The verifier checks it in memory with the Python standard library.

```sh
python3 -I -B verify.py 7813a8a02b16edcfef53cb084f29a387deebe84b4bd86c652317506d2c00930a
```

The archive has 648 entries. Its SHA-256 is `a3f97b15cfe6d2b58c9c1c9d5cd7376323eee3cdfd4480691b42fc71a5d3ffb6`. The verifier's SHA-256 is `635cb4000208a5197e416a161e43e22330417a1d9185553e6a2c9a86d29b6fe7`. Verify those pins against a trusted copy of the release note. Do not run any archived code.

The member table records byte counts, SHA-256 and Git blob IDs for the original and distributed bytes. A nonzero `host_path_substitutions` means local filesystem paths in strings or map keys were replaced by `localpath-sha256-` and the SHA-256 of the path. Historical identifiers and internal digests still refer to the original records. These portable copies are for inspection only. A valid archive digest conveys no approval, signature, runtime permission or training eligibility.
