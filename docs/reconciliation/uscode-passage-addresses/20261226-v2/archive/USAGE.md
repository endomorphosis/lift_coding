# Passage coverage clients and their recorded checks

This supplement to [the earlier drafts](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/fb6e5b8d95ad6334d537f8a710bd32d906b0dfbb/experiments/20261226-ipfs-uscode-passage-address-drafts-v1) preserves two superseded Lean files. Keep the drafts outside the active build. The [0.30.0 release](https://github.com/endomorphosis/ipfs_datasets_py/tree/435cc49818f15d372ea8495a0230ad3344462e54/ipfs_datasets_py/logic/autoformal/lean) contains their successors.

| Attempt | Evidence | Outcome |
| --- | --- | --- |
| A | `InspectPassageCoverage.lean` | Early preflight draft. No native result claimed. |
| B | `PassageCoverageCases.lean`, `rejected-axioms.txt` | Lean exited 0. The runner exited 1 because the last of 11 reports lists `propext`. |
| C | Corrected files identified in the index | Resource lease timed out before launch. |
| D | [Released tests](https://github.com/endomorphosis/ipfs_datasets_py/blob/435cc49818f15d372ea8495a0230ad3344462e54/ipfs_datasets_py/logic/autoformal/lean/Tests/PassageCoverageCases.lean), `corrected-axioms.txt` | The later run printed 11 empty dependency reports. |

**The statement changed.** In B, `all_or_none` was a decision about one example. In D the example is a guard. The new theorem uses `all_options` to exclude a different proposal list for an accepted row with the stated premises. Comparing output names alone would hide that difference. The transcripts are the original Lean standard output for those two checks. The index binds the original local receipts by digest and omits machine details.

## Offline verification

From this directory, use an independently obtained reader digest and index digest from a trusted checkout. The reader uses Python 3.12 and the standard library. Supply direct paths without symlinks.

```sh
printf '%s  %s\n' "$READER_SHA256" verify.py.txt | sha256sum -c - &&
python3 -BIS verify.py.txt . "$INDEX_SHA256"
```

To check six linked inputs, append `--proof-cache "$CACHE"`. Use the [immutable proof cache](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/f3c21522bfb1df7416dbafe3202f29abad4634f5/experiments/20261226-ipfs-uscode-logic-library-v30) directory with its index, two client files and four generated files at the paths in `linked`. The optional `--generated "$GENERATED"` checks a separate copy of the four generated inputs. These are query scripts and refusal fixtures.

The checker reads exact bytes, compares query order and checks the two reported outcomes. It never executes Lean or the stored drafts. It provides no finding about statutory meaning, corpus completion or model readiness.
