# Source history for matching passage views to section locations

This supplement to the [first address archive](https://github.com/endomorphosis/lift_coding/tree/701e0716d152303087a2c6a3ba0484103c146789/docs/reconciliation/uscode-passage-addresses/20261226-v1) records four experimental versions and the [published reader](https://github.com/endomorphosis/lift_coding/tree/34987aabc7592a0861d9121c1d3b837a781e8373/scripts). Each historical run has an original source list and report. Four overwritten script versions were reconstructed by reversing edits. Their bytes match the SHA-256 values in those lists. The inventory identifies them individually. The replay used the same pinned inputs and made no downloads.

| Run | Views supplied | Observation |
| --- | --- | --- |
| real-01 | portable | The original character limit left 6,115 links without traced support. |
| real-02 | portable | Independent limits of 1,000,000 characters and decomposition units handled all 6,115. |
| real-03 | bound | The stream with term fingerprints produced identical candidate ledgers. |
| real-04 | portable | The updated scripts reproduced the second report byte for byte. |
| published | both | More detailed counts retain 45 groups of alternative locations, three members without sections and all 2,778 unlinked section sites. |

The two runs that wrote ledgers repeated all six compressed file digests and decoded digests. The other two repeated the original report bytes. The archive supplies these observations, the three checking scripts, Unicode tests and staged and published versions of the occurrence reader. It omits the corpus, the input streams and the large ledgers. Replaying the join requires those external inputs. The [published instructions](https://github.com/endomorphosis/lift_coding/blob/34987aabc7592a0861d9121c1d3b837a781e8373/docs/autoformalization-occurrences.md) describe how to regenerate them. Use the published version for new work. Historical scripts are retained as data.

## Check a local copy

Compare the verifier and index hashes to an independently trusted copy of the release record before running the verifier. Use a directory containing only the four release files. From its parent, set `archive` to that directory and `pin` to the trusted lowercase SHA-256 of its index. These commands need only Python 3.11 or newer. They do not execute the archived Python files or repeat the corpus work.

```sh
python3 -BIS "$archive/verify.py.txt" "$archive" "$pin"
python3 -BIS "$archive/verify.py.txt" "$archive" "$pin" --restore history
```

The second command restores 49 members under a new directory. The inventory in `index.json` maps the names used by each run to these members. The maps also reference the two original catalogs by their Git commits and file digests. To reconstruct a runnable directory, supply the corresponding catalog separately. The reader verifies it before writing any files.

| Version | Catalog at docs/autoformalization-hub.json |
| --- | --- |
| real-01 through real-04, staged | [336 releases](https://github.com/endomorphosis/lift_coding/blob/0fa8b13fdbe1502fedd3e7b5a9e169141db08e54/docs/autoformalization-hub.json) |
| published | [381 releases](https://github.com/endomorphosis/lift_coding/blob/34987aabc7592a0861d9121c1d3b837a781e8373/docs/autoformalization-hub.json) |

```sh
python3 -BIS "$archive/verify.py.txt" "$archive" "$pin" \
  --version published --catalog docs/autoformalization-hub.json --restore reader
```

Use a fresh destination under a trusted local parent each time. The four historical directories each contain twelve reader inputs. The staged and published directories each add two documents and three test files. The tests use Unicode 15.0.0 on Python 3.12. The verifier checks inventory and cross-report consistency only.

## What the addresses mean

The pinned GraphRAG release contains 62,931 records with 541,565 views. Each candidate location is retained, yielding 63,321 record-to-site pairs and 543,189 view links. The 137 ambiguous records account for 597 views and 2,221 links. Coordinates address parsed section text. Matching after removal of whitespace or Unicode normalization does not establish a unique inverse, legal interpretation, the origin of a record or completeness of the U.S. Code. The 354,394 unresolved and 72 oversized grammar views still need work. This comparison includes all partitions for accounting only. It grants no authority to train, evaluate held-out cases, accept proofs or decide legal meaning. The Constitution is outside this join.
