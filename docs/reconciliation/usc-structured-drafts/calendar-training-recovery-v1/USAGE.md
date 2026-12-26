# Recover the calendar and literal-argument experiments

These are development drafts from the recovered legal autoformalization branch. They preserve what the earlier experiments consumed or emitted, including deliberately wrong inputs and unsuccessful trials. The archive is useful for comparing translations, recovering project layouts and investigating earlier results. It confers no legal decisions, training permissions or model promotions.

## What is here

The [record map](records.json) joins 8,621 original observations to 4,945 distinct byte sequences. The `studies` list connects nine source inventory reports and 55 experiment reports to their earlier guide headings and original checksums. The reference revision for the historical notes is `a8cd9e0f78058a7a7ca24d5154fac3f65f3ff11a` in Datasets. The calendar and literal String implementations landed separately in `055bcfdacd9838f0726302730dec01c16845b36f`.

* [Lean source](lean) includes 2,430 distinct source files. Original import paths are recorded in `records`. Each maps to a SHA-256 entry under `blobs`, whose `carrier` names the file in this release.
* [Project files](projects) preserve the eight distinct toolchain and Lake inputs from 432 pairs of files.
* [Proof records](proof-records) hold 29 distinct cache records and indexes. Some are diagnostic fixtures. A cached result can only be interpreted using its own inputs, policy and toolchain.
* [Studies](studies) preserve the 64 reports. Some of their dependencies are held separately. The archive does not include every referenced input, checkpoint, failed run directory or source corpus.
* The Publicus payload carries `compiled.bin` containing 2,414 distinct files with the original extension `.olean`. Of these, 2,399 have an olean header and 15 contain authored or synthetic control data. A file header cannot establish compilation success or proof validity. Do not load this data into Lean as a package.

## Verify or restore

Download the two release files and use the pinned reader following the steps in the GitHub README. In the extracted directory, run the following with a local Datasets repository containing commit `8a5f17a2138b3dff7101ab13a53dad6a8a422838`.

    python3 -BIS verify.py.txt --datasets PATH_TO_DATASETS

The verifier reads one existing Git blob to recover the historical path prefix. The transport replaces local home and shared memory prefixes in some non-source data. The verifier reconstructs the original bytes and checks every digest. It also checks that all compiled ranges are disjoint and account for the whole carrier. It runs no recovered experiment or Lean file. To write the 235,857,726 original bytes to a fresh private directory, append `--restore NEW_DIRECTORY`. The destination must have a trusted existing parent. Retain the original toolchain and policy alongside any future reconstruction.
