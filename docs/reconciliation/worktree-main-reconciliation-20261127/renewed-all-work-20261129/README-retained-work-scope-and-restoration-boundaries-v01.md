# Retained work: exact scope and restoration boundaries

This additive archive preserves selected Git recovery objects, immutable historical source snapshots, and the metadata used to reconcile branches, worktrees, submodules and `/tmp`. It does not replace current implementation files or change child repository pins.

Each packaged object or snapshot has an exact size and hash in its accompanying manifest. Historical `.DATA` snapshots are evidence of prior work, not an instruction to install an older version. Current same-path and archived-content matches are recorded separately from unproven snapshots.

Git object identity and complete graph restoration are separate checks. An independently reconstructed non-thin pack may still require the explicit public or previously archived prerequisite objects named in its manifest. The retained strict-index refusal is not a successful strict import. Use a repository containing the declared prerequisite history before importing; preserve any reported missing dependency rather than manufacturing a replacement. No fresh complete public-base clone is claimed by a conditional check.

The discovery records describe finite, non-atomic saved populations. Copied Git-pointer aliases and malformed generated repositories are not silently treated as clean. Missing files in partial checkouts are not deletion requests. Foreign baseline identities are distinguished from locally authored changes. The restricted encrypted history marker is not plaintext-repacked.

The existing Root owner still has the separate working-source capture dependency recorded in `NEXT-existing-Root-working-source-export-dependency-metadata-only-v01.json`: 3,106 regular paths totaling 56,143,256 bytes require a selected fresh capture if they are needed; 1,161 copied-pointer aliases remain unverified. Path flags are review hints, not findings about secret or model content.

Private fixture controls, saved ordinary results, graph restoration, Native validation, legal review, and model evaluation retain their original separate scopes. Archival success supplies none of those other qualifications. The eight-phase implementation goal and remaining working-source reconciliation are not declared complete here.
