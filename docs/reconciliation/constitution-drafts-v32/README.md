# Historical Lean sources through IPFSLogic 0.32

This directory pairs the [drafts on Hugging Face](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/ca9741f8549666b4e1687d4980f20fba66959a49/experiments/20261226-ipfs-uscode-constitution-source-drafts-v3) with their exact bytes under `release`. The two audit programs in `derived` also appear in the [full 0.32 library archive](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/41b60dc2cbb470e8384265c8d341e106dcaa863e/experiments/20261226-ipfs-uscode-logic-library-v32). These records preserve workspace history independently of the build.

The [restoration guide](release/USAGE.md) explains how to verify 19 new bodies locally and how to restore the entire 2,708-path snapshot using either site. It includes the earlier 0.29 snapshot, 39 additional library sources, two refusal fixtures, two generated audit programs and 19 draft versions. Repeated paths and copies add no proof credit.

| Trust input | SHA-256 |
| --- | --- |
| release/index.json | `7c27dd10278ae5d77b5b2f522d82fd903b5e2cb2158111033c1a551597c31e9a` |
| release/verify.py.txt | `bd6be7825a91f05082f52ee1bb05aa003bbf3c24413be93a2136c640130427f3` |
| release/paths.json | `30d008a49ac2cd4a2ddd8f9d3c0f60e5900cbffbbfbe6c8a882953d8d35bb37d` |
| release/sources.json | `5d816293ec2c56bbeb12069b78272551cb7ff609548792a8b70961aa5cead09f` |

The `releases.json` file maps the historical repositories, revisions, relative paths and byte identities. It also links [the earlier draft archive](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/c4a8de5d9c99ea4540f491bf189c9693441fc901/experiments/20261226-ipfs-uscode-constitution-source-drafts-v2). Check the release files against the index digest above from an independent copy. The archived drafts include superseded and failed experiments. Their presence establishes neither successful compilation nor legal meaning.
