# Passage coverage and source recovery

This archive records the passage-address work behind three public Lift releases and the first portable source-join experiments. The frozen selection includes 37 changed files at three commits and 22 drafts or observations. The ZIP holds 58 originals. The remaining file is an unchanged [published test](https://github.com/endomorphosis/lift_coding/blob/33cc2c54f29021101f957503a8727c0c0733063d/tests/test_autoformalization_catalog.py). It contains examples of excluded local paths. Its size and both content identities are in `snapshot.json`.

The three subdirectories under `releases` are changes at individual revisions. They are not entire checkouts. Use the repository, commit and relative file name in the snapshot to recover each original context. Keep failed drafts separate from their successors. In particular, the first provenance experiment could not finish expansion.

## Verify and restore

Start from an independently pinned revision. Include the seven files in this directory. Verify the reader's SHA-256 before running it. Supply the index digest published with the release. Python 3.11 or later needs only the standard library.

    python3 -BIS verify.py.txt . INDEX_SHA256 --restore NEW_DIRECTORY

The checker does not import the archived sources or invoke Lean. It authenticates every embedded member against SHA-256 and the Git blob ID and rejects unexpected paths. It will only write into a fresh directory. Without additional inputs it reports one unresolved historical test and 57 external dependencies.

For full recovery, supply that one test and a directory containing the 55 imported Lean modules and two configuration files. The directory may come from [Datasets at 47f07526](https://github.com/endomorphosis/ipfs_datasets_py/tree/47f0752613b8aef4eab1c33506af232e3ed886d3/ipfs_datasets_py/logic/autoformal/lean) or [the matching Publicus library](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/fc33bda58588e01b746a31d1d6055dd70b6f21eb/experiments/20261226-ipfs-uscode-logic-library-v26).

    python3 -BIS verify.py.txt . INDEX_SHA256 --prior-test TEST_FILE --library LEAN_DIRECTORY --restore NEW_DIRECTORY

Full restoration writes 59 source versions and observations plus 57 library inputs. It verifies the imported sources and the two configuration files against the dependency list. The optional inputs may be checked without writing any files by omitting `--restore`.

## What the checks establish

The first Lean attempt used propext in seven conclusions. The second had three compilation errors. The third attempt never acquired resources. The separate run marked d subsequently compiled the exact source, query list and module configuration of attempt c. Its scoped run reported no axioms for 677 declarations across 56 modules, including 30 declarations for passage coverage. `recheck.json` records the module inputs and outputs, receipt digests and the scope of this later run. `axioms.txt` is its exact query transcript. The offline reader compares that transcript to every expected name in order. It does not certify the local execution environment or rerun any proof.

The passage checks concern how fragments cover a supplied record, keep gaps visible and retain alternative readings. They make no claim about the authenticity of a statute, completeness of a legal interpretation, model eligibility or evaluation on held-out material. The later observation does not change the initial attempts. No training data or proof authority is granted by this archive.
