# Reading the retired-list alternatives in Title 10 §7346

These are **unreviewed historical drafts**. The question is whether the obligation includes the existence of a retired list or speaks of a particular list. The archive preserves both positions. It supplies no controlling interpretation, effective edition, verified proof, or eligibility for training or evaluation.

## Compare the drafts

| Directory in `drafts.zip` | What it contains | What is still open |
| --- | --- | --- |
| `b/` | A request covering both numbered items, the initial linking proposal, two draft mappings, two records of a literal occurrence and two Lean fragments | The later proposals retain six unresolved source issues each. The required context was unavailable. |
| `c/` | The two earlier Lean fragments for the retired warrant officer provision | Each linked report retains 24 unresolved entries. |

In each pair, `de_dicto.lean.DATA` places the obligation before the existential binder for the list. In `de_re.lean.DATA` the binder comes first. Inspect where the other terms occur as well. Moving a binder can affect the scope of predicates such as `RetiredList`. The fragments use their original interpretation environment and are stored as data. The verification command only reads them.

The first linking proposal has four proposed occurrences and five unresolved issue entries. Each subsequent mapping draft has 11 source entries and 57 typed targets. Nine targets have proposed text links. The other 48 record authored structure. The anchors use half-open Unicode character offsets in the archived text. In (b), the local text at characters `[240, 255)` and UTF-8 bytes `[242, 257)` is “warrant officer”. Both lexical records concern that same occurrence. Neither establishes a second use, resolves a definition or selects a reading.

## Verify offline

Save the four files from one revision together. Review `verify.py` and run it with Python 3.10 or later. It uses the standard library and leaves archive contents in memory.

```sh
python3 -I -B verify.py e59e3096d9f9e10d5640c55a850889c6d0ea5ddb8155d3074fc50e3089667edd
```

The index records the original and distributed hashes. Only the two mapping drafts needed local path substitutions, two each. Their original absolute paths have been replaced by one-way identifiers. Treat the stored file references as historical information.

To check the original reports as well, save the [earlier inventory on GitHub](https://github.com/endomorphosis/lift_coding/tree/5d084fd62c77d153392092918c22a2afd72e72ec/docs/reconciliation/usc-structured-drafts/structural-history-v1) or [the matching inventory on Hugging Face](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/11f45a9f45c1d80de477253656152bf5c53a84fe/experiments/20261226-usc-constitution-structured-history-v1) in a separate directory named `earlier`. Only its `index.json` and `drafts.zip` are needed.

```sh
python3 -I -B verify.py e59e3096d9f9e10d5640c55a850889c6d0ea5ddb8155d3074fc50e3089667edd earlier
```

Five earlier reports refer to four distinct Lean bodies. Two runs retain the same (b) de dicto formula with different provenance. The reader follows the exact report identifiers to match each prebinding draft with its later rows. It verifies the source coordinates and both directions of the proposed links. The report hashes identify the original records. The distributed copies retain portable substitutions from the earlier release. A successful check establishes these file and record relationships only.
