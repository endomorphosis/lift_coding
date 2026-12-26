# Replaying a compact LegalIR training checkpoint

This archive preserves an engineering test on two fictional examples, one about retention and one about inspection. The input vectors have 384 entries and were authored for this test. The trainer used PyTorch 2.9.1 on an AArch64 CPU and seed 1729. Each run applied Adam to the same ordered examples with 46 target tokens apiece. One run trained two steps continuously. The second saved after one step and resumed from that file.

The two runs finished with identical model and optimizer states. Their terminal records differ only in the digest of the preceding checkpoint. Each branch recorded a token cross entropy of 6.204397678375244 on the first example and 6.215035438537598 on the second. The examples differ, so this is a check of reproducibility. The experiment provides no held-out performance estimate. It grants no source, legal, proof or training approval. The masks for admitting examples into training and evaluation are both zero.

The [training tests](https://github.com/endomorphosis/ipfs_datasets_py/blob/612d53141327b4d88eafbf3f13c0f3be0565e9e7/tests/unit/logic/autoformal/test_legal_compact_content_training_v2.py) passed all 37 checks in the local run. The 84 recorded source files matched that revision. Both trainer and checkpoint identities differ from earlier runs. Use the original trainer for older checkpoints.

## Inspect the stored records

Verify the SHA-256 of the pair and the reader from the independently pinned GitHub guide. Run the reader with Python 3 in isolated mode in a private directory. The reader checks the index and archive before writing any extracted files. Then run the following from the extracted directory.

    python3 -BIS verify.py.txt --restore ../example

This verifies the training records, their references, state transitions and agreement of loss values. The command reads JSON and gzip data without executing a model. Choose a fresh destination. For all 25 members containing no local paths, including the checkpoints, the restored bytes are exact.

The manifest and two target encoding records contain portable path prefixes. `@CODE@` represents the original checkout root and `@OUTPUT@` the test output. The original sizes and digests in the manifest stay intact. An operator with those two paths can pass `--original-code` and `--original-output` to reproduce all 28 files. These paths are used only as data. An incorrect prefix fails the digest check before any output is written. The public package omits absolute local paths. Keep it separate from the original run directory.
