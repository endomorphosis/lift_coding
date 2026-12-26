# Restoring the experimental LegalIR checkpoints

The [model release](https://huggingface.co/Publicus/legal-ir-autoencoder/tree/a73811b9eb87f6e885f5cfc9118be63b1d7c6fd1/releases/20261226-recovered-legalir-training-states-v1) preserves 64 distinct state files from the [recovered studies](../calendar-training-recovery-v1). Follow [the archive guide](USAGE.md) for the scope of these experiments. [states.json](states.json) maps each of the 66 original names to its digest and study records. [lineage.json](lineage.json) identifies input weights and saved parent files.

## Reproduce the byte checks

From this GitHub directory, copy `index.json` and download `payload.zip` from the pinned release into an empty directory called `pair`. Confirm both hashes. The two output directories below must be new and inside a private directory you control.

| File | SHA-256 |
| --- | --- |
| index.json | 4952b8229ea13c0ab19e5f25401efcc9983f1b54cf6210538a749e7a97a50694 |
| payload.zip | 25d6b57b8588ccc366f5eb6e02bc90c0e861d24bc159ae301ed3605204b069e4 |
| lossless_bundle.py.txt | 32bcdfacc53eb772c14fe10cd1a57368ca7ef9fec9f07f8eed9a2f855883dfb8 |
| verify.py.txt | 397edf5bfc4738e349bb90aa20addead19833d74d26ab7e8a98ff6a262207cfb |

    sha256sum pair/index.json pair/payload.zip
    python3 -BIS lossless_bundle.py.txt pair 4952b8229ea13c0ab19e5f25401efcc9983f1b54cf6210538a749e7a97a50694 25d6b57b8588ccc366f5eb6e02bc90c0e861d24bc159ae301ed3605204b069e4 --restore extracted
    python3 -BIS extracted/verify.py.txt --restore recovered

The final command checks the 46,322,666 unique bytes, the model and optimizer pairings and the repeated filenames. No checkpoint is loaded into a runtime.

## Interpret the recorded parents

All 19 classifier and ranker files refer to parents in the archive. Five files embed their original source checkpoint. Serializing each embedded object as compact sorted JSON reproduces the parent file exactly. Sixteen further input digests were recorded for training states that the fit code built in memory. The fit code saved the final outputs. The original digests are preserved for comparison and do not establish the existence of 16 additional saved models.

All numerical results retain their historical experiment scope. Recovery confers no new approval for training, legal use or promotion.
