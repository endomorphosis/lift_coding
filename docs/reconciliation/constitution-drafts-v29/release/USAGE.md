# Restore the Constitution drafts behind IPFSLogic 0.29

This supplement preserves 2,112 paths from one workspace snapshot. They represent 617 distinct Lean source bodies and 30,317,994 bytes if every path is restored. This includes all 1,577 paths in the [earlier inventory](https://github.com/endomorphosis/lift_coding/tree/a3197375d8ade7ccfc3eacf34f4a580ae67c6315/docs/reconciliation/lean-libraries-v27) at unchanged hashes. Repeated materializations of the same text count once in the source inventory.

Keep the historical drafts separate from the [published library](https://github.com/endomorphosis/ipfs_datasets_py/tree/1de60bd5f19047aaf5140545ffc2fa95bf71b83a/ipfs_datasets_py/logic/autoformal/lean). Some drafts failed earlier checks, some were replaced, and two were still being developed at the cutoff. The inventory labels their status at that time. A file with an entry point may perform I/O if executed. The reader verifies and optionally saves bytes. It never executes Lean, contacts a remote service or evaluates a model.

## Find a draft

* `paths.json` maps every captured relative path to its SHA-256 digest. The file digest is `ac1a81179d61551fe2a5573b148c8395b33356ddf6d0c20dddcf124a298a5b1a`.
* `sources.json` maps those digests to byte counts, Git blob IDs, storage encodings, origins and scope. The file digest is `deb6d67910bc7596789137424f775b15b8edb82638a92ccaf7e32214e1616233`.
* `bases.json` identifies the immutable revisions and readbacks for external files. Its digest is `553a70a20b7a8cc5a51e8e77bad18acf80fa57573c69b9a68c835abed927b8e3`. The model reference records the paired V4 checkpoint archive for reproducibility. No model file is needed to recover Lean sources.

Twenty-two distinct drafts are stored here as inert `.lean.DATA` files. For the other five new Git copies, the two generated inventories already exist in the [0.29 proof archive](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/4009a47ab085b47fc8e6b059dc193c7f63d38388/experiments/20261226-ipfs-uscode-logic-library-v29), and the three copy experiments already exist in the [V4 evaluation archive](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/562e04a72466c7f716f5409cd1c14898dd4bc65e/experiments/20261226-ipfs-uscode-constitution-byte-judgment-v4). The remaining 590 distinct bodies come from prior dual publications or the library itself. Never select a version by filename alone.

## Verify and restore locally

Obtain this whole release directory. Preserve names and case, including `USAGE.md` and `index.json`. Use ordinary files in a private directory. Compare the index with its independently published digest and check `verify.py.txt` against `38a2e34de3a8da0bb26507f5275dfbb2b94f99e3d04f2ff94a6b209c61e61aac`. Read the script first. Use Python 3.11 or later on Linux. Replace the words in uppercase below with actual paths or the expected 64-character index digest.

From the directory containing this guide, run either command for the material stored in this supplement.

```sh
python3 -BIS verify.py.txt INDEX_DIGEST
python3 -BIS verify.py.txt INDEX_DIGEST --restore NEW_DIRECTORY
```

For a full restore from Hugging Face, copy the referenced dataset members into a local root, preserving the `experiments/.../` prefixes in `bases.json` and using each listed revision. The required paths for each release are the `hub` entries of `sources.json`, excluding `this` which is already present. The base directory must be outside the new destination. The verifier checks the identity of every referenced source before writing any of them.

```sh
python3 -BIS verify.py.txt INDEX_DIGEST --hub LOCAL_DATASET_ROOT --restore NEW_DIRECTORY
```

For a full Git-only restore use the Lift tree containing this supplement under `docs/reconciliation/constitution-drafts-v29`, including its `derived`, `v4` and `release` directories. Preserve the earlier inventory directory at its pinned content in the same tree. The Datasets roots must contain the referenced repository paths at revisions `1de60bd5f19047aaf5140545ffc2fa95bf71b83a` and `59b2915e353cd6036dce787101276181e4cbf9b2`, respectively. Git entries marked `this` live in this release, and `supplement` paths are relative to the directory one level above it. Entries marked `parent` are relative to the Lift root. The parent pin in `bases.json` identifies the earlier inventory. The later supplement commit is recorded separately.

```sh
python3 -BIS verify.py.txt INDEX_DIGEST --git LIFT DATASETS_029 DATASETS_027 --restore NEW_DIRECTORY
```

A full restore must report 2,112 verified paths and 617 verified bodies. Omit `--restore` to verify without creating anything. Choose a new destination outside all inputs with a private existing parent. Recovery preserves the captured text, including superseded experiments. It establishes no legal interpretation, statutory completeness or proof correctness for the drafts.
