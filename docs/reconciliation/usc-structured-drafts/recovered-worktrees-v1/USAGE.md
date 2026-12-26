# U.S. Code and Constitution development snapshots

The two repositories for this material share one release index. This collection preserves 405 historical file versions at 143 source paths, including 36 Lean files. The 610 observations include working files, the staging index and snapshots with no recorded commit. They come from a comparison of 916 retired checkouts. The collection contains 230,994,783 original bytes after restoration. The release inventory also links 15 versions already preserved in other archives.

The current implementation belongs to the public [Datasets](https://github.com/endomorphosis/ipfs_datasets_py) and [workspace](https://github.com/endomorphosis/lift_coding) histories. For new work use the current main branches. File versions here can precede fixes, contain rejected alternatives or belong to incompatible experiments. In particular the paired-copy study is retained without selection. Neither inclusion nor a matching hash establishes a proof, legal interpretation, training permission or readiness for deployment.

## Find and compare a version

Open `versions.json`. Each key in `variants` is the SHA-256 of one original file. The record supplies the repository path, Git blob ID, byte count, archived slot and observations. The opaque root identifiers distinguish the source checkouts without publishing their locations. A recorded commit identifies the base observed in a checkout, and a missing origin stays unknown. The same source can occur in multiple snapshots.

The Lean sources appear in full under `lean/`. The other source records use compressed data files. Eight guide versions are complete and 87 use patches against a complete version at the same path. The checker tests each patch in both directions.

## Check and restore

Use the accompanying `lossless_bundle.py.txt` reader and the independently recorded SHA-256 values to unpack the release to a fresh private folder. Check the reader itself first. Change to that new folder and run the standard-library reader with a local Git installation.

    python3 -BIS verify.py.txt --datasets PATH_TO_DATASETS

The checker reads one public guide at Datasets revision `8a5f17a2138b3dff7101ab13a53dad6a8a422838` to restore an example directory prefix without printing it. A few other directory markers and a scanner string in historical source have fixed reversible substitutions. The checker reconstructs every file, then compares the original SHA-256, byte count and Git blob ID. It never executes the archived implementations.

To keep the original bytes, add `--restore NEW_PRIVATE_DIRECTORY`. Files are grouped by content digest to keep divergent versions separate. This option restores the original examples, including machine-specific text. It does not update Git refs, stage files, select a proof policy or install any component.

