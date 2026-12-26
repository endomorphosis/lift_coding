# Recovery of the October parent occurrence adapter

The [earlier audit](../source-chain-v1/) compared 455 source claims with Git. It matched 454 and reported one missing pre-commit version. The [six files](archive/) here are byte-identical to the [Publicus recovery](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/c3df686d55758287556be3e19a747e8aae2d2b5a/experiments/20261226-ipfs-uscode-source-chain-adapter-v1). They supply the earlier 31,354-byte adapter and its 32,408-byte test file as historical text. The directly matched Git count stays at 454. All 455 claims now have an exact source match across Git and the recovery.

The 14 reversible edits reproduce the source hashes recorded before [the October commit](https://github.com/endomorphosis/ipfs_datasets_py/commit/651322cb00f166191c2b904e67b2b666351f8b18). The reviewed version added another source pin and checked input limits before full serialization. Keep those changes in place. Both historical manifests refer to the same 4,941 records. That agreement does not authenticate a past execution or establish legal meaning.

## Verify the recovery

From a trusted checkout, run the following commands in this directory. The reader does not import the two historical files. The [guide](archive/USAGE.md) also explains how to verify both published manifests and the two later source files, or restore the earlier texts into a fresh directory.

    printf '%s  %s\n' 754e0e26a9226542022d0e02f4eb8789edda3049d1485f9a2fef31c84622c6fe archive/verify.py.txt | sha256sum -c - &&
    python3 -BIS archive/verify.py.txt archive d1e59c2c64bff3ba6b70312e91b00ebe6560a074c9a04728a489f260ff68dd74

| File | Bytes | SHA-256 |
| --- | ---: | --- |
| [USAGE.md](archive/USAGE.md) | 3133 | 149ee9f16653cd550d66085b1c4e12ff5cd12587f545bf6e2584444796d7f680 |
| [adapter.py.txt](archive/adapter.py.txt) | 31354 | d8f3c96440ece17e04a82a45fb45851631b94234f739fc57b0b6ba8fdd286999 |
| [changes.json](archive/changes.json) | 11638 | 8f4078ff0ba92488b9968817939a81539f766fa509e51f67042d9afa596e6a13 |
| [index.json](archive/index.json) | 4794 | d1e59c2c64bff3ba6b70312e91b00ebe6560a074c9a04728a489f260ff68dd74 |
| [tests.py.txt](archive/tests.py.txt) | 32408 | 810ee70551e65fe083d2ce20405e831bd288f63b29b3c36cc4e292c114286383 |
| [verify.py.txt](archive/verify.py.txt) | 10095 | 754e0e26a9226542022d0e02f4eb8789edda3049d1485f9a2fef31c84622c6fe |
