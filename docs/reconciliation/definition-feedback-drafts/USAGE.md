# Source history for paired definition feedback

These two inert Lean drafts capture the development of the definition comparison checks in [IPFSLogic 0.31](https://github.com/endomorphosis/ipfs_datasets_py/tree/07d68980cc5605efc21654a56b3e5095560dc36b/ipfs_datasets_py/logic/autoformal/lean). Both were submitted as `LocalChecks.lean`. The metadata preserves their separate job identifiers, byte hashes, compiler status, resource release, output digests and first lines of errors.

| Draft | Original result | Interpretation |
| --- | --- | --- |
| `prooftwina.lean.DATA` | Exit 1 with six compiler errors | Rejected. The errors included a missing direction of an equivalence, invalid projections and type mismatches. |
| `prooftwinb.lean.DATA` | Exit 0 with 215 empty axiom dependency reports | Corrected combined diagnostic. Do not add its counts to the later release. |

The [proof archive](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/3cc89bae55e5cb7ea3de68287035a3fc599a99a5/experiments/20261226-ipfs-uscode-definition-feedback-v1) records grades on conditional definition pairs. The [GPU experiment](https://huggingface.co/Publicus/legal-ir-autoencoder/tree/bf61e1eaeaaf6e4b95dd578ca483ee7641367c44/experiments/20261226-ipfs-uscode-packed-definition-feedback-gb10-v1) records a structured model's decisions on those inputs. The two real subsets are from the training partition. Neither these files nor the earlier tests supply a legal interpretation or demonstrate generalization to unseen statutes.

## Offline verification

Obtain an independent digest of this release's `index.json` and verify the digest of `verify.py.txt` before reading and running it. Run with Python 3.11 or later. The first command checks all six history files. The second also reads both original releases from local directories. Supply the 332 files of the proof archive and the original two model files, `index.json` and `payload.zip`. Preserve subdirectories and file names.

```sh
python3 -BIS verify.py.txt "$HISTORY_INDEX_SHA256"
python3 -BIS verify.py.txt "$HISTORY_INDEX_SHA256" --proof "$PROOF_DIR" --model "$MODEL_DIR"
```

The second command checks the two independent release indexes, all 135 model members in memory, and the model's reference to the exact proof index. Both commands work offline. They neither compile Lean nor execute any checkpoint or historical file.
