# U.S. Code conditional drafts and translation experiments

[Compare drafts offline](reconstructions.html) · [File inventory](paths.tsv) · [Per-run counts](scores.json) · [Exact returns with a different first draft](roundtrip-differences.tsv)

This collection preserves 13 research releases from 20 December 2026. It includes the saved Lean projects, earlier proof attempts, counterexamples, model inputs and intermediate translations, including predictions that failed. The readings use explicit assumptions. Neither a proof under those assumptions nor a successful reconstruction establishes the legal meaning of a provision.

## Inspect an example

Save `reconstructions.html` and open it in a browser. It works offline as a single file. Choose a method and a direction. The drop-down filter can find failed predictions or cases where the first step differed and the return still matched. The figures above the selected example always refer to its entire experiment.

For example, open `usc15.xml:21569:0` in **Wide 32 / balanced / free**. The source uses “must”. The guard reference projects it to “shall”. The first draft uses “must” and agrees with the full reference. Comparing it only with the projected reference hides that distinction. For the reverse trip, switch to **Term → text → term** and inspect both the wording and the final term. An exact return can coexist with a change in wording.

For a second example, choose **Numbered feedback / ordinal-ce / free**, switch to **Term → text → term** and search for `usc46.xml:5762:0`. The reference has one occurrence of “terms have been approved”. The draft repeats it. The next step returns to the exact same term, losing the evidence of duplication. This is why the viewer keeps the first step.

These are previously observed development data. The 161 guard examples are included in the 461 full examples, matched by occurrence ID, wording, full term and cluster. In 38 of them the projected term differs from the full term. All equality comparisons use exact UTF-8 content with punctuation and whitespace retained.

## Recover the original paths

Download the three ZIPs, `paths.json`, `scores.json` and `pilot_review.py` into the same folder. Python 3.10 or newer needs only its standard library. Run the following commands there. The restore destination must be a new directory under an existing parent that you control.

```sh
python -IBS pilot_review.py
python -IBS pilot_review.py --cases usc15.xml:21569:0
python -IBS pilot_review.py --summary
python -IBS pilot_review.py --restore recovered
```

For the complete download, check the hashes and run the included controls.

```sh
sha256sum --check SHA256SUMS
python -IBS test_archived_cases.py
```

| Download | Contents |
| --- | --- |
| [clauses.zip](clauses.zip) | Guard feedback, balanced guards, numbered clauses and numbered feedback |
| [readings.zip](readings.zip) | Nine other pilot releases, including cross-references, concurrent actions, grounding and polarity |
| [model-drafts.zip](model-drafts.zip) | Source and toolchain snapshots from the model repository, model evaluation outputs, manifests and settings |
| [paths.tsv](paths.tsv) | Every original relative path, byte length, SHA-256 and fixed upstream download URL |
| [paths.json](paths.json) | Per-archive and per-file checksums, complete release names and Git blob identities |

The two dataset archives preserve all 1,275 original paths across the 13 inventories, including the inventories and two prior parts. These include 210 Lean files and eight TLA+ modules with eight matching configurations. Filenames in this guide use the shorter experiment names. For instance, `numbered/full/development` means `dataset/releases/20261220-uslm-numbered-39ac6b75/full/development`.

The model archive holds 1,267 original source and build paths, including 1,223 Lean files, six gzip-compressed Lean files and 38 toolchain or Lake settings. Their locations preserve which versions belonged to each experiment. All 1,229 source locations match 246 distinct texts in the earlier [two-host source index](https://github.com/endomorphosis/lift_coding/tree/3e5ae655ba99a5e382a1223a0636e512363d7bd9/docs/reconciliation/uscode-constitution-drafts/search-032-v1). The current collection also includes 116 evaluation, lineage and related files from eight model inventories. Seven model releases have the same name as a dataset release. The eighth, `copy-addresses`, is a separate experiment.

The other 53 files are parameters kept on Hugging Face. The inventory lists their original URLs with `archive=upstream`. If you downloaded those files, put their original `releases/...` hierarchy under a directory and check them there.

```sh
python -IBS pilot_review.py --external /path/to/model-copy
```

The reader checks hashes before restoring anything. It validates archive membership against the original 13 dataset and eight model inventories and recomputes the development counts. It never imports an archived project, runs a model or checks a theorem. Treat the three historical `.olean` files as data. Rebuild from trusted source using the intended toolchain before attempting any proof replay. The saved observations cannot substitute for original review credentials.

## Read the results

Each of the 46 method rows has its own denominator. Repeated source IDs, parent comparisons, ablations and search methods overlap. The measurements count recorded predictions, including failures. A dash in the viewer means the method has no recorded return step.

- **First step exact** compares the direct prediction with the reference for the chosen direction.
- **Exact returns** counts returns to the starting input, regardless of the intermediate value. The return input hash must identify that exact intermediate draft.
- **Via a different draft** counts exact returns whose intermediate value differs from the chosen reference. It measures a difference in stored bytes. It does not classify a legal error.
- **Both directions** requires direct text-to-term and term-to-text predictions to match independently. Each direction starts from its reference.

For the wide balanced free decoder, 64 of 161 direct encodings and 55 direct decodings matched. Both matched on 44 rows. There were 46 exact text returns, including two through a term different from the projected reference. There were 61 exact term returns, including 17 through different wording. Across the exposed traces all five text returns through different terms agree with their respective full terms. They involve two source IDs. The 112 reverse-direction differences include repeated trials.

The original warm numbered guard file has a `wrong_but_cycled` flag. Comparing bytes directly gives different results on 40 direction and method observations. The original values remain available. See the `legacy_flag` and `legacy_difference` columns in [scores.json](scores.json). Only methods with a return protocol have return fields. Each comparison points to the corresponding historical report by its position in `SCORES` in the reader and its original name. The concise pair uses the ranked forward prediction and concise reverse prediction. Extra ablations without a separate report still appear in the totals. No held-out accuracy, legal approval, training decision or benchmark promotion follows from these comparisons.

## Original public snapshots

- [Publicus dataset](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/65adb29617f5356c71706c0bdf8af684a41d7383/releases)
- [Publicus models](https://huggingface.co/Publicus/legal-ir-autoencoder/tree/bf61e1eaeaaf6e4b95dd578ca483ee7641367c44/releases)
- [Earlier USLM observations and source files](https://github.com/endomorphosis/lift_coding/tree/e7f54e7862bb6928a69cb75428917c6f83118cf7/docs/reconciliation/uscode-constitution-drafts/uslm-observations-v1)
- [Source crosswalks and unsigned review inputs](https://github.com/endomorphosis/lift_coding/tree/e7f54e7862bb6928a69cb75428917c6f83118cf7/docs/reconciliation/uscode-constitution-drafts/crosswalks-v1)
