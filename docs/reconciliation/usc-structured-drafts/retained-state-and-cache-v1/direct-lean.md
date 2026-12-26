# Recover the October direct Lean caches

The earlier Lean draft archive preserves the source text. This supplement adds the historical module records and compiled outputs used to investigate reuse, failure and invalidation. It covers 75 observed cache paths, 65 distinct records and 37 distinct sources. The source archive and its hashes are pinned in `index.source_archive`.

## Interpret the outcomes

The 65 records contain 420 module facts. The historical field `kernel_checked` was true in 398 outputs. The output bytes show why that flag cannot grant proof credit.

| Outcome in these records | Facts | Distinct referenced artifacts |
| --- | ---: | ---: |
| Authored test stand-in | 366 | 32 |
| Lean binary header observed | 32 | 24 |
| Output missing | 22 | 0 |

The archive contains 160 distinct artifacts altogether, including 104 additional files from the surrounding historical checks. Of those 160 files, 111 have an olean header and 49 are control markers. No historical flag, matching digest or binary header proves acceptance. The 22 missing outputs remain explicitly missing. Never import these artifacts into a build or use them to authorize proof reuse.

## Inspect or restore

Use the independent companion checker and the pinned digest of `index.json`. Keep both files from the Hub. The checker links each projected record to the exact source text and every present artifact by content, checks the module imports and distinguishes controls from headers. To compare the source bytes to the earlier release, also supply `--source-zip` with its pinned `drafts.zip`. The reader requires no network, database, Lean installation or model runtime. The optional `--restore NEW_DIRECTORY` writes only the checked public files, with the artifacts stored as inert `.DATA`.

The public representation replaces 2,337 machine-specific path keys with 211 distinct SHA-256 tokens and preserves the original content identity of every record. The private path dictionary is excluded. Only the original owner with that dictionary can also check the pre-projection bytes using `--owner-map`. The original record IDs refer to that historical representation. Do not submit projected records to a live proof store.

This archive is evidence for reproduction and debugging. It supplies no legal approval, corpus admission, training permission, fresh compilation or production proof.
