# Constitution V5 paired replay

The 24 existing V4 checkpoints were frozen for this comparison. V5 changed which next bytes the decoder could emit on the rule-producing leg. Both orders always use the actual generated intermediate as input to the next leg. A malformed or empty output is still recorded. This is an experiment over controlled CR1 proposals for 251 intervals in 139 paragraphs. There is no independent held-out score, legal approval, statute coverage claim or new training run.

## Decision

Retain the baseline for comparison. The restriction helped syntax while worsening reconstruction and omissions. All twelve final configurations still recovered 201 of 206 fitting intervals in both directions, including the 198 eligible after collision masking. All scored zero joint matches on the same 45 previously inspected development intervals. No model or checkpoint was selected using this comparison.

For the 12 final configurations and 45 development items, the independent post-generation check found 22 of 540 complete valid rule bundles before and 424 after. It requires letters for identifiers. The generation constraint also allows digits, so the two predicates differ. Whole-bundle structural matches rose from 8 to 12. Seven more reference lines went missing, rising from 249 to 256. Extra lines fell from 141 to 86. Compared with the baseline, the text-to-rule edit distance improved on 107 pairs, worsened on 403 and tied on 30. These are repeated model observations on 45 items.

| Emission | Reference bytes | Baseline generated | V5 generated | Baseline byte edits | V5 byte edits |
| --- | ---: | ---: | ---: | ---: | ---: |
| Text to rules | 66,216 | 76,404 | 318,188 | 79,931 | 297,059 |
| Return to text | 80,616 | 109,484 | 118,959 | 106,863 | 114,361 |
| Rules to text | 80,616 | 114,920 | 114,920 | 106,212 | 106,212 |
| Return to rules | 66,216 | 78,593 | 334,254 | 82,159 | 310,921 |

Distances are unit-cost Levenshtein distances on bytes without EOS. Insertions can push a distance above the reference length. Exact transport requires both complete byte sequences and both EOS flags. A short or omitted rule cannot earn exact credit. Tape bytes measure a concrete encoding of proposals and returns. They measure neither proof complexity nor legal quality.

## Evidence

Three seeds and four arms each contribute two checkpoints. Six disabled-copy controls produce 30 configurations in total. The inherited proof-only edits concern three auxiliary policy matrices and preserve the decoder. Their recorded payments concern synthetic proof scenarios. The reader checks prices and coverage separately from transport. It never interprets a bit of transport credit as a proof.

Lean replay of both orders covers 15,060 cycles, plus 1,506 separate constructed calibrations and 28 damaged inputs. There are 3,314 successful cycles in each order including fitting examples and earlier checkpoints. A return-only test would have accepted 95 additional text-first and 33 additional rule-first cycles with a failed intermediate. None counts as a joint success. Each successful, eligible bilateral observation receives the reciprocal of one plus its two combined tape sizes. Identity, source position, proof and collision checks remain separate.

The independent CPU computation used double precision. It examined 8,722,386 observed token positions following the GPU prefixes. The two distinct first divergences were in rule-first returns on fitting rows, with a bad intermediate and an earlier wrong byte already present in each. The first wrong return bytes were at zero-based positions 5 and 0, preceding the disagreements at 362 and 131. A free CPU run had 8,723,472 positions. Exact numerical equality is not claimed.

## Reproduce the readback

Download all seven files from the same release directory at its immutable revision. Obtain the expected SHA-256 values of index.json and verify.py.txt from a separately trusted release record. Verify the reader before running it. With Python 3.12, run `python3 -BIS verify.py.txt EXPECTED_INDEX_SHA256` in that directory, replacing the final argument with the trusted index digest.

The script uses standard-library modules, reads the ZIP in memory, verifies the stored inventory and canonical ZIP bytes, and checks the decoded inputs. It rebuilds the source partitions and masked payment panel, reconciles original and constrained emissions with the numerical witnesses, checks the prefix grammar, replays bidirectional tapes, and checks the exact recorded Lean outputs and process closure. It emits a compact JSON result. It does not execute archived code, recompile Lean, load model weights or rerun training.

The ZIP includes a copy of ledger.json as index.json. That logical index records the original and stored hashes for the members. The top-level index authenticates the seven-file distribution. The supplied `InspectCopyCycle.lean` extends the V29 tool with the rule-first mode. The retained transcript used the V29 object set and this exact inspector. The V4 comparison inputs are retained by hash. The models and optimizer state are already published in their original release.

The frozen weights are in [the V4 model archive](https://huggingface.co/Publicus/legal-ir-autoencoder/tree/6f7188ce1de846f7d1d1f6d5af01ccb2377022ee/experiments/20261226-ipfs-uscode-packed-constitution-bytes-gb10-v4).

The comparison uses [the V4 baseline](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/562e04a72466c7f716f5409cd1c14898dd4bc65e/experiments/20261226-ipfs-uscode-constitution-byte-judgment-v4) and [Lean 4 sources and receipts](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/4009a47ab085b47fc8e6b059dc193c7f63d38388/experiments/20261226-ipfs-uscode-logic-library-v29).
