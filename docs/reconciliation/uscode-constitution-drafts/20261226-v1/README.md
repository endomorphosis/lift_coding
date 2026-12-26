# U.S. Code and Constitution draft sources

This snapshot preserves intermediate Lean projects and editable drafts captured on December 26, 2026. Use the assembly name to choose a build. For example, `widelex`, `widelexb` and `widelexc` all declare 0.24.0 and have different source trees. The [assembly list](ASSEMBLIES.tsv) shows the exact digest for each tree. The [editable draft list](EDITABLE.tsv) shows the source identity and storage location of each of the 360 working drafts.

**These are research drafts.** They include experiments, incomplete projects and alternative readings. Restoring the bytes establishes no compilation, proof correctness, legal approval, training eligibility or complete statutory coverage. Inspect the source before building it. The recovery tool does not execute Lean or recovered files.

## Recover one version

Download the files in this directory together. With Python 3.10 or newer, start with an offline check. The checksum list and the recovery script should come from a trusted revision.

```sh
sha256sum -c SHA256SUMS
python3 -IB restore.py audit
python3 -IB restore.py list
python3 -IB restore.py files assemblies/widelexb/tree
```

To restore one project, choose a new destination. The command below fetches only the missing public dependencies for that selection. The cache is reusable after an interruption. A hash mismatch stops recovery. Network access requires the explicit `--fetch` flag.

```sh
python3 -IB restore.py restore assemblies/widelexb/tree ./widelexb --fetch --cache ./source-cache
python3 -IB restore.py verify assemblies/widelexb/tree --cache ./source-cache
```

For all editable drafts, the full historical collection or the separate U.S. Code book project, use the corresponding command.

```sh
python3 -IB restore.py restore drafts ./editable-drafts --fetch --cache ./source-cache
python3 -IB restore.py restore all ./historical-sources --fetch --cache ./source-cache
python3 -IB restore.py restore books ./uslm-books --fetch --cache ./source-cache
```

Use `verify` instead of `restore` and omit the destination to check bytes without writing a source tree. Use `files` with a directory prefix to print SHA-256, size, relative path and ZIP member or immutable Hub URL. A scoped restore strips the selected directory prefix. The tool verifies every file before creating the destination and reads every output back. A pre-existing destination is refused.

## What was preserved

| Group | Paths | Contents |
| --- | ---: | --- |
| assemblies | 20,383 | 44 packages, 198 source slices and two retained trees without a surviving assembly record |
| drafts | 360 | 299 match the 0.27 snapshot, 9 match older releases and 52 are included as separate contents |
| trials | 22,795 | Pinned module experiments, test programs and supporting Lake descriptions |
| family-library | 86 | Earlier family library |
| examples | 94 | U.S. Code and constitutional probes, reference, timing and reconstruction examples |

The 43,718 paths total 379,069,484 bytes. Of their 1,517 distinct contents, 852 are stored in [draft-sources.zip](draft-sources.zip) and 665 resolve to exact files at immutable revisions of [Publicus/autoformalization-artifacts](https://huggingface.co/datasets/Publicus/autoformalization-artifacts). The latter were independently downloaded and compared with the original hashes. All 43,718 paths were restored and checked before distribution. The saved names preserve 244 assemblies with 242 distinct tree maps. The pairs `pointc` and `pointd`, and `reviewtrace` and `reviewtraceb`, have the same respective tree bytes. `chainbrands` and `reviewtrace` have no surviving assembly record. No build result has been assigned to them.

The ZIP contains raw, inert source members stored once by SHA-256. Its `mapping.json` maps every path to a digest and every digest to size, Git blob ID and storage location. `assembly-order.json` preserves the available module order, parent and record digest. `editable.json` gives the comparison with the [0.27 Git tree](https://github.com/endomorphosis/ipfs_datasets_py/tree/59b2915e353cd6036dce787101276181e4cbf9b2/ipfs_datasets_py/logic/autoformal/lean). The [catalog](catalog.json) contains the archive checksum, membership counts and package versions. Tree digests use SHA-256 over sorted, compact JSON mapping relative file names to lower-case SHA-256 hex digests, followed by LF.

The optional `books` selection uses the separate [USLM 119-102 source snapshot](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/b67cdfdac96effd75ec0c4461230c48ebf53bb58/releases/uslm-119-102-files-v1). Its 61 Lean files, 58 embedded-text tables, toolchain and Lake configuration total 181,500,848 bytes. All 121 were independently retrieved and checked against the [original book manifest](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/resolve/b67cdfdac96effd75ec0c4461230c48ebf53bb58/releases/uslm-119-102-files-v1/corpus/books.json). The book project's 122-byte `lakefile.toml` lives under `corpus/`. The other 120 files live under `lean/library/`. These are source representations with unresolved alternatives. Their presence does not establish a legally reviewed translation of the U.S. Code.

## Related releases

The [0.25 library](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/b6b055af25e61a2efd1e2e38891e672a04002b7b/experiments/20261226-ipfs-uscode-logic-library-v25) and [0.27 library](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/f4aadb89a1ab42bfaab4cfe1fd16a5f846341d33/experiments/20261226-ipfs-uscode-logic-library-v27) cover the separate civic and judgment packages. See also the [tracked Lean supplement](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/87b7bfa27b711f63ebae34d03d545623683ead0a/experiments/20261226-ipfs-uscode-lean-source-inventory-v2), [Constitution drafts](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/482937b4e431be9ea429d2f6f7bd7af4b6f6f2a6/experiments/20261226-ipfs-uscode-constitution-source-drafts-v1), [structured Title 10 drafts](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/514e795901ff74bddf671f45aa51160061d09668/experiments/20261226-usc-structured-drafts-v1) and [early definition-scope study](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/4aefecfbdb898b64775a6e90d07c013014410912/experiments/20261226-ipfs-uscode-definition-scope-v1). Later definition-scope work, training outputs, operational records, credentials and live worktrees are outside this snapshot.
