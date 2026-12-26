# Recover the historical model states

This collection preserves development material from the legal autoformalization project. It contains two distinct October U.S. Code head-probe states, two initializers for a paired experiment, one state from a numerical probe, and 240 test, diagnostic or control files. The latter group includes deliberately inconsistent variants. Never select a checkpoint by filename, sample count, apparent progress or recency alone.

## Read the evidence

The independently pinned index in the release directory identifies the payload and all 245 state files. Each filename under `states/` is its SHA-256 plus `.DATA`. The historical inventory contained 2,265 occurrences of these files. Equal bytes share one entry. The index provides the original byte length, SHA-256, Git blob identity, storage format, role and scope.

* In `index.probe_reports`, the three earlier reports each record six training examples, two validation examples and one accepted optimizer epoch. Two are comparisons with three arms each. The structural arm changed the starting state. The feature and global arms in both comparisons emitted its original bytes. A separate smoke run emitted the same bytes as the structural arms. All three reports withheld model and semantic qualification. These repeated and overlapping observations cannot establish a generalization result.
* The two paired initializers report zero optimizer steps. The numerical probe reports one step. Progress fields in fixtures and diagnostic variants are historical data only.
* `index.decoder_links` associates 30 fixture checkpoint descriptions with 24 distinct model or optimizer files. We preserved the original file digests, parent pointer when present, backend label, batch settings, observed progress and pair identities. Private source paths, execution bindings and authorization data stay with the owner. Six more fixture state files have no claimed binding through these 30 descriptions.
* The full collection contains 44 state records in JSON, 18 analytic fixture files in JSON and 183 opaque Torch containers. Some were constructed for failure tests. Do not deserialize them as trusted objects or run them. This release gives no resume authority. It includes no foundation model or user credentials.

## Recovery

Use a separate trusted copy of `verify.py` from the GitHub companion. Supply the pinned index hash and the directory containing both downloaded files. The verifier checks the index, ZIP layout, byte identities, state links and comparison outcomes. It treats tensor containers as opaque bytes. Add `--restore NEW_DIRECTORY` to write inert data into a new private directory. Keep the original index and archive as well.

The recovery identifies exact historical bytes within the inventory. It confers no model promotion, deployment right, legal interpretation, source approval, proof result or training permission. No model was retrained or scored during recovery.
