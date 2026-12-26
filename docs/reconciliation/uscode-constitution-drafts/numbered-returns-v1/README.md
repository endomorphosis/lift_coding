# U.S. Code draft review · The missing first step

Download [review.html](review.html) and open it locally. The page works offline without JavaScript. In Title 46, row 374, four variants duplicated an approval phrase. Every one of them encoded its altered wording back into the exact original term. The view highlights the insertion and shows the shared starting and final term.

This archive joins the full-spelling experiments from December 20. The [GitHub input archive](https://github.com/endomorphosis/lift_coding/tree/60525fe8411d3f3b7f893d8e6aa5246dbfdaeb46/docs/reconciliation/uscode-constitution-drafts/conditional-pilots-v1) and [Hugging Face input archive](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/aa0fa3748e96b28e6e462012469f311cffa8a560/experiments/20261226-uslm-119-102-conditional-pilots-v1) produced identical results independently. The [Datasets replay](https://github.com/endomorphosis/ipfs_datasets_py/commit/22325aa2f4339ced7e0d68333c0e912e009d96b1) reconstructs the saved predictions from tokens using only the corresponding input spelling table.

## What the counts mean

All 461 clauses were already exposed during development. The eight variants share these clauses. The two directions per variant give 7,376 attempts, including every refusal and incomplete generation. The 1,844 disabled-copy control attempts are separate.

| Check | Count |
|---|---:|
| First predictions generated | 6,519 |
| First predictions matching the other reference | 4,731 |
| Return predictions generated from the 6,519 drafts | 5,682 |
| Exact returns to the original input | 4,113 |
| Exact first step and exact return in the same trial | 4,100 |
| Exact return after a changed first draft | 13 |

All 13 hidden changes began with decoding. One added a comma. Twelve repeated words that were present in the saved wording. They involve six distinct source occurrences. These are textual observations. This review confers no legal approval, proof credit, training eligibility, or independent test-set result. The texts are selected clauses and the terms are intermediate representations. No model weights or proof assistant were executed during the replay.

## Read the drafts

- [drafts.jsonl.gz](drafts.jsonl.gz) has one record per source occurrence. Each contains the original wording and term, and the first, return and control values for every applicable variant and direction. A missing return is null. An attempted but unsuccessful generation retains its status and token count with a null value.
- [cases.jsonl](cases.jsonl) gives the six aligned pairs. The character interval runs from `start` inclusive to `end` exclusive in `draft`. Deleting the interval reconstructs the saved wording. Positions start at zero. Repeated substrings may allow several alignments.
- [numbered.json](numbered.json) and [numbered-feedback.json](numbered-feedback.json) are the original replay reports, including occurrence-level SHA-256 identities of each changed prediction. The model-level `both_exact` compares the two independent first steps. The directional `exact_both_steps` follows a first step and its own return.
- [summary.json](summary.json) binds the reports to the implementation, the five input paths per experiment, and the prior inventory. The two experiments share three source streams. [SHA256SUMS](SHA256SUMS) covers all seven other files.

To inspect a single draft, run the following from the directory containing these files.

```python
import gzip
import json

with gzip.open("drafts.jsonl.gz", "rt", encoding="utf-8") as rows:
    case = next(row for row in map(json.loads, rows) if row["id"] == "usc46.xml:5762:0")
attempt = case["models"]["ordinal"]["decode"]
assert attempt["first"]["value"] != case["wording"]
assert attempt["returned"]["value"] == case["term"]
print(case["wording"], attempt["first"]["value"], sep="\n")
```

For token-level replay, download `clauses.zip` and `paths.json` from either input archive and follow the [pinned example](https://github.com/endomorphosis/ipfs_datasets_py/blob/22325aa2f4339ced7e0d68333c0e912e009d96b1/ipfs_datasets_py/logic/autoformal/docs/HANDOFF.md#replay-the-numbered-clause-drafts). It reports two hidden changes for the initial variants and eleven for the feedback variants. The wider pilot comparison covers additional experiments with different inputs, so the counts overlap and should stay separate.
