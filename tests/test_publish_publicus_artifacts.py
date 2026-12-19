import hashlib
import json
from pathlib import Path
from types import SimpleNamespace

import pytest

from scripts import publish_publicus_artifacts as publisher


PAYLOAD = b'authored checkpoint fixture bytes\n'
BASE = '1' * 40
NEXT = '2' * 40


def git_blob(body):
    return hashlib.sha1(f'blob {len(body)}\0'.encode() + body, usedforsecurity=False).hexdigest()


class Hub:
    def __init__(self, *, private=False):
        self.private = private
        self.tip = BASE
        self.revisions = {BASE: {}}
        self.commits = 0
        self.lookups = []
        self.fail_after_commit = False

    def repo_info(self, repo, *, repo_type, revision):
        assert (repo, repo_type, revision) == ('Publicus/fixture', 'dataset', 'main')
        return SimpleNamespace(sha=self.tip, private=self.private)

    def get_paths_info(self, repo, paths, *, repo_type, revision, token):
        self.lookups.append((revision, token))
        return [self.revisions[revision][path] for path in paths if path in self.revisions[revision]]

    def create_commit(self, repo, *, parent_commit, operations, **kwargs):
        assert self.tip == parent_commit and kwargs['revision'] == 'main'
        self.commits += 1
        self.revisions[NEXT] = dict(self.revisions[self.tip])
        for row in operations:
            body = Path(row['path_or_fileobj']).read_bytes()
            path = row['path_in_repo']
            self.revisions[NEXT][path] = SimpleNamespace(path=path, size=len(body), lfs=None,
                                                        blob_id=git_blob(body))
        self.tip = NEXT
        if self.fail_after_commit:
            raise ConnectionError('response lost')
        return SimpleNamespace(oid=NEXT)


@pytest.fixture
def selection(tmp_path):
    source = tmp_path / 'original.bin'
    source.write_bytes(PAYLOAD)
    row = {'source': str(source), 'path': 'releases/checkpoint.bin', 'bytes': len(PAYLOAD),
           'sha256': hashlib.sha256(PAYLOAD).hexdigest(), 'git_blob_sha1': git_blob(PAYLOAD)}
    raw = json.dumps({'repo_id': 'Publicus/fixture', 'repo_type': 'dataset', 'files': [row]}).encode()
    return raw, source, row, tmp_path / 'state'


def reconcile(selection, hub, *, apply=True):
    raw, _, _, state = selection
    return publisher.reconcile(raw, state, api=hub, add_operation=dict, apply=apply)


def test_check_upload_and_reuse_with_missing_original(selection):
    hub = Hub()
    _, source, row, state = selection
    assert reconcile(selection, hub, apply=False)['missing'] == [row['path']]
    assert not state.exists()
    first = reconcile(selection, hub)
    source.unlink()
    assert reconcile(selection, hub) == first
    assert hub.commits == 1
    assert first['revision'] == NEXT
    assert first['anonymous_verification']
    assert hub.lookups == [(BASE, False), (BASE, False), (NEXT, False), (NEXT, False)]
    assert (state / f'{first["manifest_sha256"]}-{NEXT}.json').exists()


def test_resume_from_staged_object_and_saved_manifest(selection):
    raw, source, row, state = selection
    hub = Hub(private=True)
    staged = publisher.stage_manifest(raw, state)
    assert staged['staged_files'] == 1
    assert hub.lookups == []
    source.unlink()
    cached = (Path(staged['manifest']).read_bytes(), *selection[1:])
    result = reconcile(cached, hub)
    assert hub.commits == 1
    assert (state / 'manifests' / f'{result["manifest_sha256"]}.json').read_bytes() == raw
    assert not result['anonymous_verification']
    assert hub.lookups == [(BASE, None), (NEXT, None)]


def test_lost_response_does_not_cause_second_commit(selection):
    hub = Hub()
    hub.fail_after_commit = True
    with pytest.raises(ConnectionError, match='response lost'):
        reconcile(selection, hub)
    selection[1].unlink()
    assert reconcile(selection, hub)['revision'] == NEXT
    assert hub.commits == 1


def test_existing_lfs_content_and_conflict(selection):
    hub = Hub()
    _, source, row, _ = selection
    lfs = SimpleNamespace(sha256=row['sha256'])
    hub.revisions[BASE][row['path']] = SimpleNamespace(path=row['path'], size=len(PAYLOAD), lfs=lfs)
    source.unlink()
    assert reconcile(selection, hub)['revision'] == BASE
    lfs.sha256 = '0' * 64
    with pytest.raises(ValueError, match='remote artifact conflicts'):
        reconcile(selection, hub)
    assert hub.commits == 0


def test_local_payload_mismatch_never_reaches_commit(selection):
    hub = Hub()
    selection[1].write_bytes(b'x' * len(PAYLOAD))
    with pytest.raises(ValueError, match='artifact bytes or identity changed'):
        reconcile(selection, hub)
    assert hub.commits == 0


@pytest.mark.parametrize('child', ('objects', 'manifests'))
def test_stage_refuses_redirected_state_directories(selection, child):
    raw, _, _, state = selection
    elsewhere = state.parent / 'other-directory'
    elsewhere.mkdir()
    state.mkdir()
    (state / child).symlink_to(elsewhere, target_is_directory=True)
    with pytest.raises(ValueError, match='requires a real directory'):
        publisher.stage_manifest(raw, state)
    assert list(elsewhere.iterdir()) == []


@pytest.mark.parametrize('stage', ['operation', 'commit'])
@pytest.mark.parametrize('change', ['replace', 'rewrite', 'remove'])
def test_upload_uses_only_the_bytes_checked_before_dispatch(selection, stage, change):
    raw, source, row, state = selection
    publisher.stage_manifest(raw, state)
    source.unlink()
    cached = state / 'objects' / row['sha256']
    seen = []

    def replace():
        if change == 'remove':
            cached.unlink()
        elif change == 'replace':
            new = state / 'replacement'
            new.write_bytes(b'x' * len(PAYLOAD))
            new.replace(cached)
        else:
            cached.chmod(0o600)
            cached.write_bytes(b'y' * len(PAYLOAD))

    class DelayedRead(Hub):
        def create_commit(self, repo, *, operations, **kwargs):
            if stage == 'commit':
                replace()
            for operation in operations:
                f = Path(operation['path_or_fileobj'])
                seen.append(f)
            return super().create_commit(repo, operations=operations, **kwargs)

    def add(**kwargs):
        if stage == 'operation':
            replace()
        return kwargs

    hub = DelayedRead()
    try:
        result = publisher.reconcile(raw, state, api=hub, add_operation=add, apply=True)
    finally:
        if NEXT in hub.revisions:
            assert hub.revisions[NEXT][row['path']].blob_id == git_blob(PAYLOAD)
    assert result['revision'] == NEXT
    assert len(seen) == 1 and not seen[0].exists()
    assert not list(state.glob('.upload-*'))


def test_shared_content_stays_identical_across_two_destinations(selection):
    raw, _, row, state = selection
    manifest = json.loads(raw)
    manifest['files'].append(dict(row, path='releases/copy.bin'))
    raw = json.dumps(manifest).encode()
    cached = state / 'objects' / row['sha256']
    names = []

    def add(**kwargs):
        names.append(Path(kwargs['path_or_fileobj']))
        if len(names) == 1:
            cached.unlink()
        return kwargs

    hub = Hub()
    receipt = publisher.reconcile(raw, state, api=hub, add_operation=add, apply=True)
    assert len(receipt['files']) == len(names) == 2
    assert names[0] == names[1] and not names[0].exists()
    assert {i.blob_id for i in hub.revisions[NEXT].values()} == {git_blob(PAYLOAD)}


@pytest.mark.parametrize('phase', ['initial', 'after_commit'])
@pytest.mark.parametrize('conflict', ['duplicate', 'first_wrong', 'last_wrong', 'unsolicited'])
def test_conflicting_remote_listing_cannot_seal_a_receipt(selection, phase, conflict):
    _, _, row, state = selection
    valid = SimpleNamespace(path=row['path'], size=len(PAYLOAD), lfs=None, blob_id=git_blob(PAYLOAD))
    other = SimpleNamespace(path='extra.bin' if conflict == 'unsolicited' else row['path'],
                            size=len(PAYLOAD), lfs=None, blob_id='3' * 40)

    class ConflictingListing(Hub):
        def get_paths_info(self, repo, paths, *, repo_type, revision, token):
            if phase == 'after_commit' and revision == BASE:
                return []
            if conflict == 'duplicate':
                return [valid, valid]
            return [valid, other] if conflict == 'last_wrong' else [other, valid]

    hub = ConflictingListing()
    with pytest.raises(ValueError, match='remote artifact'):
        reconcile(selection, hub)
    assert hub.commits == (1 if phase == 'after_commit' else 0)
    assert not list(state.glob('*.json'))


def test_upload_snapshot_disappears_on_lost_response(selection):
    _, _, row, state = selection
    paths = []

    class ResponseLost(Hub):
        def create_commit(self, repo, *, operations, **kwargs):
            paths.extend(Path(op['path_or_fileobj']) for op in operations)
            return super().create_commit(repo, operations=operations, **kwargs)

    hub = ResponseLost()
    hub.fail_after_commit = True
    with pytest.raises(ConnectionError):
        reconcile(selection, hub)
    assert paths and not any(p.exists() for p in paths)
    assert (state / 'objects' / row['sha256']).read_bytes() == PAYLOAD
    assert not list(state.glob('.upload-*'))
    assert reconcile(selection, hub)['revision'] == NEXT and hub.commits == 1


@pytest.mark.parametrize('change', ['bytes', 'git_blob_sha1'])
def test_content_reuse_requires_both_identities_and_size(selection, change):
    raw, _, row, state = selection
    second = dict(row, path='releases/second.bin')
    second[change] = len(PAYLOAD) + 1 if change == 'bytes' else '0' * 40
    manifest = json.loads(raw)
    manifest['files'].append(second)
    hub = Hub()
    with pytest.raises(ValueError):
        publisher.reconcile(json.dumps(manifest).encode(), state, api=hub,
                            add_operation=dict, apply=True)
    assert not hub.commits
    assert not list(state.glob('.upload-*'))


def test_invalid_second_artifact_never_dispatches_the_first(selection):
    raw, _, row, state = selection
    second = dict(row, path='releases/second.bin', sha256='1' * 64)
    manifest = json.loads(raw)
    manifest['files'].append(second)
    hub = Hub()
    started = []

    def capture(**kwargs):
        started.append(kwargs)
        return kwargs

    with pytest.raises(ValueError, match='artifact bytes or identity changed'):
        publisher.reconcile(json.dumps(manifest).encode(), state, api=hub,
                            add_operation=capture, apply=True)
    assert started == [] and hub.commits == 0
    assert not list(state.glob('.upload-*'))


def test_remote_listing_requires_integer_bytes(selection):
    _, source, row, state = selection
    source.write_bytes(b'a')
    row.update(bytes=1, sha256=hashlib.sha256(b'a').hexdigest(), git_blob_sha1=git_blob(b'a'))
    hub = Hub()
    hub.revisions[BASE][row['path']] = SimpleNamespace(path=row['path'], size=True,
                                                        lfs=None, blob_id=git_blob(b'a'))
    raw = json.loads(selection[0])
    raw['files'] = [row]
    with pytest.raises(ValueError, match='remote artifact'):
        publisher.reconcile(json.dumps(raw).encode(), state, api=hub, add_operation=dict, apply=True)
    assert not hub.commits and not list(state.glob('*.json'))


@pytest.mark.parametrize('mode', ['stage', 'inspect', 'apply'])
@pytest.mark.parametrize('defect', [
    'repeated_repo', 'repeated_source', 'repeated_sha', 'undeclared_manifest_field',
    'undeclared_artifact_field', 'file_as_parent', 'non_utf8_destination',
])
def test_invalid_handoff_stops_before_retention_or_hub_query(selection, mode, defect):
    raw, _, row, state = selection
    manifest = json.loads(raw)
    if defect == 'file_as_parent':
        # A byte sort alone puts Law.lean between the colliding destinations.
        manifest['files'] = [dict(row, path=name) for name in ('Law/Claim.lean', 'Law.lean', 'Law')]
    elif defect == 'non_utf8_destination':
        manifest['files'][0]['path'] = 'Law/\ud800.lean'
    elif defect == 'undeclared_manifest_field':
        manifest['revision'] = 'other'
    elif defect == 'undeclared_artifact_field':
        manifest['files'][0]['destination'] = 'unverified.lean'
    raw = json.dumps(manifest).encode()
    if defect == 'repeated_repo':
        raw = raw.replace(b'"repo_id":', b'"repo_id":"Publicus/other","repo_id":')
    elif defect == 'repeated_source':
        raw = raw.replace(b'"source":', b'"source":"/other","source":')
    elif defect == 'repeated_sha':
        raw = raw.replace(b'"sha256":', b'"sha256":"other","sha256":')

    def unexpected_query(*args, **kwargs):
        pytest.fail("invalid selection reached the Hub")

    with pytest.raises(ValueError):
        if mode == 'stage':
            publisher.stage_manifest(raw, state)
        else:
            publisher.reconcile(raw, state, api=SimpleNamespace(repo_info=unexpected_query),
                                add_operation=dict, apply=mode == 'apply')
    assert not state.exists()


def test_sibling_lean_sources_and_compiled_artifacts_share_a_directory(selection):
    raw, _, row, state = selection
    paths = ['Law.lean', 'Law/Claim.lean', 'Law/Claim.olean', 'Law/§101/Proof.lean']
    manifest = dict(json.loads(raw), files=[dict(row, path=path) for path in paths])
    data = json.dumps(manifest).encode()
    staged = publisher.stage_manifest(data, state)
    assert Path(staged['manifest']).read_bytes() == data
    assert staged['staged_files'] == len(paths)
    result = publisher.reconcile(data, state, api=Hub(), add_operation=dict, apply=True)
    assert [file['path'] for file in result['files']] == paths
    assert result['manifest_sha256'] == hashlib.sha256(data).hexdigest()


@pytest.mark.parametrize("phase", ["inspect", "parent", "reply"])
@pytest.mark.parametrize("invalid", [None, "main", "a" * 39, "g" * 40, "0" * 40])
def test_publication_needs_a_fixed_revision(selection, phase, invalid):
    """A moving name can return the expected payload while losing its commit."""
    class UnpinnedHub(Hub):
        def create_commit(self, *args, **kwargs):
            actual = super().create_commit(*args, **kwargs)
            if phase == "reply":
                self.revisions[invalid] = self.revisions[actual.oid]
                return SimpleNamespace(oid=invalid)
            return actual

    hub = UnpinnedHub()
    if phase != "reply":
        hub.revisions[invalid] = hub.revisions[BASE]
        hub.tip = invalid
    with pytest.raises(ValueError, match="revision"):
        reconcile(selection, hub, apply=phase != "inspect")

    _, source, _, state = selection
    if phase == "reply":
        assert hub.commits == 1 and hub.lookups == [(BASE, False)]
        assert not list(state.glob("*.json"))
        source.unlink()
        assert reconcile(selection, hub)["revision"] == NEXT
        assert hub.commits == 1
    else:
        assert not hub.lookups and hub.commits == 0
        assert not state.exists()


@pytest.mark.parametrize("value", [None, "false", 0, 1])
def test_publication_needs_explicit_visibility(selection, value):
    hub = Hub(private=value)
    with pytest.raises(ValueError, match="visibility"):
        reconcile(selection, hub)
    assert not hub.lookups and hub.commits == 0
    assert not selection[3].exists()


@pytest.mark.parametrize("change", [
    "reformatted", "revision-repeated", "size-repeated", "integer-visibility", "float-bytes", "link",
])
def test_publication_retry_checks_retained_receipt(selection, change):
    hub = Hub()
    first = reconcile(selection, hub)
    _, source, _, state = selection
    record = state / f'{first["manifest_sha256"]}-{NEXT}.json'
    saved = record.read_text()
    record.unlink()
    if change == "link":
        worker = source.with_name("worker-receipt.json")
        worker.write_text(saved)
        record.symlink_to(worker)
    else:
        edited = {
            "reformatted": json.dumps(first, indent=2),
            "revision-repeated": '{"revision": "stale", ' + saved[1:],
            "size-repeated": saved.replace('"bytes":', '"bytes": 0, "bytes":'),
            "integer-visibility": saved.replace('"anonymous_verification": true', '"anonymous_verification": 1'),
            "float-bytes": saved.replace(f'"bytes": {len(PAYLOAD)}', f'"bytes": {len(PAYLOAD)}.0'),
        }[change]
        assert edited != saved
        record.write_text(edited)
    before = record.read_bytes()
    source.unlink()
    if change == "reformatted":
        assert reconcile(selection, hub) == first
    else:
        with pytest.raises((ValueError, OSError)):
            reconcile(selection, hub)
    assert hub.commits == 1 and record.read_bytes() == before


def test_publication_stage_requires_its_own_retained_manifest(selection):
    raw, source, _, state = selection
    worker = source.with_name("worker-manifest.json")
    worker.write_bytes(raw)
    records = state / "manifests"
    records.mkdir(parents=True)
    retained = records / f"{hashlib.sha256(raw).hexdigest()}.json"
    retained.symlink_to(worker)
    with pytest.raises((ValueError, OSError)):
        publisher.stage_manifest(raw, state)
    assert retained.is_symlink() and worker.read_bytes() == raw

@pytest.mark.parametrize("mode", ["stage", "apply"])
@pytest.mark.parametrize("problem", ["wrong-bytes", "missing"])
def test_failed_attempt_cannot_be_completed_by_a_different_worker(selection, mode, problem):
    from scripts.periodic_publication import hf_publish

    raw, source, first, state = selection
    repo = "Publicus/autoformalization-artifacts"
    payload = b"theorem local_result : True := by trivial\n"
    bad_path = source.with_name("proposed.lean")
    if problem == "wrong-bytes":
        bad_path.write_bytes(b"x" * len(payload))
    other = dict(source=str(bad_path), path="first/Proof.lean", bytes=len(payload),
                 sha256=hashlib.sha256(payload).hexdigest(), git_blob_sha1=git_blob(payload))
    first_job = dict(json.loads(raw), repo_id=repo, files=[first, other])
    failed = json.dumps(first_job).encode()
    hub = Hub()

    def info(name, *, repo_type, revision):
        assert (name, repo_type, revision) == (repo, "dataset", "main")
        return SimpleNamespace(sha=BASE, private=False)

    hub.repo_info = info
    with pytest.raises((ValueError, FileNotFoundError)):
        if mode == "stage":
            publisher.stage_manifest(failed, state)
        else:
            publisher.reconcile(failed, state, api=hub, add_operation=dict, apply=True)
    assert hub.commits == 0
    assert (state / "objects" / first["sha256"]).read_bytes() == PAYLOAD

    # A different worker owns the same file bytes, but only its own destination.
    peer = source.with_name("accepted.lean")
    peer.write_bytes(payload)
    peer_file = dict(other, path="second/Proof.lean", source=str(peer))
    second = json.dumps(dict(first_job, files=[peer_file])).encode()
    accepted = publisher.stage_manifest(second, state)

    def ready():
        return {r["manifest_sha256"]: r["status"] for r in
                hf_publish.run_pending_hub(state, Path(publisher.__file__), inspect=True)}

    assert ready() == {accepted["manifest_sha256"]: "ready"}
    retry = publisher.stage_manifest(failed, state)
    assert ready() == {accepted["manifest_sha256"]: "ready", retry["manifest_sha256"]: "ready"}


@pytest.mark.parametrize("mode", ["stage", "apply"])
def test_publication_exposes_manifest_after_checks_and_before_dispatch(selection, monkeypatch, mode):
    raw, _, row, state = selection
    manifest = state / "manifests" / (hashlib.sha256(raw).hexdigest() + ".json")
    checked = []
    verify = publisher._check_bytes

    def observe(path, artifact, destination=None):
        version = verify(path, artifact, destination)
        if path == state / "objects" / row["sha256"]:
            checked.append(manifest.exists())
        return version

    monkeypatch.setattr(publisher, "_check_bytes", observe)
    if mode == "stage":
        publisher.stage_manifest(raw, state)
    else:
        class ObservedHub(Hub):
            def create_commit(self, *args, **kwargs):
                assert manifest.read_bytes() == raw
                return super().create_commit(*args, **kwargs)

        hub = ObservedHub()
        hub.fail_after_commit = True
        with pytest.raises(ConnectionError, match="response lost"):
            reconcile(selection, hub)
        assert hub.commits == 1
    assert checked and not any(checked)
    assert manifest.read_bytes() == raw


@pytest.mark.parametrize('operation', ['stage', 'inspect', 'scheduled'])
@pytest.mark.parametrize('change', ['unlink', 'replace', 'rewrite', 'unrelated'])
def test_complete_pending_handoff_at_final_file(selection, monkeypatch, operation, change):
    """The first checkpoint must still be available after the last Lean file."""
    from scripts.periodic_publication import hf_publish

    raw, source, checkpoint, state = selection
    module = source.with_name("Proof.lean")
    proof = b"theorem holder : True := by trivial\n"
    module.write_bytes(proof)
    lean = dict(source=str(module), path="releases/Proof.lean", bytes=len(proof),
                sha256=hashlib.sha256(proof).hexdigest(), git_blob_sha1=git_blob(proof))
    raw = json.dumps(dict(json.loads(raw), files=[checkpoint, lean],
                          repo_id="Publicus/autoformalization-artifacts")).encode()
    manifest = state / "manifests" / (hashlib.sha256(raw).hexdigest() + ".json")
    objects = state / "objects"
    first = objects / checkpoint["sha256"]
    last = objects / lean["sha256"]
    if operation != "stage":
        publisher.stage_manifest(raw, state)
        source.unlink()
        module.unlink()

    calls = []
    original = publisher._check_bytes if operation == "stage" else hf_publish._inspect_object

    def after_read(path, *args, **kwargs):
        checked = original(path, *args, **kwargs)
        if path in (first, last):
            calls.append(path)
        if path == last:
            assert first.read_bytes() == PAYLOAD
            if change == "unlink":
                first.unlink()
            elif change == "replace":
                replacement = state / "replacement"
                replacement.write_bytes(b"x" * len(PAYLOAD))
                replacement.replace(first)
            elif change == "rewrite":
                first.chmod(0o600)
                first.write_bytes(b"x" * len(PAYLOAD))
            else:
                (objects / hashlib.sha256(b"other").hexdigest()).write_bytes(b"other")
        return checked

    if operation == "stage":
        monkeypatch.setattr(publisher, "_check_bytes", after_read)
        if change == "unrelated":
            assert publisher.stage_manifest(raw, state)["staged_files"] == 2
            assert manifest.read_bytes() == raw
        else:
            with pytest.raises((ValueError, FileNotFoundError)):
                publisher.stage_manifest(raw, state)
            assert not manifest.exists()
    else:
        monkeypatch.setattr(hf_publish, "_inspect_object", after_read)
        dispatched = []

        def local_only(*args, **kwargs):
            dispatched.append(args)
            return SimpleNamespace(returncode=1)

        monkeypatch.setattr(hf_publish.subprocess, "run", local_only)
        result, = hf_publish.run_pending_hub(
            state, Path(publisher.__file__), inspect=operation == "inspect")
        if change == "unrelated":
            assert result["status"] == ("ready" if operation == "inspect" else "apply_unconfirmed")
            assert len(dispatched) == int(operation == "scheduled")
        else:
            assert result["status"] == "invalid_staged_input"
            assert not dispatched
        assert manifest.read_bytes() == raw
    assert calls == [first, last]


def _run_fixture_upload(argv, hub, monkeypatch):
    import runpy
    import sys

    with monkeypatch.context() as patch:
        patch.setattr(sys, "argv", argv[1:])
        patch.setitem(sys.modules, "huggingface_hub", SimpleNamespace(
            CommitOperationAdd=dict, HfApi=lambda **kw: hub,
        ))
        try:
            runpy.run_path(argv[1], run_name="__main__")
        except (OSError, ValueError):
            return SimpleNamespace(returncode=1)
    return SimpleNamespace(returncode=0)


@pytest.mark.parametrize("private", [True, False])
@pytest.mark.parametrize("interruption", ["before_commit", "lost_response", "before_receipt"])
@pytest.mark.parametrize("change", ["same", "visibility"])
def test_retry_first_upload_keeps_visibility(selection, monkeypatch, private, interruption, change):
    """A directory with no previous Hub files still has an observed visibility."""
    from scripts.periodic_publication import hf_publish

    _, source, row, state = selection
    repo = "Publicus/autoformalization-artifacts"
    raw = json.dumps(dict(repo_id=repo, repo_type="dataset", files=[row])).encode()
    digest = hashlib.sha256(raw).hexdigest()
    hub = Hub(private=private)
    hub.repo_info = lambda *a, **kw: SimpleNamespace(sha=hub.tip, private=hub.private)
    send = hub.create_commit
    save = publisher._seal

    def attempt(*args, **kwargs):
        if interruption == "before_commit":
            raise ConnectionError("interrupted before commit")
        hub.fail_after_commit = interruption == "lost_response"
        return send(*args, **kwargs)

    def save_record(path, write):
        if path == state / f"{digest}-{NEXT}.json":
            raise OSError("interrupted before receipt")
        save(path, write)

    with monkeypatch.context() as patch:
        patch.setattr(hub, "create_commit", attempt)
        patch.setattr(publisher, "_seal", save_record)
        with pytest.raises(OSError, match="interrupted|response lost"):
            publisher.reconcile(raw, state, api=hub, add_operation=dict, apply=True)
    assert hub.commits == int(interruption != "before_commit")
    hub.fail_after_commit = False
    source.unlink()
    if change == "visibility":
        hub.private = not private

    def run_cli(argv, **kwargs):
        return _run_fixture_upload(argv, hub, monkeypatch)

    cli = Path(publisher.__file__)
    monkeypatch.setattr(hf_publish.subprocess, "run", run_cli)
    preview, = hf_publish.run_pending_hub(state, cli, inspect=True)
    result, = hf_publish.run_pending_hub(state, cli)
    if change == "visibility":
        assert hub.commits == int(interruption != "before_commit")
        assert not list(state.glob(f"{digest}-*.json"))
        assert result["status"] == "apply_unconfirmed"
    else:
        assert result["status"] == "published"
        receipt = json.loads(Path(result["receipt"]).read_bytes())
        assert receipt["revision"] == NEXT and receipt["anonymous_verification"] is not private
        assert hf_publish.run_pending_hub(state, cli)[0]["status"] == "already_published"
        assert hub.commits == 1
    assert preview["status"] in ("ready", "remote_recheck_required")


@pytest.mark.parametrize("some_remote", [True, False])
@pytest.mark.parametrize("withdraw", [True, False])
def test_receipt_interruption_does_not_recreate_a_verified_file(selection, monkeypatch, some_remote, withdraw):
    """After readback, withdrawing a new file is as final as withdrawing an earlier one."""
    raw, source, row, state = selection
    hub = Hub()
    if some_remote:
        earlier = dict(row, path="releases/earlier.bin")
        hub.revisions[BASE][earlier["path"]] = SimpleNamespace(
            path=earlier["path"], size=len(PAYLOAD), blob_id=git_blob(PAYLOAD), lfs=None
        )
        raw = json.dumps({**json.loads(raw), "files": [earlier, row]}).encode()
        selection = raw, source, row, state
    digest = hashlib.sha256(raw).hexdigest()
    save = publisher._seal

    def stop_before_receipt(path, write):
        if path == state / f"{digest}-{NEXT}.json":
            raise OSError("receipt interrupted")
        save(path, write)

    with monkeypatch.context() as patch:
        patch.setattr(publisher, "_seal", stop_before_receipt)
        with pytest.raises(OSError, match="receipt interrupted"):
            reconcile(selection, hub)
    assert hub.commits == 1 and hub.lookups[-1][0] == NEXT
    source.unlink()
    hub.tip = "3" * 40
    hub.revisions[hub.tip] = dict(hub.revisions[NEXT])
    if withdraw:
        del hub.revisions[hub.tip][row["path"]]
        with pytest.raises(ValueError, match="previously observed"):
            reconcile(selection, hub)
        assert not list(state.glob(f"{digest}-*.json"))
    else:
        assert reconcile(selection, hub)["revision"] == hub.tip
    assert hub.commits == 1


@pytest.mark.parametrize("private", [True, False])
@pytest.mark.parametrize("phase", ["staging", "readback"])
def test_upload_checks_visibility_at_handoff(selection, private, phase):
    """A repository can change visibility without advancing its branch."""
    raw, _, _, state = selection
    hub = Hub(private=private)

    def add(**kwargs):
        if phase == "staging":
            hub.private = not private
        return kwargs

    lookup = hub.get_paths_info

    def readback(*args, **kwargs):
        rows = lookup(*args, **kwargs)
        if phase == "readback" and kwargs["revision"] == NEXT:
            hub.private = not private
        return rows

    hub.get_paths_info = readback
    with pytest.raises(ValueError, match="visibility"):
        publisher.reconcile(raw, state, api=hub, add_operation=add, apply=True)
    assert hub.commits == int(phase == "readback")
    assert not list(state.glob("*.json"))


@pytest.mark.parametrize("change", [
    "unchanged", "disappears", "replaced", "missing_object", "malformed",
    "extra_paths", "unknown_field", "empty_legacy",
])
def test_timer_rechecks_empty_selection(selection, monkeypatch, change):
    """An initial empty listing pins visibility but cannot replace a staged object."""
    from scripts.periodic_publication import hf_publish

    _, _, row, state = selection
    repo = "Publicus/autoformalization-artifacts"
    raw = json.dumps(dict(repo_id=repo, repo_type="dataset", files=[row])).encode()
    digest = publisher.stage_manifest(raw, state)["manifest_sha256"]
    note = state / f"{digest}.{BASE}.observed"
    record = dict(manifest_sha256=digest, revision=BASE, private=True, all_missing=True)
    invalid = {"malformed", "extra_paths", "unknown_field", "empty_legacy"}
    if change == "malformed":
        record["all_missing"] = 1
    if change == "extra_paths":
        record["paths"] = [row["path"]]
    if change == "unknown_field":
        record["verified"] = True
    if change == "empty_legacy":
        del record["all_missing"]
        record["paths"] = []
    if change == "missing_object":
        (state / "objects" / row["sha256"]).unlink()
    note.write_text(json.dumps(record, sort_keys=True) + "\n")
    hub = Hub(private=True)
    hub.repo_info = lambda *a, **kw: SimpleNamespace(sha=hub.tip, private=hub.private)
    calls = []

    def run_cli(argv, **kwargs):
        calls.append(argv)
        assert argv[-2] == "--recheck"
        if change == "disappears":
            note.unlink()
        if change == "replaced":
            hub.private = False
            note.write_text(json.dumps(dict(record, private=False)))
        return _run_fixture_upload(argv, hub, monkeypatch)

    monkeypatch.setattr(hf_publish.subprocess, "run", run_cli)
    cli = Path(publisher.__file__)
    preview, = hf_publish.run_pending_hub(state, cli, inspect=True)
    result, = hf_publish.run_pending_hub(state, cli)
    if change in invalid or change == "missing_object":
        status = "invalid_staged_input" if change in invalid else "waiting_for_objects"
        assert preview["status"] == result["status"] == status
        assert not calls
        if change in invalid:
            with pytest.raises(ValueError, match="observation"):
                publisher.reconcile(raw, state, api=hub, add_operation=dict, apply=True)
    else:
        assert preview["status"] == "remote_recheck_required"
        assert len(calls) == 1
        assert result["status"] == ("published" if change == "unchanged" else "apply_unconfirmed")
    assert hub.commits == int(change == "unchanged")
    assert len(list(state.glob(f"{digest}-*.json"))) == hub.commits


@pytest.mark.parametrize("withdraw", [True, False])
def test_interrupted_commit_readback_keeps_submitted_paths(selection, withdraw):
    """A returned commit ID requires a recheck even when its first listing failed."""
    raw, source, row, state = selection
    hub = Hub()
    lookup = hub.get_paths_info

    def first_read(*args, **kwargs):
        if kwargs["revision"] == NEXT:
            raise TimeoutError("lookup after commit")
        return lookup(*args, **kwargs)

    hub.get_paths_info = first_read
    with pytest.raises(TimeoutError, match="lookup after commit"):
        reconcile(selection, hub)
    assert hub.commits == 1 and not list(state.glob("*.json"))
    hub.get_paths_info = lookup
    source.unlink()
    hub.tip = "3" * 40
    hub.revisions[hub.tip] = {} if withdraw else dict(hub.revisions[NEXT])
    if withdraw:
        with pytest.raises(ValueError, match="previously observed"):
            reconcile(selection, hub)
        assert not list(state.glob("*.json"))
    else:
        assert reconcile(selection, hub)["revision"] == hub.tip
    assert hub.commits == 1


@pytest.mark.parametrize("storage", ["git", "lfs"])
@pytest.mark.parametrize("interruption", ["before_commit", "lost_response"])
@pytest.mark.parametrize("change", [
    "unchanged", "peer_advanced", "remote_removed", "remote_replaced",
    "missing_local", "changed_local", "other_worker_staged", "visibility_changed",
    "foreign_observation", "duplicate_path", "foreign_path", "wrong_revision",
    "lost_observation", "new_observation", "staged_object_disappears",
])
def test_periodic_retry_with_preexisting_remote_file(
    selection, monkeypatch, storage, interruption, change
):
    """A previous module is on the Hub and only the new artifact was staged."""
    from scripts.periodic_publication import hf_publish

    _, source, new, state = selection
    old = source.with_name("Earlier.lean")
    body = b"theorem earlier : True := by trivial\n"
    old.write_bytes(body)
    prior = dict(source=str(old), path="prior/Earlier.lean", bytes=len(body),
                 sha256=hashlib.sha256(body).hexdigest(), git_blob_sha1=git_blob(body))
    repo = "Publicus/autoformalization-artifacts"
    raw = json.dumps(dict(repo_id=repo, repo_type="dataset", files=[prior, new])).encode()
    digest = hashlib.sha256(raw).hexdigest()
    hub = Hub()

    def info(name, *, repo_type, revision):
        assert (name, repo_type, revision) == (repo, "dataset", "main")
        return SimpleNamespace(sha=hub.tip, private=hub.private)

    hub.repo_info = info
    row = SimpleNamespace(path=prior["path"], size=len(body), blob_id=git_blob(body), lfs=None)
    if storage == "lfs":
        row.lfs = SimpleNamespace(sha256=prior["sha256"])
    hub.revisions[BASE][row.path] = row
    send = hub.create_commit
    attempted = []

    def dispatch(*args, **kwargs):
        paths = [op["path_in_repo"] for op in kwargs["operations"]]
        attempted.append(paths)
        assert paths == [new["path"]]
        if interruption == "before_commit" and len(attempted) == 1:
            raise ConnectionError("request lost")
        return send(*args, **kwargs)

    hub.create_commit = dispatch
    hub.fail_after_commit = interruption == "lost_response"
    with pytest.raises(ConnectionError, match="lost"):
        publisher.reconcile(raw, state, api=hub, add_operation=dict, apply=True)
    assert hub.commits == int(hub.fail_after_commit)
    assert (state / "manifests" / f"{digest}.json").read_bytes() == raw
    assert not (state / "objects" / prior["sha256"]).exists()
    cached = state / "objects" / new["sha256"]
    assert cached.read_bytes() == PAYLOAD
    hub.fail_after_commit = False
    if change != "staged_object_disappears":
        source.unlink()
    if change != "remote_removed":
        old.unlink()
    if change in {"peer_advanced", "remote_removed", "remote_replaced", "other_worker_staged"}:
        hub.revisions["3" * 40] = dict(hub.revisions[hub.tip])
        hub.tip = "3" * 40
        if change in {"remote_removed", "other_worker_staged"}:
            del hub.revisions[hub.tip][row.path]
        if change == "remote_replaced":
            hub.revisions[hub.tip][row.path] = SimpleNamespace(
                path=row.path, size=len(body), blob_id=git_blob(b"x" * len(body)), lfs=None
            )
    if change == "other_worker_staged":
        (state / "objects" / prior["sha256"]).write_bytes(body)
    if change == "visibility_changed":
        hub.private = True
    damaged = {"foreign_observation", "duplicate_path", "foreign_path", "wrong_revision"}
    if change in damaged:
        note = state / f"{digest}.{BASE}.observed"
        record = json.loads(note.read_bytes())
        if change == "foreign_observation":
            record["manifest_sha256"] = "7" * 64
        elif change == "duplicate_path":
            record["paths"].append(record["paths"][0])
        elif change == "foreign_path":
            record["paths"] = ["another/selection.lean"]
        elif change == "wrong_revision":
            record["revision"] = "4" * 40
        note.unlink()
        note.write_text(json.dumps(record))
    if change == "missing_local":
        cached.unlink()
    if change == "changed_local":
        cached.unlink()
        cached.write_bytes(b"x" * len(PAYLOAD))

    calls = []

    def run_checked_cli(argv, **kwargs):
        calls.append(tuple(argv))
        if change in {"lost_observation", "new_observation"}:
            note = state / f"{digest}.{BASE}.observed"
            if change == "lost_observation":
                note.unlink()
            else:
                record = dict(json.loads(note.read_bytes()), revision="8" * 40)
                (state / f"{digest}.{record['revision']}.observed").write_text(json.dumps(record))
        if change == "staged_object_disappears":
            cached.unlink()
        assert Path(argv[1]).read_bytes() == Path(publisher.__file__).read_bytes()
        assert Path(argv[2]).read_bytes() == raw
        return _run_fixture_upload(argv, hub, monkeypatch)

    monkeypatch.setattr(hf_publish.subprocess, "run", run_checked_cli)
    cli = Path(publisher.__file__)
    lookups = list(hub.lookups)
    preview, = hf_publish.run_pending_hub(state, cli, inspect=True)
    assert not calls and hub.lookups == lookups
    result, = hf_publish.run_pending_hub(state, cli)
    if change in damaged | {"missing_local", "changed_local"}:
        expected = "waiting_for_objects" if change == "missing_local" else "invalid_staged_input"
        assert result["status"] == preview["status"] == expected
        assert not calls
    elif (change in {"remote_removed", "remote_replaced", "visibility_changed",
                    "other_worker_staged", "lost_observation", "new_observation"}
          or change == "staged_object_disappears" and interruption == "before_commit"):
        assert result["status"] == "apply_unconfirmed"
        assert len(calls) == 1 and hub.lookups[-1] == (hub.tip, None if hub.private else False)
        assert (state / "objects" / prior["sha256"]).exists() == (change == "other_worker_staged")
    else:
        assert result["status"] == "published"
        assert preview["status"] == "remote_recheck_required"
        assert hub.commits == len(calls) == 1
        assert len(attempted) == 1 + int(interruption == "before_commit")
        receipt = json.loads(Path(result["receipt"]).read_bytes())
        assert receipt["revision"] == hub.tip
        assert receipt["manifest_sha256"] == digest
        assert [r["path"] for r in receipt["files"]] == [row.path, new["path"]]
        assert hf_publish.run_pending_hub(state, cli)[0]["status"] == "already_published"
        assert len(calls) == 1
        return
    assert not list(state.glob(f"{digest}-*.json"))
    assert len(attempted) == 1

@pytest.mark.parametrize("private", [True, False])
@pytest.mark.parametrize("recovery", [
    "unchanged", "withdrawn", "visibility", "before_receipt", "two_attempts",
])
def test_direct_retry_rechecks_earlier_files(selection, monkeypatch, private, recovery):
    """A queued retry cannot reintroduce files after another worker withdrew them."""
    from scripts.periodic_publication import hf_publish

    _, source, first, state = selection
    repo = "Publicus/autoformalization-artifacts"
    rows = [first]
    if recovery != "before_receipt":
        rows.append(dict(first, path="second/checkpoint.bin"))
    if recovery == "two_attempts":
        rows.append(dict(first, path="third/checkpoint.bin"))
    raw = json.dumps(dict(repo_id=repo, repo_type="dataset", files=rows)).encode()
    digest = hashlib.sha256(raw).hexdigest()
    hub = Hub(private=private)
    hub.repo_info = lambda *args, **kwargs: SimpleNamespace(sha=hub.tip, private=hub.private)

    def present(path):
        return SimpleNamespace(path=path, size=len(PAYLOAD), blob_id=git_blob(PAYLOAD), lfs=None)

    hub.revisions[BASE][first["path"]] = present(first["path"])
    selection = raw, source, first, state
    if recovery == "before_receipt":
        save = publisher._seal

        def interrupted(path, write):
            if path == state / f"{digest}-{BASE}.json":
                raise OSError("receipt interrupted")
            save(path, write)

        with monkeypatch.context() as patch:
            patch.setattr(publisher, "_seal", interrupted)
            with pytest.raises(OSError, match="receipt interrupted"):
                reconcile(selection, hub)
        assert (state / "manifests" / f"{digest}.json").read_bytes() == raw
        source.unlink()
        preview, = hf_publish.run_pending_hub(state, Path(publisher.__file__), inspect=True)
        assert preview["status"] == "remote_recheck_required"
        assert reconcile(selection, hub)["revision"] == BASE
        assert hub.commits == 0
        return

    def offline(*args, **kwargs):
        raise ConnectionError("not delivered")

    with monkeypatch.context() as patch:
        patch.setattr(hub, "create_commit", offline)
        with pytest.raises(ConnectionError, match="not delivered"):
            reconcile(selection, hub)
        source.unlink()
        if recovery == "two_attempts":
            hub.tip = "3" * 40
            hub.revisions[hub.tip] = dict(hub.revisions[BASE])
            added = rows[1]["path"]
            hub.revisions[hub.tip][added] = present(added)
            with pytest.raises(ConnectionError, match="not delivered"):
                reconcile(selection, hub)

    previous = hub.tip
    hub.tip = "4" * 40
    hub.revisions[hub.tip] = dict(hub.revisions[previous])
    if recovery == "unchanged":
        assert reconcile(selection, hub)["revision"] == NEXT
        assert hub.commits == 1
        return
    if recovery == "visibility":
        hub.private = not private
    else:
        del hub.revisions[hub.tip][rows[int(recovery == "two_attempts")]["path"]]
    with pytest.raises(ValueError, match="previously observed"):
        reconcile(selection, hub)
    assert hub.commits == 0
    assert not list(state.glob(f"{digest}-*.json"))


@pytest.fixture
def module_release(selection):
    # A source and compiled file for each of 576 modules, at one Hub revision.
    _, source, row, state = selection
    files = [dict(row, path=f'release/Law{i}.{suffix}')
             for i in range(576) for suffix in ('lean', 'olean')]
    raw = json.dumps({'repo_id': 'Publicus/fixture', 'repo_type': 'dataset',
                      'files': files}).encode()
    return (raw, source, row, state), [f['path'] for f in files]


class ModuleHub(Hub):
    def __init__(self, paths, *, private=False):
        super().__init__(private=private)
        self.pages = []
        self.revisions[BASE] = {
            path: SimpleNamespace(path=path, size=len(PAYLOAD), lfs=None,
                                  blob_id=git_blob(PAYLOAD)) for path in paths
        }

    def get_paths_info(self, repo, paths, *, repo_type, revision, token):
        assert 0 < len(paths) <= 256, 'oversized artifact lookup'
        assert (repo, repo_type) == ('Publicus/fixture', 'dataset')
        self.pages.append((revision, tuple(paths)))
        return super().get_paths_info(repo, paths, repo_type=repo_type,
                                      revision=revision, token=token)


@pytest.mark.parametrize('private', [False, True])
def test_module_release_reads_each_revision_and_retries_without_source(module_release, private):
    selection, paths = module_release
    _, source, _, state = selection
    absent = {paths[0], paths[512], paths[-1]}
    hub = ModuleHub(set(paths) - absent, private=private)
    preview = reconcile(selection, hub, apply=False)
    assert preview['missing'] == [p for p in paths if p in absent]
    assert preview['verified_files'] == len(paths) - len(absent)
    assert not state.exists()
    hub.pages.clear()
    receipt = reconcile(selection, hub)
    assert receipt['revision'] == NEXT
    assert [r['path'] for r in receipt['files']] == paths
    assert hub.commits == 1
    assert [p for revision, batch in hub.pages if revision == BASE for p in batch] == paths
    assert [p for revision, batch in hub.pages if revision == NEXT for p in batch] == paths
    assert all(token is (None if private else False) for _, token in hub.lookups)
    source.unlink()
    assert reconcile(selection, hub) == receipt
    assert hub.commits == 1


@pytest.mark.parametrize('fault', ['conflict', 'foreign-page', 'failed-lookup'])
def test_module_release_last_page_blocks_entire_write(module_release, fault):
    selection, paths = module_release
    _, _, _, state = selection

    class LastPage(ModuleHub):
        def get_paths_info(self, repo, names, **kwargs):
            found = super().get_paths_info(repo, names, **kwargs)
            if paths[-1] in names:
                if fault == 'conflict':
                    found[-1].blob_id = '0' * 40
                elif fault == 'foreign-page':
                    # A selected path that was absent from a different page.
                    found.append(SimpleNamespace(path=paths[0], size=len(PAYLOAD),
                                                 lfs=None, blob_id=git_blob(PAYLOAD)))
                else:
                    raise TimeoutError('incomplete lookup')
            return found

    hub = LastPage(paths[1:])
    with pytest.raises((ValueError, TimeoutError), match='conflicts|unexpected|incomplete lookup'):
        reconcile(selection, hub)
    assert len(hub.pages) > 1
    assert hub.commits == 0 and not state.exists()


def test_module_release_post_commit_omission_keeps_retryable_manifest(module_release):
    selection, paths = module_release
    raw, source, _, state = selection

    class Omission(ModuleHub):
        omit = True

        def get_paths_info(self, repo, names, **kwargs):
            found = super().get_paths_info(repo, names, **kwargs)
            if self.omit and kwargs['revision'] == NEXT:
                return [r for r in found if r.path != paths[-1]]
            return found

    hub = Omission(paths[1:])
    digest = hashlib.sha256(raw).hexdigest()
    with pytest.raises(ValueError, match='did not contain every'):
        reconcile(selection, hub)
    assert hub.commits == 1
    assert not (state / f'{digest}-{NEXT}.json').exists()
    assert (state / 'manifests' / f'{digest}.json').read_bytes() == raw
    hub.omit = False
    source.unlink()
    assert reconcile(selection, hub)['revision'] == NEXT
    assert hub.commits == 1
