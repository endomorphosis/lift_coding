# Compact LegalIR checkpoint replay

The [frozen release](https://huggingface.co/Publicus/legal-ir-autoencoder/tree/c50aa3957d5b6b6b9c7fdde1b500ae1eb2c5821c/releases/20261226-compact-legalir-replay-v2) records two ways to train a small decoder for two updates. [The training notes](USAGE.md) describe the fictional examples and the measured losses. [The file inventory](states.json) includes each checkpoint, the optimizer observations and the exact source revisions.

## Repeat the comparison

Start in a private directory with the files in this GitHub folder. Copy `index.json` into a fresh `pair` directory. Download [payload.zip](https://huggingface.co/Publicus/legal-ir-autoencoder/resolve/c50aa3957d5b6b6b9c7fdde1b500ae1eb2c5821c/releases/20261226-compact-legalir-replay-v2/payload.zip) there. Confirm these digests before running the commands.

| File | SHA-256 |
| --- | --- |
| index.json | 5285aad38ce0776544272042e009321c117697f8e969f2efe371433cda784829 |
| payload.zip | 53bc3512d87d5d54abae2e5e97066d9ec29925f807b18b4a64d541174ade880f |
| lossless_bundle.py.txt | 32bcdfacc53eb772c14fe10cd1a57368ca7ef9fec9f07f8eed9a2f855883dfb8 |
| verify.py.txt | 4da63dac4f67bf348c1a92a36aaf332bfa5e013fa76b358b90c52d296c6d63d5 |

    sha256sum pair/index.json pair/payload.zip lossless_bundle.py.txt verify.py.txt
    python3 -BIS lossless_bundle.py.txt pair 5285aad38ce0776544272042e009321c117697f8e969f2efe371433cda784829 53bc3512d87d5d54abae2e5e97066d9ec29925f807b18b4a64d541174ade880f --restore extracted
    python3 -BIS extracted/verify.py.txt --restore example

Both output directories must be new. The checker confirms four recorded optimizer updates and identical final weights and optimizer state. It checks the saved results offline without loading the model. This test establishes reproducibility on two fictional training rows. It provides no estimate of translation quality on U.S. law.
