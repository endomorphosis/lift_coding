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
