# Constitutional Lean sources and historical draft recovery

This archive stores 40 distinct Lean files from 59 draft paths that did not match a released IPFSLogic source. It also records 1,518 earlier paths that match previously published files. Keep the original relative names when reconstructing a variant. Some are preliminary designs, unsuccessful attempts or generated diagnostics. Presence in the archive gives no assurance that a particular file compiles.

## Find a source

* `lean-drafts.json` lists all 1,577 occurrences in this frozen selection and links them to 556 distinct file hashes. The 40 new contents are plain Lean files here. Identical occurrences share one file. The other 516 have links in `libraries.json`.
* `libraries.json` names the 24 paired IPFSLogic publications through 0.27. For each of 673 distinct files it records the Git path and each Hub occurrence. The 6,781 file occurrences include repeated paths at different versions. Each Hub origin gives the publication name and the path within that release. Look up the release name for its repository prefix, immutable revision and index hash. The retained unpaired version record has no independent publication credit.
* `scope.md` describes the formal properties used for the 40 review profiles. `scope.json` locates their statements in the [0.27 Git tree](https://github.com/endomorphosis/ipfs_datasets_py/tree/59b2915e353cd6036dce787101276181e4cbf9b2/ipfs_datasets_py/logic/autoformal/lean). The hypotheses, interpretations and evidence still need separate assessment. A theorem about a supplied interpretation does not determine what a law means.
* `links.json` identifies the 0.27 project, tracked source supplement and Constitution checkpoint replay by exact revisions and verification digests.

## Verify the draft download

Use a complete download of this directory, with plain files in their original relative locations. Use a POSIX host with Python 3.11 or later and a case-sensitive filesystem. Verify both the index and the code against independently supplied digests before running them. The verifier has SHA-256 `2ff5e0dca9c281ab04f10514115fb7fe6e632d9933e2ab3d2474c700e4e0f211`. Replace INDEX_SHA256 below with the digest for this archive.

```sh
python3 -BIS verify.py.txt INDEX_SHA256
python3 -BIS verify.py.txt INDEX_SHA256 --new-drafts --restore /absolute/path/to/new-directory
```

The first command checks the draft files and the exact historical catalogue. The second restores the 59 new occurrences under their original labels. Choose an unused output path in an existing private directory outside both inputs. The writer rejects redirections and occupied destinations, reads back its outputs, and leaves any interrupted partial tree available for inspection. One original filename ends in `.lean.DATA`.

## Restore a complete historical source set

The corresponding Git supplement lives at `docs/reconciliation/lean-libraries-v27` in the [parent repository](https://github.com/endomorphosis/lift_coding). Use its `drafts/verify.py.txt` with `--git`. Its sibling `library/` contains the 165 historical source versions that were missing at the 0.27 Datasets and parent commits. Twelve generated draft diagnostics with a trailing empty line use gzip on Git to preserve their original spelling. The reader checks both stored and decompressed bytes.

Obtain the complete [0.27 project](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/f4aadb89a1ab42bfaab4cfe1fd16a5f846341d33/experiments/20261226-ipfs-uscode-logic-library-v27) and check its index against `ca7e3f1aa069d7eea550a1cb6acd47fc34d5e433a57d9433c9473d4a7ae7355f`. From the Git supplement directory, point LIBRARY at the downloaded project. These commands use no network and run no model or Lean process.

```sh
python3 -BIS drafts/verify.py.txt INDEX_SHA256 --git --library LIBRARY
python3 -BIS drafts/verify.py.txt INDEX_SHA256 --git --library LIBRARY --all-drafts --restore /absolute/path/to/all-drafts
python3 -BIS drafts/verify.py.txt INDEX_SHA256 --git --library LIBRARY --edition ipfs-uscode-logic-library-v27 --restore /absolute/path/to/v27
```

Expect 673 verified library bodies when both inputs are present. The all-drafts selection restores 1,577 paths. The edition example restores 510 Lean files, including the two generated audit programs. Substitute any paired name in `libraries.json` for another edition. For build configuration, compiled evidence and toolchain versions use that release's own archive.

## Interpret the copy diagnostic

`IPFSLogic/Constitution/SourceCopy.lean` models instructions that copy exact byte spans or insert literal bytes. Both meaningful reordering and omission are possible in a forward rendering. The inverse theorem requires a supplied size and ordered, gap-free source coverage. A missing end marker or changed target loses exact-match credit. The synthetic fixtures include non-ASCII bytes, embedded zeroes, invalid ranges, insertions, missing bytes and reordered spans.

`Checks/LocalChecks.lean` is the exact diagnostic run over the previously compiled library. `observations/combined.json` binds its input files, tool version and 37 named empty dependency lines. It records one combined experiment. It supplies no generalization result, source authentication or legal review.
