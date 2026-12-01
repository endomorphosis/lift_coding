# Retained Title 10 documentary coordinate bank

This Git bundle preserves the local history of four documentary paired-cache candidates for Title 10 §§ 101, 7213, and 7214. The four original span indices are 34, 35, 1525, and 1570 in the 1,649-span retained coordinate report. The bank contains four unbound candidates, zero interpretations, and zero goals. Review, admission, and all authority remain absent. No release or remote Hub publication occurred.

- Local ref `refs/heads/main`
- Commit `d7cc1cd8d74821ebc50ad5abe2cf442b48dea78d`
- Tree `7c8c48e076f78a8bc5334dc380b02866d73c85a1`
- Bundle 290,432 bytes, SHA256 `c27dfeaa4fe2d25833e2e908b2ee6a1358ecaaa38e26096e2ee540c48bca5acd`
- Local acquisition receipt 7,551 bytes, SHA256 `38f5bd31e9ebe0108a31356e6d7727381c9d0727c266a232864ae022c50ab9c7`
- Canonical coordinate report SHA256 `5b3fc636a5ebe717e5cc9da047359ecd1e18b7b1aa2615b9f612c58f9fa4513b`

The bundle contains one root commit, one ref, and the original four Git entries. The payload intake JSON and acquisition receipt are outside this bundle. A fresh bare repository verified the bundle, imported the ref, passed strict Git integrity checks, and reproduced the four blob hashes and byte counts below.

| Entry | Bytes | SHA256 |
| --- | ---: | --- |
| `autoformal/uscode/paired-v3/manifests/title10-documentary-coordinate-bank/manifest-a47378220a296483f812733a24a34102974c3ff007065e7f423100d9a314a027.json` | 2,478 | `4ac8fa47cc75af9897c5e81fed88ec8a1f67ae1ca79debfafbf7d4f60b9bc264` |
| `autoformal/uscode/paired-v3/paired_spans/title10-documentary-coordinate-bank/paired_spans-4ada2014e5312604e703c757fc21f727a02227a321bfaa1d69bb030f6ea79084-dd064a73b760057cfa053601413364a4ec2d2a8e5a6d50338ee70543dade5d09.parquet` | 30,013 | `dd064a73b760057cfa053601413364a4ec2d2a8e5a6d50338ee70543dade5d09` |
| `autoformal/uscode/paired-v3/goals/title10-documentary-coordinate-bank/goals-4ada2014e5312604e703c757fc21f727a02227a321bfaa1d69bb030f6ea79084-e2fb4baac889e4c8832fd9d292785cc1b281f4c62491303d59ade28642fbfe55.parquet` | 3,977 | `e2fb4baac889e4c8832fd9d292785cc1b281f4c62491303d59ade28642fbfe55` |
| `autoformal/uscode/paired-v3/artifacts/title10-documentary-coordinate-bank/artifacts-4ada2014e5312604e703c757fc21f727a02227a321bfaa1d69bb030f6ea79084-8b24e84433046fda5e1b6314e4a3dc619e1876f55bfc8fdd80351891312a9608.parquet` | 283,358 | `8b24e84433046fda5e1b6314e4a3dc619e1876f55bfc8fdd80351891312a9608` |

To reproduce the local import, run these commands from this archive directory.

```sh
git init --bare --initial-branch=main restored.git
git -C restored.git bundle verify ../title10-documentary-paired-v3.bundle.DATA
git -C restored.git fetch --no-tags ../title10-documentary-paired-v3.bundle.DATA refs/heads/main:refs/heads/main
git -C restored.git ls-tree -rl refs/heads/main
```
