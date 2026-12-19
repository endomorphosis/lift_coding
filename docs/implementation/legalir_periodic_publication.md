# Recurring LegalIR publication

The host timer reconciles staged work every six hours. It uses the existing
Publicus artifact publisher for Hugging Face and normal fast-forward pushes
to each selected GitHub `origin/main`. It reads the Git branch, submodule and
registered worktree inventory on each cycle. Inventory and attempt receipts
are stored in the durable publication state.

## Recover work from the Git inventory

Check the latest run's `git_inventory` entry. Verify the SHA-256 of the
listed file before reading its JSON. Branch entries contain an object ID,
a space and the exact name under `refs/heads/`. Worktree entries preserve
Git's porcelain fields, including paths that contain line breaks. Use
the JSON array boundaries and preserve whitespace inside each value.

For the workspace and its directly registered submodules with project
origins, check `linked_checkouts`, `linked_with_changes` and
`linked_unavailable` in the run summary. Each corresponding
`linked_status` entry maps a checkout path to its Git status records.
An empty list means Git reported no edits. A null value means the
publisher could not verify the checkout, its index or its revision.
Keep that worktree and check it with its owner before cleanup.

Linked status uses Git porcelain v2 records with headers removed and
rename detection disabled. Each JSON string holds one complete record,
even when a filename includes a line break. Untracked directories can
appear as a single entry. Inside the workspace, this status check covers
the workspace and its directly registered submodules. Prunable worktrees
and other registrations outside this scope remain in the worktree list.

For projects with submodules inside submodules, enable
`include_nested_project_worktrees` to check linked worktrees at every
level inside the workspace. The publisher follows Git registrations
for project origins and checks the per-worktree index, branch and HEAD
before reporting edits. A registered checkout that Git still lists as
locked can be missing from disk. In that case its status is null. Check
the saved commit and contact its owner before retiring the registration.
Prunable registrations remain in the worktree list.

With `include_registered_tmp_worktrees` enabled, the publisher also reads
status for live worktrees under `/tmp` registered to an inventoried store
with an owned project origin. It checks the worktree's user and verifies
the Git registration in both directions, its own index and its listed
HEAD and branch before recording status. It visits registered worktree
paths only. Standalone repositories, unregistered files and submodules
inside these temporary worktrees are outside this status check.

An agent can stage a new submodule while keeping the same branch and
commit. For each linked checkout the scan compares the Git index file
identity, size and timestamps before reading staged paths and after
listing worktrees again. If the index changes, the report sets that
checkout status to null and omits child paths from that observation.
Other checkouts remain visible. Let the next stable scan collect the
staged links or rerun the read-only inspection after staging finishes.

The first checkout of each store also gets a HEAD and index check.
A peer can advance a branch while leaving staged bytes unchanged.
If the commit changes, the checkout switches branches or the revision
cannot be read, the inventory retains the readable refs and marks local
status and submodules unavailable. A detached checkout is checked by
commit and an unborn branch by name. Repeat the inspection once the
checkout is stable before using those refs to recover local edits.

A change to the primary index also invalidates these two fields. The
scan keeps worktree registrations and readable children listed in the
working copy of `.gitmodules`.

A linked checkout can have its own copy of a submodule. The inventory
reads gitlinks from each confirmed linked index, including staged links
and links in a sparse checkout. An initialized child inside the workspace
gets its own row when it has an independent Git store. Check its branches
and local status even if its pinned commit matches the primary checkout.
A shared store keeps the primary row and the linked checkout status.
Uninitialized links, symlinks and unrelated directories are skipped.
Reading a gitlink never stages a commit for delivery.

The primary checkout and each initialized submodule also get an index
check. If a staged gitlink has no matching path in the working
`.gitmodules`, look for `submodules` in the owner's `unavailable` list.
A sparse checkout or a move in progress can cause this. The inventory
still records the child's local branches and status when it can read
the store. If the index fails, check the children found through the
registration file. Resolve the mismatch before selecting a publication.

A staged removal can leave a live submodule checkout on disk. Until
the removal is committed, the inventory also checks old gitlink paths
from the staged diff. This covers a move or a change to a regular file,
including in linked worktrees. It skips absent checkouts and symlinks.
If the diff cannot be read, the owner's `unavailable` list includes
`submodules`. Recover the child's branch and local changes before
finishing a removal. Publication still refuses a plan that drops a link.

Status includes untracked files or directory names even when the local
Git preference hides them. Ignored files stay excluded. The inventory
does not change the checkout's index or preferences.

The inventory keeps status information locally. It neither stages files
nor backs up uncommitted content. Preserve unfinished files privately and
stage a qualified Git bundle before retiring the checkout.

### When another agent changes a branch or worktree

The scan lists local branches and worktree registrations twice in each
repository. A peer can advance a branch or add the first linked checkout
while the primary checkout stays unchanged. When the two readings differ,
the store counts as incomplete. The scan retains the opening list in
`branches` or `worktrees` and adds its name to `unavailable`. Compare
that list with `closing_branches` or `closing_worktrees`. A null closing
list means Git could not repeat the read. A stable scan omits both extra
fields.

Use a fresh, stable inventory before choosing what to recover. The counts
refer to opening lists. A newly listed worktree can have local edits
that the current scan has never inspected. These comparisons detect
changes between reads. They cannot establish a simultaneous snapshot
of all repositories or detect changes that reverted between reads.

If `incomplete_stores` is positive, inspect the affected rows' `unavailable`
lists. A failed initial branch, worktree or status read has a null value. An
unreadable registration can leave part of the submodule tree unobserved.
A missing tracked `.gitmodules` file also marks that store incomplete.
When a registered checkout has a broken Git marker or cannot be read,
`unreadable_submodules` lists its path on the parent row. Other readable
stores stay in the same snapshot. An uninitialized child may legitimately
have no directory or Git marker. If the configured workspace itself is
missing or is only a subdirectory, look for `git_inventory.blocker`.
Use the surviving commit IDs to locate the corresponding work and recheck
the missing fields before calling the inventory complete. An inventory
records names and IDs. Stage the completed change to preserve its Git
objects independently of the checkout.

## Stage files for Hugging Face

Use the existing artifact publisher's `--stage` command with the configured
`hub_state`. Give it the run's exact manifest and its selected proof-cache
exports, Lean translations and compiled modules, or model checkpoints with
their optimizer state. Retain source hashes and the Lean toolchain identity
with compiled outputs. Keep the approved repository visibility for each run.
Staging copies and verifies the selected bytes before the periodic run. A worker can stage files from
a temporary directory before its checkout closes. Preserve the run's original
qualification and provenance files with the manifest.

Keep the worker's manifest and original files until `--stage` succeeds.
The command verifies the selected objects before putting a new manifest
in the queue. If the last file fails, the earlier objects stay available
for an explicit retry. Another worker can stage the same bytes for a
different destination without completing the failed request.

Keep matching Lean sources and compiled modules in the same manifest.
A release with 576 pairs has 1,152 paths. The Hub rejected a single
lookup of that size. The publisher checks at most 256 paths per request
at one repository revision. An incomplete request or a conflict in the
last batch stops delivery before any upload. The publisher still makes
one commit for the missing files. It verifies every batch at the new
revision before saving the receipt. If verification stops after the
commit, retry the same manifest to check the files already delivered.

A direct `--apply` also records its manifest after preparing the upload
and before sending the commit. If the response is lost, retry with the
same manifest so the publisher can check what reached the Hub.

Before uploading, the publisher records repository visibility, the current
revision and any paths already present. If none of the selected files exist,
the observation records `all_missing` as true. Older nonempty path lists
remain valid. The publisher checks visibility again just before sending the
commit and before issuing a receipt. These checks can detect a visibility
change but cannot lock the remote settings during an upload.

Once the Hub returns a commit ID, the publisher records every path it
expects at that revision. This lets another worker recover from an
interrupted readback without recreating a file someone removed. A receipt
still requires a complete readback. If a commit response was lost, the
retry uses the last known listing and checks the current Hub revision.

Offline inspection reports `remote_recheck_required` when the timer has
the observations and staged objects it needs to retry. A file missing
locally must have a recorded remote path. Otherwise the timer waits for
the missing object. The retry checks the same observations, visibility
and file identities and reads any remaining uploads from staged objects.
If the files are present, it saves a receipt without a second commit.
If visibility changed or a recorded path disappeared or changed, inspect
the handoff and the repository before selecting a new upload.

Use a single JSON object with exactly `repo_id`, `repo_type` and a nonempty
`files` array. Each file needs `source` (an absolute path), `path` (its Hub
destination), `bytes`, `sha256` and `git_blob_sha1`. Keep extra annotations in
a separate provenance file. Staging and direct publication reject repeated
fields and conflicting destination paths before retaining a manifest or
contacting the Hub.

The periodic runner uses the existing repo type and Publicus destination from
the manifest. It retries pending staged artifacts, verifies the published
file identities, and skips manifests with a matching immutable receipt.

Before removing the source checkout, run `python publish.py run --inspect`
from the configured publisher directory. Under `huggingface` in the
resulting report, find your `manifest_sha256`. The `ready` status means
the local objects match the recorded sizes, SHA-256 and Git blob IDs.
A completed entry points to its receipt and immutable Hub revision.
Inspection and delivery both check pending object bytes against the two
recorded digests. Both skip payload reads for completed entries.

After the last payload check, staging, inspection and scheduled delivery
recheck each selected file's identity, size and timestamps. If a checkpoint
changes while a later module is being read, staging stops before listing
the new manifest. A pending entry that changes during inspection reports
`invalid_staged_input`. Keep the originals and retry after resolving the
mismatch. Other workers can add unrelated files during the check.

Inspection also checks the destination paths accepted by the uploader.
Use relative UTF-8 paths with single forward slashes. Avoid hidden
components, dot segments, control characters and the root files
`README.md` and `config.json`. A file and a directory cannot share the
same destination in one release. For example, use `Law/Main.lean` and
`Law/Main.olean` together and keep `Law` as their directory. A bad path
holds the whole manifest. Other manifests continue independently.

The uploader gets private copies of the checked manifest and publisher
script for each attempt. Before contacting the upload API, it checks all
missing objects and copies their verified bytes into a private directory
for that attempt. This keeps a concurrent replacement in the shared
store from changing an upload in progress. Reserve temporary space for
one copy of each distinct missing payload. On success or a handled error,
the uploader removes the copies and keeps the durable originals. A retry
checks the remote revision again before sending anything. Duplicate or
unexpected file listings cannot confirm a release.

The uploader requires a complete commit ID for the current Hub revision
and a definite public or private repository status. It uses that commit
as the expected parent. If the Hub accepts a commit but its response
lacks a complete revision, the uploader leaves the handoff unconfirmed.
Keep the manifest and staged bytes. On retry, the uploader checks the
current revision for each selected file and can finish without sending
the same content again.

Saved manifests and receipts must be regular files in the durable store.
A symbolic link to a worker's copy can break when the checkout closes.
A retry accepts a reformatted receipt only when all fields, values and
JSON types agree.

Workers should use distinct destination prefixes for new results and
retain the pinned manifest for retries. If a run reports
`invalid_staged_input` or `invalid_receipt`, compare the record with
the original handoff. Duplicate JSON fields, even inside a file entry,
make the record ambiguous. Keep the original evidence during recovery.

## Stage a Git publication

An agent with a completed integration can stage the exact commit from an
isolated branch or worktree. Use a `git-main-publication/v1` JSON manifest.
Its `evidence` contains the absolute path and SHA-256 of the corresponding
qualification or archive receipt. Each element of `steps` contains the
absolute Git `source`, its `origin`, the expected remote `base`, the exact
`commit`, and `links`. Each changed or newly added gitlink has a `path`,
child `origin`, and pinned child `commit`. Put child steps before the parent.
Git origins use the project's existing endomorphosis repositories.

For a registered submodule, the selected parent commit must declare exactly
one path and URL for the changed gitlink. Use the child's GitHub origin
from that declaration. Include a link when its registration changes
repository, even if the child commit stays the same. A change only to
the tracking branch leaves the link unchanged. Both staging and restoration
use the root registration file even when the source is a subdirectory.

If the plan also publishes the child, the parent
must pin that step's exact commit. Editing a working copy of `.gitmodules`
does not change the selected commit.

Staging checks the committed registration when its bytes are present.
A tree-only Git store may lack the unchanged registration from the base.
In that case the isolated publisher reads it from the checked parent
origin before it pushes the parent. An unresolved or conflicting registration
keeps the bundle staged. For raw gitlinks with no `.gitmodules` in either
commit, the plan supplies the child origin.

```sh
python publish.py stage-git /absolute/path/to/qualified-publication.json
python publish.py run --inspect
```

Staging saves the commit chain and its receipt outside the worker checkout.
On a repeated staging request, the publisher checks the stored evidence,
plan and every bundle before it confirms that the staged copy is usable.
Retain the original worktree until staging succeeds.

When a peer publishes a replacement, keep the superseded plan, evidence
and bundles together in `git-retained/<job>` under the same state directory.
First verify the replacement on each origin and check the changed files,
including the parent gitlinks. Hold the publication and shared Git locks
while moving the original job. The next inventory reports whether the
retained copy is readable and whether it has a publication receipt.

Retrying the exact plan cannot reactivate a retained job. If a second copy
is also in `git-ready`, the runner reports a conflict for that job. Keep both
copies for reconciliation. A damaged retained copy still reserves its job ID.
A new plan for the same origin can proceed with the current base and its own
evidence. Check each remote before retrying, since a push already sent can
finish after an interruption.

Before the first push, the runner checks all selected branches and child
pins. It restores each pending commit in a separate temporary repository,
checks the committed child registrations and enforces the local CI setting
for each pending tip. It then reads the heads again for multi-repository
plans. If a parent has already moved or one of the commits fails those
checks, the runner keeps the entire selection staged. A retry can recognize
a child that already landed and publish the remaining steps in order.
An inspection previews the remote refs without restoring or pushing.
Agents can stage independent work while a publication run is active.
If the original worktree disappears, the publisher restores the selected
chain in an isolated repository. For a linear update it fetches the
selected base at depth one. A merge can depend on an older fork. The
publisher then deepens the history until it can reach all the commits
listed as bundle prerequisites from the same main tip. This keeps
previously deleted files out of the outgoing pack. If main moves or the
history stops growing before the fork is visible, the job stays staged.

If a bundle references an older blob, the
restore can read it from the verified GitHub base. For a push over HTTP or
HTTPS, the temporary repository skips the search for delta bases. This can
increase the outgoing pack size, but avoids downloading old files just to
compress their replacements. The publisher checks the remote head
advertised during the push. A changed remote head or child pin
is reported with the staged bundle intact so the agent can reconcile a new
plan.

### When related handoffs arrive out of order

The runner takes one snapshot of the staged jobs at the start of each Git
pass. It checks the recorded plans and recovery files, then orders pending
deliveries by repository and exact commit. Suppose two agents stage updates
from A to B and from B to C. The runner delivers B first even if the second
agent finished staging earlier. If a separate parent handoff pins B, the
runner delivers that parent before moving the child to C. Jobs outside the
snapshot wait for the next scheduled pass.

Among ready jobs the runner keeps arrival order. If some pins form a cycle,
it processes independent work first and tries the remaining plans in arrival
order. Each handoff still needs its original evidence and bundle digests,
current remote heads and exact child pins. Inspection reports the actual
heads before any delivery. Conflicts stay staged for reconciliation.

If a push might have landed but the runner could not complete its receipt,
the runner holds any later job that uses that exact head as a base or child
pin. The next pass can recognize a successful push by its remote commit,
save its receipt and then continue the chain. Keep the staged files intact.

A parent receipt also checks the exact child heads. If the parent push
loses its readback or receipt, the runner keeps those child commits in
place for the rest of that pass. Other parents can still pin a child
that already has its own receipt. After the next pass confirms the
parent, queued child updates can proceed without repeating the push.

A retry can also lose access to a remote before the first push of that
pass. The runner protects the selected commits it found on `main` and
those it could not check, including their exact child pins. Once a read
shows that an origin is still at the base or has moved elsewhere, that
step no longer reserves its child pins for receipt recovery. Unrelated
handoffs can continue. Keep the original handoff in place during an
outage so the runner can finish the receipt when access returns.

### When another agent publishes during a handoff

Before sending a parent update, the pre-push hook checks the advertised
parent revision and reads each selected child's current `main`. It stops
if the child has moved. Between updates the runner checks the saved plan,
evidence and bundles against the files it started with. Before it writes a
completion receipt, it checks each selected branch again and verifies
the recovery files.

Each repository advances separately. If a peer pushes after the hook,
a parent can already be public when the runner reports a conflict.
Keep the staged job and inspect both remote heads. If all selected tips
still match, the runner can recover a missing receipt without repeating
a push. Restore damaged files from their verified copies before retrying.
If a branch has advanced beyond the selected commit, preserve the newer
work and stage a reconciled plan with current bases.

A completed job retains its plan, evidence, bundles and ordered remote
readbacks. Every cycle checks the saved plan bytes, job and evidence digests,
each bundle against its recorded digest, step order, destinations, old and
new commits, and outcome of each step. Missing or damaged backup files are
reported locally. The receipt stays in place and the runner makes no remote
request for that job. Restore the affected files from a verified copy.
The Datasets, Hallucinate and Workspace publisher also records each
repository role, normal fast-forward flag and return code. The reader
checks those exact roles against the selected origins and requires
a successful fast-forward with an integer exit code of zero. A valid
receipt prevents a second push even when a newer commit has landed.

Some earlier review jobs saved the full Git push output. For these
jobs the reader checks the destination, the source branch, one successful
fast-forward to main and the old and new commit prefixes. It also checks
the recorded times and reconstructs the expected pre-push script digest
from the plan. Earlier scripts checked the advertised refs. Later ones
also checked the selected child commits. The reader accepts both formats
without executing the saved text. It leaves shorter receipts unchanged.

If a saved transcript conflicts with its summary, the job stays blocked.
Recover the original receipt and compare it with the remote history
before retrying. Excessively nested JSON in one plan, bundle list or
receipt also blocks only that job. Unrelated deliveries can proceed.

An interruption before the receipt becomes visible leaves the job ready for
another check of the remote tip. If that tip already matches, the publisher
records the match without pushing again. A damaged or inconsistent receipt
blocks that job. Preserve it and reconcile the remote history with the
original plan before restoring a verified copy. Other jobs can still run.

Dirty or divergent work stays in the inventory until its owning agent stages
a commit or a reviewed recovery archive. The runner never commits a worktree
automatically. Each inventory is checked against its content digest. A
failed check appears under `git_inventory.blocker` in the run report,
alongside the separate GitHub and Hugging Face outcomes.

## Host configuration

Put `config.json` beside the installed script or pass `--config`. Set
`workspace`, `hub_state`, `hub_publisher`, and `hub_publisher_sha256`.
Two independent options extend the local inventory. Both default to
`false` and take a JSON Boolean.

* `include_nested_project_worktrees` covers registered worktrees of
  deeper submodules inside the workspace.
* `include_registered_tmp_worktrees` covers verified registrations under
  `/tmp`.

Neither setting stages edits or grants publication permission.

Set `git_publication_lock` to the absolute path of the existing shared Git
publisher lock on hosts that already use one. When its owner is active,
Git jobs stay staged while the Hugging Face queue can proceed.

The four shared settings above must be present before either publisher
starts. With complete settings, a missing or changed Hub uploader stops
only Hub delivery. An invalid Git lock setting or local CI choice stops
only Git delivery. The other destination can finish, and the runner
still records the worktree inventory.

For a queue failure, look for `queue_unavailable` and its `blocker` in the
printed run report. The command exits with status 1 after saving it.
Check both destinations before retrying. Restore the affected resource
or setting, leave the original bundles and receipts in place, and run
`python publish.py run --inspect`. The next pass can reuse completed
deliveries.

For work qualified locally, set `local_ci_only` to `true`. Put `[skip ci]`
on every selected GitHub tip, including parent commits that update
gitlinks. The runner restores and checks each tip before pushing, and
leaves an unmarked commit staged. GitHub's marker covers workflows that
respond to push and pull request events. See
[GitHub's workflow documentation](https://docs.github.com/en/actions/how-tos/manage-workflow-runs/skip-workflow-runs).
Keep the state directory durable and private. The runner uses the user's
existing GitHub and Hugging Face authentication. Copy the supplied user units
to the user systemd directory and enable `legalir-periodic-publication.timer`.
Review `state/runs/` for each attempt and `state/git-ready/` for the staged
Git receipts. The timer persists across a missed run.

```sh
systemctl --user enable --now legalir-periodic-publication.timer
systemctl --user start --no-block legalir-periodic-publication.service
systemctl --user list-timers legalir-periodic-publication.timer
```
