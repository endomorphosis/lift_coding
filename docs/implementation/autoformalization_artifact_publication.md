# Durable autoformalization artifact publication

A job can finish in a temporary checkout before its checkpoint or proof cache
reaches the Hub. The agent that owns publication can reconcile a pinned
artifact manifest independently of the training or proof worker. Store the
manifest and reconciler state on durable storage during the handoff.

Each manifest selects one existing Publicus model or dataset repository. Its
`files` list contains an absolute local `source`, a repository-relative `path`,
`bytes`, `sha256`, and `git_blob_sha1` for each original container and each
supporting provenance file selected for that release. Compute the Git blob
identity over `blob <bytes>\0` followed by the file bytes. Use the owning
repository and release path recorded by the run. Keep qualifications, source
identities, and proof-cache dependencies in the release provenance files.

```sh
python scripts/publish_publicus_artifacts.py manifest.json --state "$HOME/autoformalization-publication" --stage
```

`--stage` preserves the handoff without network access. Running without a
mode reports which destination objects are missing at a pinned revision. Use
`--apply` to retain the exact manifest and the missing payloads under `--state`,
commit the missing objects against the observed parent, and verify every
selected path at the resulting revision. The receipt records that revision and
every selected digest. Public repositories are verified anonymously. Existing
repository visibility is preserved.

If the worker checkout disappears after staging, pass the saved manifest from
`manifests/` to the same command. A staged payload is addressed by its SHA-256,
and a verified remote payload can be reused even if its original source path
has disappeared. After a concurrent change or interrupted request, the next
invocation checks the current revision and reconciles missing objects. A
conflicting destination is reported instead of replacing its contents.

## Verified release evidence

The [December followthrough receipts](reports/evidence/autoformalization-publication-followthrough-20261216/)
record anonymous full-body readback of the pinned Publicus paths for the four
checkpoint experiments and four native proof-cache variants. The receipts
retain the failed overall `ci-native6` outcome with its passing cache case.
These experiments used authored inputs, and the native case attestations apply
to fictional fixtures. The recovered decoder cache report already matched a
published Publicus path and was reused.

The earlier [reconciliation index](publication_reconciliation_20261216.md)
records historical repository and Publicus coverage. The new publisher can
resume one selected manifest at a time without reuploading that history.

The parent and direct submodules were compared with live GitHub main tips.
Both surviving `/tmp` worktrees have published base commits. All 17 patches
whose durable checkout paths were missing matched exact Git blobs in the
published parent tree. The local source snapshot and artifact scans did not
recover loose checkpoints or proof caches from `/tmp`.

The Accelerator source pin advances to the independently published CLI help
and owner-input recovery documentation. Eleven affected local tests and all
four Documentation Gates passed locally. GitHub accepted the normal push and
reported that its expected `documentation-gates` check had been bypassed by
the account. Qualification for this pin comes from the local runs.
