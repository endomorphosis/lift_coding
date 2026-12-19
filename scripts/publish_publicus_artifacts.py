#!/usr/bin/env python3
"""Resume a manifest-pinned Publicus checkpoint or proof-cache publication."""
from __future__ import annotations

import argparse
from dataclasses import dataclass
import hashlib
import json
import os
from pathlib import Path, PurePosixPath
import re
import stat
from tempfile import NamedTemporaryFile, TemporaryDirectory


@dataclass(frozen=True)
class Artifact:
    source: Path
    path: str
    size: int
    sha256: str
    git_blob_sha1: str


def _unique_fields(pairs):
    fields = dict(pairs)
    if len(fields) != len(pairs):
        raise ValueError('duplicate publication field')
    return fields


def read_manifest(raw):
    try:
        manifest = json.loads(raw, object_pairs_hook=_unique_fields)
    except RecursionError as error:
        raise ValueError('publication record is too deeply nested') from error
    if (not isinstance(manifest, dict) or manifest.keys() != {'repo_id', 'repo_type', 'files'}
            or not isinstance(manifest['repo_id'], str)
            or not isinstance(manifest['files'], list) or not manifest['files']):
        raise ValueError('expected a publication manifest with a nonempty file list')
    repo = manifest['repo_id']
    repo_type = manifest['repo_type']
    if not re.fullmatch(r'Publicus/[A-Za-z0-9][A-Za-z0-9._-]*', repo):
        raise ValueError('expected an existing Publicus repository')
    if repo_type not in ('model', 'dataset'):
        raise ValueError('expected a model or dataset repository')
    artifacts = []
    destinations = []
    for row in manifest['files']:
        if (not isinstance(row, dict)
                or row.keys() != {'path', 'source', 'bytes', 'sha256', 'git_blob_sha1'}
                or not all(isinstance(row[key], str) for key in ('path', 'source', 'sha256', 'git_blob_sha1'))):
            raise ValueError('invalid artifact descriptor')
        target = row['path']
        target.encode('utf-8')
        relative = PurePosixPath(target)
        if (relative.is_absolute() or relative.as_posix() != target or not relative.parts
                or any(part.startswith('.') for part in relative.parts) or '\\' in target
                or any(ord(char) < 32 for char in target)
                or target.lower() in ('readme.md', 'config.json')):
            raise ValueError(f'invalid artifact destination {target!r}')
        source = Path(row['source'])
        if not source.is_absolute():
            raise ValueError('artifact source must be absolute')
        size, sha256, git_blob = row['bytes'], row['sha256'], row['git_blob_sha1']
        if (type(size) is not int or size < 0 or not re.fullmatch(r'[0-9a-f]{64}', sha256)
                or not re.fullmatch(r'[0-9a-f]{40}', git_blob)):
            raise ValueError(f'invalid artifact identity for {target}')
        artifacts.append(Artifact(source, target, size, sha256, git_blob))
        destinations.append(relative.parts)
    # Sort by component so Law and Law/Claim.lean remain adjacent even
    # when Law.lean is also present. Match periodic publication inspection.
    destinations.sort()
    for left, right in zip(destinations, destinations[1:]):
        if left == right[:len(left)]:
            raise ValueError('duplicate or overlapping artifact destinations')
    return repo, repo_type, artifacts


def _sync_directory(path):
    fd = os.open(path, os.O_RDONLY | os.O_DIRECTORY)
    try:
        os.fsync(fd)
    finally:
        os.close(fd)


def _seal(path, write):
    """Write and fsync before linking a complete file into its final name."""
    with NamedTemporaryFile(dir=path.parent, prefix='.staging-') as pending:
        write(pending)
        pending.flush()
        os.fchmod(pending.fileno(), 0o400)
        os.fsync(pending.fileno())
        try:
            os.link(pending.name, path)
        except FileExistsError:
            pass
        _sync_directory(path.parent)


def _file_version(info):
    return (info.st_dev, info.st_ino, info.st_size, info.st_mtime_ns, info.st_ctime_ns)


def _check_bytes(path, artifact, destination=None):
    fd = os.open(path, os.O_RDONLY | os.O_NOFOLLOW | os.O_NONBLOCK)
    with os.fdopen(fd, 'rb') as source:
        before = os.fstat(fd)
        if not stat.S_ISREG(before.st_mode) or before.st_size != artifact.size:
            raise ValueError(f'unexpected file type or size for {artifact.path}')
        sha256 = hashlib.sha256()
        git_blob = hashlib.sha1(f'blob {artifact.size}\0'.encode(), usedforsecurity=False)
        count = 0
        while block := source.read(min(1024 * 1024, artifact.size + 1 - count)):
            count += len(block)
            if count > artifact.size:
                raise ValueError(f'artifact grew while reading {artifact.path}')
            sha256.update(block)
            git_blob.update(block)
            if destination is not None:
                destination.write(block)
        after = os.fstat(fd)
        pathname = path.lstat()
        if (count != artifact.size or sha256.hexdigest() != artifact.sha256
                or git_blob.hexdigest() != artifact.git_blob_sha1
                or _file_version(before) != _file_version(after)
                or _file_version(after) != _file_version(pathname)):
            raise ValueError(f'artifact bytes or identity changed for {artifact.path}')
        return _file_version(after)


def _stage(objects, artifact, *, destination=None):
    path = objects / artifact.sha256
    if not os.path.lexists(path):
        _seal(path, lambda output: _check_bytes(artifact.source, artifact, destination=output))
    return path, _check_bytes(path, artifact, destination=destination)


def _upload_snapshots(directory, objects, missing, *, staged_only=False):
    """Keep the bytes checked here stable for the Hub client's deferred reads."""
    copies = {}
    for row in missing:
        identity = (row.size, row.git_blob_sha1)
        if row.sha256 in copies:
            if copies[row.sha256] != identity:
                raise ValueError(f'inconsistent staged artifact identity for {row.path}')
            continue
        with (directory / row.sha256).open('xb') as stream:
            if staged_only:
                # A retry must never reopen the original worker's source path.
                _check_bytes(objects / row.sha256, row, destination=stream)
            else:
                _stage(objects, row, destination=stream)
            os.fchmod(stream.fileno(), 0o400)
        copies[row.sha256] = identity


def _retained_record(path):
    """Read the durable record itself, including on a retry after a worker exits."""
    fd = os.open(path, os.O_RDONLY | os.O_NOFOLLOW | os.O_NONBLOCK)
    with os.fdopen(fd, 'rb') as stream:
        before = os.fstat(fd)
        if not stat.S_ISREG(before.st_mode):
            raise ValueError('expected a regular publication record')
        raw = stream.read()
        after = path.lstat()
        if (len(raw) != before.st_size or not os.path.samestat(before, after)
                or before.st_mtime_ns != after.st_mtime_ns or before.st_ctime_ns != after.st_ctime_ns):
            raise ValueError('publication record changed during read')
        return raw


def _prepare_state(state):
    state = state.resolve()
    if state.is_relative_to('/tmp'):
        raise ValueError('publication state must survive temporary directory cleanup')
    state.mkdir(mode=0o700, parents=True, exist_ok=True)
    _sync_directory(state.parent)
    objects, manifests = state / 'objects', state / 'manifests'
    for directory in (objects, manifests):
        directory.mkdir(mode=0o700, exist_ok=True)
        if not stat.S_ISDIR(directory.lstat().st_mode):
            raise ValueError(f'publication state requires a real directory at {directory}')
    _sync_directory(state)
    return state, objects, manifests


def _retain_manifest(raw, manifests, digest):
    """Make a checked handoff visible to the periodic publisher."""
    saved_manifest = manifests / f'{digest}.json'
    _seal(saved_manifest, lambda output: output.write(raw))
    if _retained_record(saved_manifest) != raw:
        raise ValueError('saved publication manifest has different bytes')
    return saved_manifest


def stage_manifest(raw, state):
    """Retain a worker handoff without contacting the Hub."""
    repo, _, artifacts = read_manifest(raw)
    digest = hashlib.sha256(raw).hexdigest()
    _, objects, manifests = _prepare_state(state)
    checked = [_stage(objects, row) for row in artifacts]
    # An earlier file can disappear while a large checkpoint is copied.
    # Recheck the selected names without reading all the weights twice.
    for path, version in checked:
        if _file_version(path.lstat()) != version:
            raise ValueError(f'staged object changed during handoff: {path.name}')
    saved_manifest = _retain_manifest(raw, manifests, digest)
    return {"repo_id": repo, "manifest_sha256": digest, "manifest": str(saved_manifest),
            "staged_files": len(artifacts)}


# One source and compiled file per module can exceed the Hub form limit.
_PATHS_PER_LOOKUP = 256


def _remote_state(api, repo, repo_type, revision, artifacts, *, anonymous):
    """Check every batch at the same commit before selecting any uploads."""
    entries = {}
    for start in range(0, len(artifacts), _PATHS_PER_LOOKUP):
        paths = [row.path for row in artifacts[start:start + _PATHS_PER_LOOKUP]]
        selected = set(paths)
        listing = api.get_paths_info(repo, paths, repo_type=repo_type,
                                     revision=revision, token=False if anonymous else None)
        for entry in listing:
            if entry.path not in selected or entry.path in entries:
                raise ValueError(f'ambiguous or unexpected remote artifact at {entry.path}')
            entries[entry.path] = entry
    missing = []
    for row in artifacts:
        if row.path not in entries:
            missing.append(row)
            continue
        entry = entries[row.path]
        lfs = getattr(entry, 'lfs', None)
        identity_ok = (lfs.sha256 == row.sha256 if lfs is not None
                       else getattr(entry, 'blob_id', None) == row.git_blob_sha1)
        size = getattr(entry, 'size', None)
        if type(size) is not int or size != row.size or not identity_ok:
            raise ValueError(f'remote artifact conflicts at {row.path}')
    return missing


def _hub_revision(value):
    """Require the immutable commit ID used in the parent check and receipt."""
    if type(value) is not str or not re.fullmatch(r'[0-9a-f]{40}', value) or value == '0' * 40:
        raise ValueError('expected a full Hub commit revision')
    return value


def _check_visibility(api, repo, repo_type, private):
    # Changing repository visibility need not change the branch head.
    current = api.repo_info(repo, repo_type=repo_type, revision='main')
    if getattr(current, 'private', None) is not private:
        raise ValueError('Hub repository visibility changed during publication')


def _retain_observation(state, digest, revision, private, present):
    """Record which paths need a fresh Hub check if this attempt is interrupted."""
    path = state / f'{digest}.{revision}.observed'
    record = dict(manifest_sha256=digest, revision=revision, private=private)
    if present:
        record['paths'] = sorted(present)
    else:
        # Keep empty listings distinct from damaged historical path lists.
        record['all_missing'] = True
    raw = json.dumps(record, sort_keys=True).encode() + b'\n'
    _seal(path, lambda output: output.write(raw))
    if _retained_record(path) != raw:
        raise ValueError('conflicting prior Hub observation')


def _check_observations(state, digest, private, present, recheck):
    """Keep all earlier Hub paths, including paths another worker has since staged."""
    identity = hashlib.sha256()
    seen = False
    for path in sorted(state.glob(f'{digest}.*.observed')):
        raw = _retained_record(path)
        record = json.loads(raw, object_pairs_hook=_unique_fields)
        fields = {'manifest_sha256', 'revision', 'private'}
        if type(record) is not dict:
            raise ValueError('invalid Hub observation')
        if record.keys() == fields | {'all_missing'} and record['all_missing'] is True:
            names = []
        elif record.keys() == fields | {'paths'} and record['paths']:
            names = record['paths']
        else:
            raise ValueError('invalid Hub observation')
        revision = _hub_revision(record['revision'])
        if (record['manifest_sha256'] != digest or path.name != f'{digest}.{revision}.observed'
                or type(names) is not list or not all(type(name) is str for name in names)
                or names != sorted(set(names))):
            raise ValueError('unmatched Hub observation')
        if record['private'] is not private or not set(names) <= present:
            raise ValueError('previously observed Hub files or visibility changed')
        identity.update(hashlib.sha256(raw).digest())
        seen = True
    if recheck is not None and (not seen or recheck != identity.hexdigest()):
        raise ValueError('Hub observation changed during handoff')
    return seen


def reconcile(raw, state, *, api, add_operation, apply=False, recheck=None):
    repo, repo_type, artifacts = read_manifest(raw)
    info = api.repo_info(repo, repo_type=repo_type, revision='main')
    revision = _hub_revision(getattr(info, 'sha', None))
    private = getattr(info, 'private', None)
    if type(private) is not bool:
        raise ValueError('expected explicit Hub repository visibility')
    anonymous = not private
    missing = _remote_state(api, repo, repo_type, revision, artifacts, anonymous=anonymous)
    digest = hashlib.sha256(raw).hexdigest()
    if not apply:
        return {'repo_id': repo, 'revision': revision, 'manifest_sha256': digest,
                'verified_files': len(artifacts) - len(missing), 'missing': [row.path for row in missing]}
    absent = {row.path for row in missing}
    present = {row.path for row in artifacts} - absent
    state, objects, manifests = _prepare_state(state)
    retry = _check_observations(state, digest, private, present, recheck)
    if missing:
        with TemporaryDirectory(prefix='.upload-', dir=state) as scratch:
            directory = Path(scratch)
            _upload_snapshots(directory, objects, missing, staged_only=retry)
            operations = [add_operation(path_in_repo=row.path, path_or_fileobj=directory / row.sha256)
                          for row in missing]
            # Retain the verified selection before the first remote write,
            # so a lost response can be reconciled from the same manifest.
            _retain_observation(state, digest, revision, private, present)
            _retain_manifest(raw, manifests, digest)
            _check_visibility(api, repo, repo_type, private)
            commit = api.create_commit(repo, repo_type=repo_type, revision='main', parent_commit=revision,
                                       operations=operations, commit_message=f'Preserve artifacts {digest[:12]}')
            revision = _hub_revision(getattr(commit, 'oid', None))
            # The Hub accepted the commit. Require every submitted path on
            # retry, even if the first readback times out before the receipt.
            _retain_observation(state, digest, revision, private, present | absent)
        if _remote_state(api, repo, repo_type, revision, artifacts, anonymous=anonymous):
            raise ValueError('publication did not contain every manifest entry')
    else:
        # Losing the receipt after a completely remote match also needs a retry.
        _retain_observation(state, digest, revision, private, present)
        _retain_manifest(raw, manifests, digest)
    _check_visibility(api, repo, repo_type, private)
    receipt = {'repo_id': repo, 'repo_type': repo_type, 'revision': revision, 'manifest_sha256': digest,
               'anonymous_verification': anonymous, 'files': [
                   {'path': row.path, 'bytes': row.size, 'sha256': row.sha256, 'git_blob_sha1': row.git_blob_sha1}
                   for row in artifacts]}
    receipt_path = state / f'{digest}-{revision}.json'
    encoded = json.dumps(receipt, sort_keys=True)
    _seal(receipt_path, lambda output: output.write((encoded + '\n').encode()))
    # Accept reformatting, but preserve JSON types and reject duplicate members.
    try:
        saved = json.loads(_retained_record(receipt_path), object_pairs_hook=_unique_fields)
        matches = json.dumps(saved, sort_keys=True, allow_nan=False) == encoded
    except RecursionError as error:
        raise ValueError('publication record is too deeply nested') from error
    if not matches:
        raise ValueError(f'publication receipt conflicts at {receipt_path}')
    return receipt


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('manifest', type=Path, help='JSON with repo_id, repo_type, and pinned files')
    parser.add_argument('--state', type=Path, required=True, help='durable object and receipt directory')
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument('--stage', action='store_true', help='retain a local handoff without contacting the Hub')
    mode.add_argument('--apply', action='store_true', help='upload missing files and save verification receipt')
    mode.add_argument('--recheck', metavar='SHA256',
                      help='retry the staged batch with this exact set of prior Hub observations')
    args = parser.parse_args()
    raw = args.manifest.read_bytes()
    if args.stage:
        result = stage_manifest(raw, args.state)
    else:
        from huggingface_hub import CommitOperationAdd, HfApi

        result = reconcile(raw, args.state, api=HfApi(endpoint='https://huggingface.co'),
                           add_operation=CommitOperationAdd, apply=args.apply or args.recheck is not None,
                           recheck=args.recheck)
    print(json.dumps(result, sort_keys=True))


if __name__ == '__main__':
    main()
