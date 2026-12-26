# Recover historical autoformalization states and Lean caches

Two archives preserve material from experiments on U.S. legal text. Start with the [earlier Lean drafts](../legacy-lean-v1/). Use this directory to recover the state files or investigate which cache entries have a corresponding artifact. Both Hub archives were downloaded anonymously and checked byte for byte.

The model archive holds 245 distinct files from 2,265 observations. Its two October head-probe states are unqualified. The other files include initializations, fixtures and deliberately altered controls. The cache archive preserves 65 records. Of 420 module entries, 366 point to test stand-ins, 32 point to files with Lean headers, and 22 lack output. No entry receives proof credit or legal authority here.

Use the [offline checker](verify.py) from this Git revision with Python 3.10 or later on Linux. Run it in this folder with the downloaded data in two separate directories. It verifies identities without importing Lean code, unpickling tensors or contacting a service. The two checks below confer no permission to execute a recovered artifact.

## States and controls

[Usage and limitations](states.md) · [File index](states-index.json) · [Pinned Publicus release](https://huggingface.co/Publicus/legal-ir-autoencoder/tree/a60f715b4ffddc1b0d5af2f0f3ef8542e956fdfc/experiments/20261226-legalir-recovered-state-controls-v1)

Download the [index.json](https://huggingface.co/Publicus/legal-ir-autoencoder/resolve/a60f715b4ffddc1b0d5af2f0f3ef8542e956fdfc/experiments/20261226-legalir-recovered-state-controls-v1/index.json) and [payload.zip](https://huggingface.co/Publicus/legal-ir-autoencoder/resolve/a60f715b4ffddc1b0d5af2f0f3ef8542e956fdfc/experiments/20261226-legalir-recovered-state-controls-v1/payload.zip) into a directory named `states`. The index is byte-identical to `states-index.json` here.

```sh
python3 -I -B -S verify.py states --index-sha256 218e0d575aa6c6c95fdd98c16186726f590abad3109633a208fdae3403a8f3a5
```

| File | Bytes | SHA-256 |
| --- | ---: | --- |
| index.json | 181,002 | `218e0d575aa6c6c95fdd98c16186726f590abad3109633a208fdae3403a8f3a5` |
| payload.zip | 12,582,885 | `bd96584bf7fdf864bc7b5799f91402724646a0f2c2e2ff9510675b3c90f77c98` |

## Lean cache records

[Usage and limitations](direct-lean.md) · [File index](direct-lean-index.json) · [Pinned Publicus release](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/a23dbf9dff06919a096a263064e00b63b9c9d39d/experiments/20261226-legalir-legacy-lean-caches-v1)

Download the [index.json](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/resolve/a23dbf9dff06919a096a263064e00b63b9c9d39d/experiments/20261226-legalir-legacy-lean-caches-v1/index.json) and [payload.zip](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/resolve/a23dbf9dff06919a096a263064e00b63b9c9d39d/experiments/20261226-legalir-legacy-lean-caches-v1/payload.zip) into a directory named `direct-lean`. The index is byte-identical to `direct-lean-index.json` here.

```sh
python3 -I -B -S verify.py direct-lean --index-sha256 acb6521df7f5ab85402e136059ac37fc62337ba86d24df80215b3ceb3b9b11e8
```

| File | Bytes | SHA-256 |
| --- | ---: | --- |
| index.json | 147,195 | `acb6521df7f5ab85402e136059ac37fc62337ba86d24df80215b3ceb3b9b11e8` |
| payload.zip | 2,508,616 | `f7d15efc6fc8048031fea437edd500727bcc7f8b3b8d32840c367ccc45fba0f0` |

To verify all 37 earlier Lean sources, add `--source-zip ../legacy-lean-v1/drafts.zip` to the second command. Add `--restore NEW_DIRECTORY` to either command to recover read-only files beneath a trusted parent. Keep the ZIP and index together. The public reader hash is `0cbf7f8f342c1187c7cf0b83d16e9a8c9fe83c54010a4923913f5cfe5cdd1491`. [Machine-readable release links and verification results](releases.json).
