# A proposed Title 10 definition and two uses

This archive restores a historical proposal to review the term “officer” across three parts of Title 10. The author nominated one definition, two adjacent definitions for context and **two different paragraphs**. No reviewer selected a reading or certified whether the definition governs either paragraph.

Start with `candidate_component.json` in `drafts.zip`. Its text and digest are preserved exactly. The earlier “enlisted member” example is a different candidate. The status of the officer proposal remains **pending**, with no independent reviews, typed meaning targets, semantic graph assertions or native Lean builds in this record.

## Locate the six source records

The table uses half-open intervals in each section’s archived 2024 normalized text. Count characters as Unicode code points. A byte interval uses UTF-8 in the same file. The offsets cannot be applied directly to the original HTML.

| Section | Block | Proposed use in the review | Characters | UTF-8 bytes |
| --- | ---: | --- | ---: | ---: |
| §101 | 48 | Scope context | 6425–6527 | 6447–6551 |
| §101 | 49 | Candidate definition | 6528–6591 | 6552–6615 |
| §101 | 50 | Adjacent definition | 6592–6668 | 6616–6692 |
| §101 | 51 | Adjacent definition | 6669–6776 | 6693–6800 |
| §7213 | 9 | First paragraph for review | 431–624 | 432–625 |
| §7214 | 9 | Second paragraph for review | 407–570 | 408–571 |

Open `review_subjects.json` and follow each `blank_draft` path. Each folder also contains the exact source records, the original guide, the normalized text and the acquisition descriptor. The six templates each leave seven source questions and eight meaning questions unanswered. Both training and evaluation masks are zero. The organizer had already seen candidate summaries, so these materials do not establish a blind test.

The retained section 101 source-context index describes a separate handoff for blocks 48 and 54. Its file names describe that prior selection. This proposal uses blocks 48 through 51. The optional extended check compares both selections to their respective entries in the original 560-guide bundle.

## Compare the versions

The `historical/` folder preserves nine candidate inputs and the two earlier requests, 409 and 410. Their edition was undeclared. The previous UTF-8 intervals were 463–656 and 439–602 in their respective parent texts. The bytes inside those intervals agree with the two corresponding 2024 paragraphs above. Each starts 31 bytes later in the historical view.

`source_comparisons.json` preserves the distinct versions and coordinate systems. An exact text match supplies no decision on effective law, scope, the use of a definition or completeness. Review would still need to address applicability, the approval condition, the numerical bound, purpose and reference resolution. Preserve this archive unchanged and record any later decisions separately.

## Verify offline

Download `drafts.zip`, `index.json` and `verify.py` from the same pinned revision. Compare their digests with a separate trusted record first. With Python 3.10 or later, run

```sh
python3 -I -B -S verify.py a43670f031398e706fc1c34954f30feede8c4ca86f9a1ee0a2f895164553bb45
```

The reader checks all 36 members without extracting or executing them. To also match nine earlier inputs, download the two earlier `drafts.zip` files below and give them distinct names. Their commit-specific download links and member names are in `index.json`.

1. Use `definitions.zip` for [the definition inputs on GitHub](https://github.com/endomorphosis/lift_coding/tree/ac1c13692d452ed038e07c5b577665292a48efb4/docs/reconciliation/usc-structured-drafts/definition-inputs-v1) or [their Hugging Face mirror](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/16cfbc134ca5e181f6c4f972600c34b91931d2c6/experiments/20261226-usc-definition-use-drafts-v1).
2. Use `history.zip` for [the structured history on GitHub](https://github.com/endomorphosis/lift_coding/tree/5d084fd62c77d153392092918c22a2afd72e72ec/docs/reconciliation/usc-structured-drafts/structural-history-v1) or [its Hugging Face mirror](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/11f45a9f45c1d80de477253656152bf5c53a84fe/experiments/20261226-usc-constitution-structured-history-v1).

```sh
python3 -I -B -S verify.py a43670f031398e706fc1c34954f30feede8c4ca86f9a1ee0a2f895164553bb45 definitions.zip history.zip
```

The extended check matches all three page digests, the sizes of the 560, 26 and 41 guide populations, all six focused guides and the historic zero-response record for §101. The verifier never contacts the network. The separately retained acquisition and execution logs are outside this public packet.
