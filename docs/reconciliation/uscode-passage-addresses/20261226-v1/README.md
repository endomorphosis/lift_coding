# Recover the passage coverage drafts

The seven files in [archive](archive/) match the [Publicus release](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/fb6e5b8d95ad6334d537f8a710bd32d906b0dfbb/experiments/20261226-ipfs-uscode-passage-address-drafts-v1) byte for byte. They preserve the published catalog changes, earlier source-join experiments and the first three Lean drafts, including failed attempts. The [instructions](archive/USAGE.md) list the optional upstream inputs for a full restore.

The offline checker validates 58 embedded files. With the linked test and 57 library inputs it reconstructs 116 files. The later Lean run records 677 axiom reports, including 30 for passage coverage. Recovery checks those reports against the ordered queries. It does not rerun Lean, certify a statutory reading or authorize training.

## Verify a copy

Run these commands from this directory using a trusted checkout. The output directory must be new.

    cd archive
    printf '%s  %s\n' f4a5e0ed101573f759861ccce97572e40b156a2476b50ddb2fe629405a57074d verify.py.txt | sha256sum -c -
    python3 -BIS verify.py.txt . 2660f3a8684f657d42b8cb4ab591a925545e9040db96159e13b2d5e6edb5dea5 --restore ../restored

| File | Bytes | SHA-256 |
| --- | ---: | --- |
| [USAGE.md](archive/USAGE.md) | 3568 | 7beee45966a06fc927e66d4796c91ab04b3afe90e8e3ef12b3ccf01a4940fdd0 |
| [axioms.txt](archive/axioms.txt) | 46606 | cac78829d5e72b7ca5038427b0b21354d41f387e0b1a059178a03507f171baa0 |
| [index.json](archive/index.json) | 2149 | 2660f3a8684f657d42b8cb4ab591a925545e9040db96159e13b2d5e6edb5dea5 |
| [payload.zip](archive/payload.zip) | 9951597 | b160bc1e9823868ecd67769ead0a0cebd74ee8ac5f81bc43f13557e2327062c2 |
| [recheck.json](archive/recheck.json) | 183037 | 6e5bf904a7d6827e5e1c14d0103027beadf2b783bbb29eae8c66268e74c8bf15 |
| [snapshot.json](archive/snapshot.json) | 26589 | 91c5cf585fc40e3f36fe80788ae1a670f8d496bddbdb6602756003595896fb03 |
| [verify.py.txt](archive/verify.py.txt) | 11115 | f4a5e0ed101573f759861ccce97572e40b156a2476b50ddb2fe629405a57074d |
