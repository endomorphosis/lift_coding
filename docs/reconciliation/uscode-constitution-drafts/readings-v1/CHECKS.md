# What was checked

| Profile | Emitted terms matched to historical records |
| --- | ---: |
| `attribution` | 6,313 |
| `base` | 124,768 |
| `citation` | 9,000 |
| `definition_context` | 20,408 |
| `finite` | 13,484 |
| `scope_chain` | 88,171 |
| `single_modal` | 99,921 |
| **Total** | **362,065** |

The audit compares names, source addresses, declaration lines, term hashes and other available identifiers under each original profile. It keeps repeated IDs and multiple readings. It uses the definition graph address plus the module, graph row, frame, reading, status, graph CID and instance where available. The graph input and emitted term may have distinct identities. See the companion programs archive for the separate audit against Lean text.

* 18,951 definition rows carry 20,405 graph readings with first-order, temporal-deontic and description-logic representations. Three additional readings record an unsupported component. All three remain in the archive with their original status.
* 51,368 grouped records lack a declaration. These remain unchanged. The attribution registry has 4,784 additional locations outside the term selection.
* 38,183 definition records include 32,194 with a terminal ID and 5,989 with an explicit gap. A separate 20,896 use sets reference 21,796 heads and 21,413 distinct terms. In 376 references the terminal is under a different title filename. The full-edition audit checks these references, including sequence numbers and chains, before reporting totals.

## Forward edition

All 406 passage tables and 406 term tables in seven manifests match. Of the 58 base term files, 57 differ between editions. The later edition carries `forward_exact` on 115,899 rows and leaves the field absent on 8,869 branch rows. The original 58 forward tables add 290,534,148 logical bytes. The seven matching manifests and notice already belong to the direct snapshot. The complete 66-file reconstruction totals 290,829,173 bytes.

## Recorded gaps

| Original reason | Definition records |
| --- | ---: |
| `incomplete_complement` | 3,075 |
| `unresolved_locator` | 1,001 |
| `literal_boundary` | 423 |
| `missing_target` | 384 |
| `several_heads` | 356 |
| `unresolved_chain` | 275 |
| `qualified_reference` | 210 |
| `other_relation` | 158 |
| `several_targets` | 69 |
| `ambiguous_reference_label` | 34 |
| `blocked_source` | 2 |
| `outside_lexical_profile` | 2 |

These counts describe the historical producer's information. They neither certify a present-day interpretation nor settle a provision's applicability.

## Archive integrity

The direct restoration reproduced 1,736 original names in 152 directories including the destination, totaling 2,677,337,752 bytes. They represent 1,691 unique byte strings. The storage parts bind each segment to its object, order, length and digest. The forward reconstruction matched the independent public bytes for all 66 files. Local checks also covered interrupted and incomplete copies, missing or altered segments, symlinked inputs, wrong paths and modified term tables.

| Pinned input | SHA-256 |
| --- | --- |
| `readings.py` | `bb2eecf3142383a400789d6168eabe6e1d15c25b359ed4af4b8085e821b11c4a` |
| `index.json.xz` | `bf7b84d061311bda0412fbb4db933a1f0ff640c990696f2de8941d6d54eb8dba` |
| `OPEN_DEFINITIONS.tsv` | `1af7d7eba6786b7ca118fa32d538e0495ba9cf5207f5969e9231bb8683793aba` |
| `programs-v1/programs.py` | `3bade5279a328eec46c090520f728512117a8df1468d8e8b92f90b8af7c2ec93` |
| `programs-v1/index.json.xz` | `84e53112617e2e3a65f5f60045c6374f382346165ee2db84d4a19fe735033186` |
