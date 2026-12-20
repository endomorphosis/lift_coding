# Reproduce the current U.S. Code decoder studies

Start in a trusted checkout of this repository. The [selection](autoformalization-cohort.json) binds each role to one release in the [recovery catalog](autoformalization-catalog.md). Use the same Git commit on every worker. The pair of studies uses revision 10 of the population. Models from revision 9 are archived for recovery only. They saw examples excluded by the current split.

## Check the exact selection

These Python 3.12 commands need only the standard library. Use a fresh private directory on a persistent disk. The first command reads local metadata. The second downloads missing files from nine immutable public commits. The third repeats all file and relationship checks offline. Keep the directory path stable. A report records absolute local paths and should stay private.

```sh
python3 -BIS scripts/autoformalization_cohort.py
python3 -BIS scripts/autoformalization_cohort.py ./study-v10 --fetch --out download.json
python3 -BIS scripts/autoformalization_cohort.py ./study-v10 --out offline.json
cmp download.json offline.json
```

Rerun the download command with a fresh report path after an interruption. The tool refuses to overwrite a report, replace a conflicting payload or follow a redirected delivery path. A successful download covers 230 files totaling 285,813,343 bytes. Use the returned `directories` and `roles` for downstream readers. No worker needs to remember a sequence of shell exports.

The nine roles comprise the previous and current maps, the source-span evidence, the class proof archive, the passive lookup and two passive proof archives, and the two current model archives. The offline check compares the pinned bytes and Git blob IDs, validates the release links, checks disjoint rank assignments and joins the original training evidence by rank, coordinate, source text hash and proof-record hash. It also checks each training direction and both negative alternatives. The passive check decodes the typed action codes and verifies the recorded separation names. It reads the archive as data. It runs no downloaded code.

| Fit subset | Unique spans | Directional examples | Conditional named goals |
| --- | ---: | ---: | ---: |
| Classes | 295 | 590 | 1,770 |
| Passive clauses | 807 | 1,614 | 10,543 |
| Total | 1,102 | 2,204 | 12,313 |

The complete checked records include 3,276 historical positions. Of these, 192 are assigned to internal development, 170 to a sealed reserve and 1,812 remain excluded, in addition to the 1,102 fit positions. The separate [source review](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/ef042279e26f82f4fd8ce1778c888df8850d3490/experiments/20261220-ipfs-uscode-training-cache-map-v10) describes the stronger split, reversible text checks, coordinate system and 76,664 candidate review positions. Follow its instructions to replay the full XML correspondence and grouping. For full tensor inspection use the model archives' reviewed offline verifier with the independent index digests in the selection. This tool does not import Torch, run Lean, authorize training or select a winner.

## Why revision 10 matters

The [GraphRAG source](https://huggingface.co/datasets/justicedao/ipfs_uscode/tree/91ca1838853ac82d7a12dd4ab47d9686f47667f9) and [House 119-102 XML](https://uscode.house.gov/download/119-102.html) are separate artifacts. Joining by every possible outer section caught seven previous fit positions whose parent also contained a validation or canary observation. Another passage's prefix crossed a paragraph boundary. Holding whole affected groups and checking token collisions removed 28 fit, four development and four reserve positions. The models below started from scratch with vocabularies built only from the remaining fit examples.

Only 48,174 of the 62,931 GraphRAG entries passed the earlier identifier and section digest comparison. A broader, lossy normalization locates candidates for all entries. It can discard cross-references and other legally significant content. Its purpose is to detect possible overlap. It cannot resolve identity, applicability, omissions or legal meaning. The model scores cover local decisions from a selected subset of TRAIN.

## Matched GPU results

Each seed started one control and one comparison from identical parameters with matching batch order. Each arm trained for 32 epochs on a local NVIDIA GB10. The control used bidirectional reconstruction, alignment and coverage. The comparison added the exact expected reward over three sequences tied to proof-cache alternatives. It included EOS and assigned zero reward to each distractor. No new Lean search was performed during training. The checkpoints and optimizer states are available for [classes](https://huggingface.co/Publicus/legal-ir-autoencoder/tree/6febde0c06aeff2a47d050ff796ba02dab40bbc1/experiments/20261220-ipfs-uscode-classes-gb10-split-v10) and [passive clauses](https://huggingface.co/Publicus/legal-ir-autoencoder/tree/af0d072708c467b24c17b383e4564432aa2908c5/experiments/20261220-ipfs-uscode-passive-gb10-split-v10).

Each count below requires correct direct predictions in both directions on the same development example. Passive decisions require the relation and polarity going forward and the exact cue and polarity in reverse. They exclude arbitrary proof style. The model retains the rest of the sentence through a fixed carrier. These are internal measurements with earlier grammar design exposure. Seeds reuse all examples.

| Task | Seed | Control | With reward | New correct | Previously correct lost |
| --- | ---: | ---: | ---: | ---: | ---: |
| Classes, 40 examples | 1729 | 22 | 19 | 0 | 3 |
| | 2718 | 23 | 23 | 0 | 0 |
| | 3141 | 23 | 23 | 0 | 0 |
| Passive, 152 examples | 1729 | 140 | 143 | 6 | 3 |
| | 2718 | 131 | 130 | 2 | 3 |
| | 3141 | 144 | 128 | 0 | 16 |

**Retain the controls as experimental baselines.** Neither reward arm improved every seed. All six runs per task missed its single negative development example. Reapplying deterministic extraction rules reproduced the reference labels on 40 and 152 examples respectively. That establishes consistency with the source of the labels. It offers no independent legal validation.

The [detailed observations](autoformalization-development-v10.json) include both cycle counts, teacher-forced negative log likelihood in nats per target token, intervention results, raw trace hashes and checkpoint hashes. Every class model recovered the text in three cases despite an incorrect forward prediction. A cycle loss alone can disguise a changed interpretation. None of the four minority class examples was exact in both directions. Removing the copy path or zeroing the output head on isolated copies reduced two joint successes to zero on the eight-example class probe. In the passive task, hiding the marker tokens still allowed two reward models to get over 120 joint successes, so contextual shortcuts need testing. The current comparison gives no causal evidence that a proof length penalty helps. A length experiment must hold the proposition and required facts fixed, reject omissions first and compare only supported alternatives.
