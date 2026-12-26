# Passage occurrence reader history

The [four archive files](archive/) match [Publicus](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/1e327ec277b67a160eff41695c2c55cfad7c0898/experiments/20261226-ipfs-uscode-occurrence-drafts-v1) byte for byte. They preserve the occurrence reader through [34987aab](https://github.com/endomorphosis/lift_coding/commit/34987aabc7592a0861d9121c1d3b837a781e8373), including the original Unicode prototype, staged changes, four early source versions recovered by reversing edits, and the tests and reports. The source lists from the four historical runs confirm each recovered version. The [first collection](../20261226-v1/) covers the earlier address join.

Four offline runs reproduced the original reports, including 6,115 character-limit refusals in the first version. Increasing both Unicode trace limits recovered those mappings. All 597 views with multiple candidates and 2,778 section sites without records remain visible. The comparison tracks possible locations in parsed text. It does not resolve the 354,394 grammar misses or 72 oversized views, establish legal meaning or authorize training.

## Verify from a trusted checkout

Run these commands here. The verifier checks the archive without executing its contents. See [usage](archive/USAGE.md) for the two pinned catalog versions, reader restoration and external inputs needed for a new corpus replay.

    printf '%s  %s\n' cedbc9244ead654824cb3e860d8a189f7a44e914c1d0c6b974adf3ccb3aded84 archive/verify.py.txt | sha256sum -c - &&
    python3 -BIS archive/verify.py.txt archive 6ff4bd19dd0491c41ca453621d6849eeb771d3e8b6471f05ad321b5950f79189

| File | Bytes | SHA-256 |
| --- | ---: | --- |
| [USAGE.md](archive/USAGE.md) | 4556 | 6874702c669b5dcb906f2032fef965212febd3963151447df74a9588f44b9506 |
| [index.json](archive/index.json) | 23669 | 6ff4bd19dd0491c41ca453621d6849eeb771d3e8b6471f05ad321b5950f79189 |
| [payload.zip](archive/payload.zip) | 788780 | 15ba9eab3c4d62bc11d4664c57c0edb6bc8fbf17df71a22f65967075cce1a354 |
| [verify.py.txt](archive/verify.py.txt) | 17827 | cedbc9244ead654824cb3e860d8a189f7a44e914c1d0c6b974adf3ccb3aded84 |
