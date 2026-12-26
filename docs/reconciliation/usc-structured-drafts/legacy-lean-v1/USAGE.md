# Historical Lean drafts and controls

This is a recovery snapshot of generated LegalIR and U.S. Code research sources. It preserves the Lean text behind definition use, source-family and temporal examples, counted readings, draft norm graphs, and preservation checks. Many files are fictional test inputs. A file's presence does not establish statutory meaning, successful compilation, or a check against an official edition.

## What was recovered

| Material | Distinct files |
| --- | ---: |
| Generated sources | 130 |
| Fixture or test sources | 265 |
| Negative controls | 14 |
| Other controls or altered inputs | 31 |
| Project definitions | 3 |
| Temporary files and fragments | 3 |

The first five groups preserve 8,225 observations of 443 distinct sources in 1,376 historical directories. Three further byte sequences came from nine temporary files. One is an unassigned formula fragment, one a fixture boundary, and one the fingerprint-only born-alive term example previously published in the Datasets repository. No provenance beyond these observations is inferred. The archive excludes eight unrelated tool implementation files.

## Find a source

Search `index.json` for the module path, then find its `.lean.DATA` member in the ZIP. Files with the same name can have different contents. `occurrences.json` groups historical observations by opaque project directory identifier and maps relative module paths to SHA-256. Temporary inputs have their own labels. A group describes observed files, with no guarantee of a complete build tree. The prior GitHub and Hub links in the index record exact matches found at earlier cutoffs. A missing link does not imply absence elsewhere.

The labels distinguish fixtures and controls using retained context and content. Some control inputs deliberately contain invalid text or false axioms to test rejection. Keep them inert and separate from accepted proofs. Do not reuse them as a source of positive examples. No Lean execution was performed for this recovery.

## Verify a copy

Download `drafts.zip`, `index.json`, and `verify.py` from the same revision. The archive is inert. The verifier checks it in memory with the Python standard library.

```sh
python3 -I -B verify.py 646af553de6b9269929d4214e8b6d8a945098d83794af40bf362f175d2146b89
```

The archive has 447 entries. Its SHA-256 is `1eddcaddc25636cd9b38134c6dc05ad870823c3ee56f3c83e85951ff4dc366a8`. The verifier's SHA-256 is `a6181622e953ae05066ba52e85c917e9baa224194c287d768d11ec7973ca0bac`. Verify those pins against a trusted copy of the release note. Do not run any archived code.

The member table records byte counts, SHA-256 and Git blob IDs for the original and distributed bytes. A nonzero `host_path_substitutions` means local filesystem paths in strings or map keys were replaced by `localpath-sha256-` and the SHA-256 of the path. Historical identifiers and internal digests still refer to the original records. These portable copies are for inspection only. A valid archive digest conveys no approval, signature, runtime permission or training eligibility.
