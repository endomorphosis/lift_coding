# Embedded LegalIR drafts from U.S. Code recovery

This archive preserves draft Lean modules, declarations, decoder templates and small typed examples that were saved **inside** reports, replay records and test tables. It complements the [directory of U.S. Code and Constitution drafts](https://github.com/endomorphosis/lift_coding/tree/3e56cff3bc8047f8444aa10c7abf566ea22b9f4e/docs/reconciliation/usc-structured-drafts).

These are historical software artifacts. A row can be a fragment, an incomplete candidate, a synthetic example or a deliberate negative control. The archive makes no claim of current compilation, legal correctness, review, admission or eligibility for training. A citation inside a test is a fixture label.

## Inspect the drafts offline

Keep the seven files together. Use the [catalog](CATALOG.tsv) to look up a SHA-256 digest. On Linux with Python 3.11 or later the reader uses only the standard library. It checks all four data files before returning any selected text. It never imports a draft, runs Lean or writes an output tree.

```sh
sha256sum --check SHA256SUMS
python3 -IB read_embedded.py verify
python3 -IB read_embedded.py list generated_proof
python3 -IB read_embedded.py show 0006943154482ca21561881b9193c4be09c3c792f0a65f73d6d2a5ab23685659
python3 -IB read_embedded.py locations 0006943154482ca21561881b9193c4be09c3c792f0a65f73d6d2a5ab23685659
```

`locations` returns the containers and paths for one literal. Pass a container digest to `members` to see its other archived literals. `show` writes the exact decoded bytes, with no added line break. Treat recovered source as untrusted data.

## What survived

| Contents | Distinct texts | Occurrences |
| --- | ---: | ---: |
| Module and project source | 1,292 | 8,189 |
| Reusable support file | 1 | 1 |
| Clause and governing declarations | 2,384 | 10,624 |
| Generated proof text and submitted source | 11 | 30 |
| Relational bodies, witnesses and emissions | 38 | 648 |
| USLM template prefixes | 5 | 14 |
| Typed fixture payloads, including incomplete controls | 4 | 168 |
| **Total** | **3,735** | **19,674** |

The 13,314,370 decoded bytes include 622 texts also present in the recovered source groups or source history. They remain here to preserve the containing reports' relationships. This is a count of bytes and occurrences across 1,071 distinct input files, never a count of accepted proofs or unique legal rules.

## Interpret the records

* `literals.xz` holds the exact UTF-8 values, concatenated in SHA-256 order. `index.json.xz` identifies each by byte offset and length after decompression. The digest is over the recovered value, excluding the escaping or length tags used in its original container.
* `parents` maps each original container digest to its byte length, format and references. Each reference maps a literal digest to all of its recorded locations. The 919 JSON and 128 length-tagged replay records use field names and zero-based array indexes. `<nested>` means decode a nested value before continuing. One saved JSON probe repeated the same schema key with identical values. The index marks that occurrence explicitly.
* The other 24 containers are Parquet test fixtures. Each location gives a zero-based row, producer, output field, zero-based item, payload field and the original fixture label. Each payload matched its recorded SHA-256. They include an opaque-target check and a partial placeholder.
* [templates.json](templates.json) preserves the action, prefix, profile and suffix values of the five decoder templates. The JSON layout is normalized. The prefixes also occur verbatim in the literal store.
* `CATALOG.tsv` lists associated module names only when they were observed. The names describe the original artifacts and do not select filesystem destinations. `also_in` records digest matches against the two earlier collections named above.

Only the selected text and its field coordinates are mirrored here. The original logs, host paths, approvals and unrelated contents of the input containers are outside this archive.
