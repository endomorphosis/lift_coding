# U.S. Code and Constitution draft search

Download [draft-search.zip](draft-search.zip), extract it into a fresh folder and open `index.html`. Search works offline. Try `USCode/`, `Constitution/`, a file name or a SHA-256. Each result links to both GitHub and Hugging Face at fixed revisions. Open its details to see archive member names and alternate locations.

## Coverage on 26 December 2026

The browser groups 35,394 records by the SHA-256 of the expanded source, giving **8,524 distinct versions**. They include library modules, generated examples, tests, support code, obsolete alternatives and deliberate failures. The number of versions measures preserved files. It gives no count of formalized laws, successful proofs or approved interpretations.

| Starting point | Records |
| --- | ---: |
| [GitHub snapshot](https://github.com/endomorphosis/lift_coding/tree/640205b136d4da38d41567349be0935579bf735c) and nine direct submodules | 4,501 |
| [Publicus dataset](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/ca9741f8549666b4e1687d4980f20fba66959a49) | 28,124 |
| [Publicus model repository](https://huggingface.co/Publicus/legal-ir-autoencoder/tree/c50aa3957d5b6b6b9c7fdde1b500ae1eb2c5821c) | 1,229 |
| Datasets history through [IPFSLogic 0.32](https://github.com/endomorphosis/ipfs_datasets_py/commit/03aff04703c29e3dd9a8696d4e5fbcd78f233651) | 1,535 |
| [Definition study follow-up](https://github.com/endomorphosis/lift_coding/tree/90c5da099b7602cf14f6a5e43e5197c216210f6a/docs/reconciliation/definition-feedback-drafts) | 5 |

The first four groups reproduce the saved directory on [GitHub](https://github.com/endomorphosis/lift_coding/tree/8c9bbfe8691ddacc908aed8dc1990b26ebd965c3/docs/reconciliation/usc-structured-drafts/directory-v2) and [Hugging Face](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/29bed6dd954a7b772c5da8c2b994ab5f7f270dca/experiments/20261226-usc-constitution-draft-directory-v2). The last group adds [two failed drafts](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/f413fb666f7312d852c7f870567bfe793c029345/experiments/20261226-ipfs-uscode-definition-feedback-history-v1) and [three generated checks](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/3cc89bae55e5cb7ea3de68287035a3fc599a99a5/experiments/20261226-ipfs-uscode-definition-feedback-v1). The counts cover the recorded paths and versions. Further work, deeper submodules and code embedded in other formats can fall outside this snapshot.

## Verify or use from another agent

The ZIP SHA-256 is `3a5fc0a37221f03e84610f7e09c70a81ab7ba9ccd77b1f51bdf9df49ecc3857a`. Check the extracted files from their folder with `sha256sum --check SHA256SUMS`. Use `source-locations.tsv.xz` for the full table. This Python example lists each matching path and both source locations without fetching or executing anything.

```python
import csv
import lzma

with lzma.open("source-locations.tsv.xz", "rt", encoding="utf-8", newline="") as stream:
    for row in csv.DictReader(stream, delimiter="\t"):
        if "Constitution/" in row["observed_path"]:
            print(row["observed_path"], row["source_sha256"])
            for host in ("github", "huggingface"):
                print(row[host + "_url"], row[host + "_member"])
```

Check the download against its recorded SHA-256, then extract the named member or decompress gzip if indicated. Verify the result against `source_sha256`. Keep the path, revision, checksum and review status together when citing a draft. The archive includes metadata and links. Retrieving a source body requires access to a host or a local copy.
