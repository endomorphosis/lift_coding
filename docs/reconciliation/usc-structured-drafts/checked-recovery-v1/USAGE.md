# Recover conditional Lean checks and proof caches

These engineering fixtures support the recovery of the legal autoformalization worktrees. The collection includes successful checks, deliberately false variants, unsupported cases and rejected proof attempts. Keep their original outcomes. A stored command or compiled module by itself does not authorize proof reuse, establish a statutory reading or select training data.

## Coverage

* The kernel and proof-ranking fixtures include cache indexes, records, diagnostic attempts and two small Lean family projects. Use the original Datasets revisions listed in `records.json` to identify the producers.
* The calendar and quoted-string checks exercised an integrated candidate on Datasets base `b6337eaf1afbfbade2b6b9b2e87780c5546f80dd`. The 46 selected source and test hashes identify the changes to that base. The original tests include conditional formulas and counterexamples. Eighteen new installed cases and 18 compatibility cases passed with Lean 4.34.1.
* Six dispatch logs identify the 240 observed invocations in those 36 cases. These include 123 version probes. The logs record the submitted input hashes and requested output paths. The archive includes each submitted Lean source. The tests deliberately removed some intermediates to check source-withheld reconstruction. Only the artifacts actually retained are available.

## Verification

Use `lossless_bundle.py.txt` with the separately recorded index and payload digests, then change to the extracted directory. With Python 3 and Git installed, run

    python3 -BIS verify.py.txt --datasets PATH_TO_DATASETS

The checker uses one pinned public Datasets guide at revision `8a5f17a2138b3dff7101ab13a53dad6a8a422838` to reconstruct the original local directory prefix for file verification. No network access or Lean execution is required. Directory prefixes and typed root paths in transport copies are marked explicitly. The Lean sources and compiled modules retain their exact contents.

For a cold restore add `--restore NEW_PRIVATE_DIRECTORY`. It writes 395 files from 294 distinct byte sequences and checks the saved bytes. In the restored layout, `outputs` refers to a test's temporary directory. The original receipts can refer to deleted locations, archived producer hashes and obsolete proof policies. Use the original policies for historical inspection and current controls for any new work. Never import a recovered cache into a trusted proof store solely on the basis of this byte check.
