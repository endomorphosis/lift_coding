# Recover the exact proof, decoder and development records

Use the standard Python 3 library from this trusted checkout. The first command resolves immutable metadata. The second downloads missing files anonymously into a private directory on persistent storage. The third repeats verification offline.

```sh
python3 -BIS scripts/autoformalization_experiment.py
python3 -BIS scripts/autoformalization_experiment.py --fetch "$HOME/uscode-study"
python3 -BIS scripts/autoformalization_experiment.py "$HOME/uscode-study"
```

Pass [the same selection](autoformalization-experiment.json) to another agent via `--selection` and use the same revision of the [catalog](autoformalization-catalog.md). A second agent can verify those files without choosing checkpoint paths or assembling shell variables. The command checks each file against a trusted catalog receipt, including compressed bytes. It compares both copies of the training pairs and reward alternatives, the exact passage and group assignments, all nine final tensor identities, both checkpoint boundaries, and the model assigned to each saved prediction file. No remote code, model loader or Lean subprocess runs. For deeper verification, first review each archive's own verifier and its published hash. Its instructions are in USAGE.md.

| Role | Location | SHA-256 of index.json |
| --- | --- | --- |
| Fit proofs | [807 fit positions](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/27d3a1bd666164c4e123e2284699394e9a892b0b/experiments/20261220-ipfs-uscode-conjunction-proofs-v1) | `5f4ca23b408bae615bb607568bf75b48e5e3e40d7ff749812ab935e88838a593` |
| Model states | [Nine models, 18 epoch snapshots](https://huggingface.co/Publicus/legal-ir-autoencoder/tree/fae8c4c767635ad5b2bc5c168959eda5e9471712/experiments/20261220-ipfs-uscode-conjunction-gb10-v1) | `c939861e7a388eb00f1ab375d9d44adae99019f5d3e209ff144a9bee9fea3494` |
| Predictions and Lean builds | [152 development positions](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/c487383a89839c5fb3b08a5782b4ba8f0dd14617/experiments/20261220-ipfs-uscode-conjunction-development-lean-v1) | `2f94db7a4843a57b137dc22c412da6285dc06b86891a391d85ff0b505aa189ab` |

The [shared source grouping](autoformalization-cohort.md) separates the 699 fit groups from the 132 development groups in this study. Other studies can share those groups and must preserve their assignment. The original private training checkout was `3613cd91098364f75a241aa77c92376aeb7ef7a9`. The identical [two-file CUDA patch](https://github.com/endomorphosis/ipfs_datasets_py/commit/8445514eccfcbcafcdf9701062dce8a292df8b50) passed 100 local tests at integration. A new training run would need its own source binding.

## Controlled reward

Each seed starts three 51,276 parameter models from identical tensors on one local NVIDIA GB10 GPU. Each performs 832 updates and preserves recovery files at epochs 16 and 32. The supervised control uses reconstruction, alignment and coverage. The equal and compact arms also maximize the exact expected reward on nine competing token sequences including EOS. The compact utility for a supported sequence is twice the reciprocal of the sum of two ratios. Each ratio divides the rendered byte length by the shortest supported length of that part. The two parts are the proof and the proposition. The short partial claim and both contradictory claims always get zero. The original statute's words are outside the length objective.

## Do the shortest answers preserve both required fields?

This cache records a development experiment on weak annotations of [ipfs_uscode](https://huggingface.co/datasets/justicedao/ipfs_uscode/tree/91ca1838853ac82d7a12dd4ab47d9686f47667f9). It uses 152 positions in 132 grouping components from TRAIN. Each direction has 150 distinct inputs. A context carrier retains the wording outside a small set of predicted fields. At 136 positions some original text precedes the local interpretation. There is one negated example, nine with paired predicates, and only one labeled obligation. The sample cannot establish generalization or a correct legal reading.

The [nine GPU models](https://huggingface.co/Publicus/legal-ir-autoencoder/tree/fae8c4c767635ad5b2bc5c168959eda5e9471712/experiments/20261220-ipfs-uscode-conjunction-gb10-v1) trained separately on 807 fit positions. No development or reserve update occurred. The [development labels](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/bbea3b2848bbf8fcd5357e35c2d824849b7854f2/experiments/20261219-ipfs-uscode-passive-contrast-proofs-v1) in segment00 were intersected with the [v10 split](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/ef042279e26f82f4fd8ce1778c888df8850d3490/experiments/20261220-ipfs-uscode-training-cache-map-v10). The original contrast archive includes a separate reserved segment. No reserve position enters these 152 positions or the scoring.

## Free generation

The primary measure requires the assigned relation and polarity and the exact reverse cue and polarity on the same item. Lossless delivery of the unchanged carrier earns no separate credit. Reapplying the labeling grammar recovers 152 of 152 by construction here.

| Seed | Reconstruction control | Equal support | Compact reward | Both reward arms correct | Compact gains | Compact losses |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 1729 | 135 | 138 | 138 | 134 | 4 | 4 |
| 2718 | 126 | 129 | 130 | 126 | 4 | 3 |
| 3141 | 126 | 137 | 134 | 131 | 3 | 6 |

The compact reward always selected 14-byte proofs on the common correct subset. It shortened 93, 63 and 125 proofs and 75, 77 and 70 statements. Its forward token loss was higher for every seed, including presentation choices. All models missed the actual negated case. On 90 paired polarity probes with 89 distinct call sets, none both flipped polarity and preserved its forward predicate. No model qualifies for promotion. The reverse input already includes the requested polarity. Failure there is also material.

The strong +6 intervention on two output biases led to 203 outputs with no sign token across 1,368 repeated model-position observations. Every edit was temporary and each model's original weight digest was checked after restoration. Closed-language ranking, ablations and interventions reuse the same positions. No additional independent example follows from them.

## Lean checks

Ten local Lean 4.34.1 builds cover 2,311 distinct named statements with empty axiom reports. The 304 key and piece checks bind context. Of 1,429 distinct forward variants, 661 match and 768 have a proved negation. Of 578 reverse variants, 149 match the given subject and cue and 429 have a proved mismatch. This includes predictions from all four channels and three bias probes. The checker deduplicates at fixed source and action. Invalid outputs remain failures and do not receive a theorem. Refutation checks, literals and reverse equality proofs do not count as successful forward proofs. No assumption about a statute's validity or applicability is proved.

## Archived verification

Review verify.py.txt, then run `python3 -BIS verify.py.txt INDEX_SHA256` from this directory with the independently supplied SHA-256 of index.json. It checks the source membership, input and weight identities, caller receipts, constrained choices, free outputs, cycles, interventions and measured lengths. It rebuilds the Lean text and compares the archived sources, object hashes, process observations and exact named axiom reports. This offline check executes neither the neural model nor Lean. Tool and evidence paths in the public native receipts are reduced to basenames. Logs retain original digests for comparison. Native child observation was sampled and makes no kernel-containment claim.
