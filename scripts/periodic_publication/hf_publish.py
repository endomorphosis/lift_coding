"""Schedule completed Publicus artifact handoffs through their existing publisher."""

import hashlib
import json
import os
from pathlib import Path, PurePosixPath
import re
import stat
import subprocess
import sys
from tempfile import TemporaryDirectory


_REPOSITORIES = {
    "Publicus/autoformalization-artifacts": "dataset",
    "Publicus/autoencoder-decoder-checkpoints": "model",
    "Publicus/legal-ir-autoencoder": "model",
    "Publicus/intent-ir-autoencoder": "model",
    "Publicus/security-ir-autoencoder": "model",
    "Publicus/ui-ux-ir-autoencoder": "model",
}
_PUBLISHER_SHA256 = "26e6a439dedd6e328af154eec745c47bef2b44ed5e2943d68a4c079b441654ed"
_COMMAND_TIMEOUT_SECONDS = 1800
_DIGEST = re.compile(r"[0-9a-f]{64}")
_REVISION = re.compile(r"[0-9a-f]{40}")
_FILE_KEYS = {"path", "bytes", "sha256", "git_blob_sha1"}


def _regular_bytes(path):
    fd = os.open(path, os.O_RDONLY | os.O_NOFOLLOW | os.O_NONBLOCK)
    with os.fdopen(fd, "rb") as stream:
        before = os.fstat(stream.fileno())
        if not stat.S_ISREG(before.st_mode):
            raise ValueError("expected a regular file")
        raw = stream.read()
        after = os.fstat(stream.fileno())
        if (len(raw) != before.st_size or before.st_mtime_ns != after.st_mtime_ns
                or before.st_ctime_ns != after.st_ctime_ns):
            raise ValueError("selected file changed during read")
    return raw


def _record(raw):
    def unique(pairs):
        data = dict(pairs)
        if len(data) != len(pairs):
            raise ValueError("duplicate publication field")
        return data

    try:
        return json.loads(raw, object_pairs_hook=unique)
    except RecursionError as error:
        raise ValueError("publication record is too deeply nested") from error


def _check_destinations(files):
    # Match the pinned uploader's read_manifest before declaring a handoff
    # ready. Inspection also works when the uploader is unavailable.
    destinations = []
    for row in files:
        target = row["path"]
        path = PurePosixPath(target)
        target.encode("utf-8")
        if (path.is_absolute() or not path.parts or path.as_posix() != target
                or any(part.startswith(".") for part in path.parts) or "\\" in target
                or any(ord(char) < 32 for char in target)
                or target.lower() in ("readme.md", "config.json")):
            raise ValueError("invalid staged artifact destination")
        destinations.append(path.parts)

    # Sorting components puts a file directly before its first descendant,
    # even with siblings like Law.lean between Law and Law/Claim.lean.
    destinations.sort()
    for first, second in zip(destinations, destinations[1:]):
        if first == second[:len(first)]:
            raise ValueError("duplicate or overlapping staged artifact destinations")


def _manifest(path, raw):
    if hashlib.sha256(raw).hexdigest() != path.stem:
        raise ValueError("manifest digest differs from filename")
    data = _record(raw)
    if type(data) is not dict or data.keys() != {"repo_id", "repo_type", "files"}:
        raise ValueError("invalid staged manifest")
    repo, kind = data["repo_id"], data["repo_type"]
    if type(repo) is not str or repo not in _REPOSITORIES or _REPOSITORIES[repo] != kind:
        raise ValueError("unexpected Publicus repository or type")
    if type(data["files"]) is not list or not data["files"]:
        raise ValueError("staged manifest has no files")
    files = []
    for row in data["files"]:
        if (type(row) is not dict or row.keys() != _FILE_KEYS | {"source"}
                or type(row["source"]) is not str or not Path(row["source"]).is_absolute()
                or type(row["path"]) is not str or not row["path"]
                or type(row["bytes"]) is not int or row["bytes"] < 0
                or type(row["sha256"]) is not str or not _DIGEST.fullmatch(row["sha256"])
                or type(row["git_blob_sha1"]) is not str or not _REVISION.fullmatch(row["git_blob_sha1"])):
            raise ValueError("invalid staged artifact descriptor")
        files.append({key: row[key] for key in _FILE_KEYS})
    _check_destinations(files)
    return {"repo_id": repo, "repo_type": kind, "manifest_sha256": path.stem, "files": files}


def _receipt(state, expected):
    digest = expected["manifest_sha256"]
    invalid = False
    for path in sorted(state.glob(f"{digest}-*.json")):
        revision = path.stem.removeprefix(digest + "-")
        try:
            data = _record(_regular_bytes(path))
            if (type(data) is dict and _REVISION.fullmatch(revision) and revision != "0" * 40
                    and data.keys() == expected.keys() | {"revision", "anonymous_verification"}
                    and type(data["anonymous_verification"]) is bool
                    and data["revision"] == revision
                    and all(data[key] == expected[key] for key in expected)
                    and all(type(row["bytes"]) is int for row in data["files"])):
                return path, False
        except (OSError, ValueError):
            pass
        invalid = True
    return None, invalid


def _missing_objects(state, files):
    missing = set()
    for row in files:
        try:
            witness = (state / "objects" / row["sha256"]).lstat()
        except FileNotFoundError:
            missing.add(row["path"])
            continue
        if not stat.S_ISREG(witness.st_mode) or witness.st_size != row["bytes"]:
            raise ValueError("staged object is not a regular file of the expected size")
    return missing


def _remote_observation(state, expected, missing):
    """A prior listing selects a recheck. Only a fresh listing can confirm delivery."""
    digest = expected["manifest_sha256"]
    selected = {row["path"] for row in expected["files"]}
    observed = set()
    seen = False
    identity = hashlib.sha256()
    for path in sorted(state.glob(f"{digest}.*.observed")):
        raw = _regular_bytes(path)
        data = _record(raw)
        fields = {"manifest_sha256", "revision", "private"}
        if type(data) is not dict:
            raise ValueError("invalid Hub observation")
        if data.keys() == fields | {"all_missing"} and data["all_missing"] is True:
            names = []
        elif data.keys() == fields | {"paths"} and data["paths"]:
            names = data["paths"]
        else:
            raise ValueError("invalid Hub observation")
        revision = data["revision"]
        if (data["manifest_sha256"] != digest or type(data["private"]) is not bool
                or type(revision) is not str or not _REVISION.fullmatch(revision)
                or revision == "0" * 40 or path.name != f"{digest}.{revision}.observed"
                or type(names) is not list or not all(type(s) is str for s in names)
                or names != sorted(set(names)) or not set(names) <= selected):
            raise ValueError("unmatched Hub observation")
        observed.update(names)
        identity.update(hashlib.sha256(raw).digest())
        seen = True
    if seen and missing <= observed:
        return identity.hexdigest()
    return None


def _file_version(info):
    return (info.st_dev, info.st_ino, info.st_size, info.st_mtime_ns, info.st_ctime_ns)


def _inspect_object(path, row):
    """Check pending bytes offline. The uploader checks again on apply."""
    fd = os.open(path, os.O_RDONLY | os.O_NONBLOCK | os.O_NOFOLLOW)
    with os.fdopen(fd, "rb") as stream:
        before = os.fstat(fd)
        if not stat.S_ISREG(before.st_mode) or before.st_size != row["bytes"]:
            raise ValueError("unexpected staged file type or size")
        digest = hashlib.sha256()
        blob = hashlib.sha1(f'blob {before.st_size}\0'.encode(), usedforsecurity=False)
        remaining = before.st_size
        while remaining:
            block = stream.read(min(1024 * 1024, remaining))
            if not block:
                raise ValueError("staged file was truncated")
            digest.update(block)
            blob.update(block)
            remaining -= len(block)
        after = os.fstat(fd)
        if (_file_version(before) != _file_version(after)
                or _file_version(after) != _file_version(path.lstat())
                or digest.hexdigest() != row["sha256"] or blob.hexdigest() != row["git_blob_sha1"]):
            raise ValueError("staged file differs from the selected artifact")
        return _file_version(after)


def _run_pending_manifest(path, state, publisher, inspect):
    result = {"manifest_sha256": path.stem}
    try:
        manifest_bytes = _regular_bytes(path)
        expected = _manifest(path, manifest_bytes)
        result.update(repo_id=expected["repo_id"], repo_type=expected["repo_type"])
        receipt, invalid = _receipt(state, expected)
        if receipt is not None:
            return dict(result, status="already_published", receipt=str(receipt))
        if invalid:
            return dict(result, status="invalid_receipt")
        missing = _missing_objects(state, expected["files"])
        observation = _remote_observation(state, expected, missing)
        if missing and observation is None:
            return dict(result, status="waiting_for_objects", missing_objects=len(missing))
        checked = []
        for row in expected["files"]:
            if row["path"] in missing:
                continue
            artifact = state / "objects" / row["sha256"]
            checked.append((artifact, _inspect_object(artifact, row)))
        # Only changes to the selected objects invalidate the handoff.
        for artifact, version in checked:
            if _file_version(artifact.lstat()) != version:
                return dict(result, status="invalid_staged_input")
    except (OSError, ValueError):
        return dict(result, status="invalid_staged_input")
    if inspect:
        return dict(result, status="remote_recheck_required" if observation else "ready")

    try:
        code = _regular_bytes(publisher)
        if hashlib.sha256(code).hexdigest() != _PUBLISHER_SHA256:
            return dict(result, status="publisher_identity_mismatch")
        # A worker can replace its handoff or upgrade the CLI before exec.
        # Run the checked publisher. It snapshots pending objects before dispatch.
        with TemporaryDirectory(prefix=".hub-attempt-", dir=state) as directory:
            command = Path(directory) / "publish_publicus_artifacts.py"
            manifest = Path(directory) / path.name
            mode = ["--recheck", observation] if observation else ["--apply"]
            for snapshot, payload in ((command, code), (manifest, manifest_bytes)):
                with snapshot.open("xb") as stream:
                    stream.write(payload)
                snapshot.chmod(0o400)
            completed = subprocess.run(
                [sys.executable, str(command), str(manifest), "--state", str(state), *mode],
                stdin=subprocess.DEVNULL,
                stdout=subprocess.DEVNULL,
                stderr=subprocess.DEVNULL,
                timeout=_COMMAND_TIMEOUT_SECONDS,
                check=False,
            )
    except subprocess.TimeoutExpired:
        return dict(result, status="apply_unconfirmed", reason="timeout")
    except OSError:
        return dict(result, status="publisher_unavailable")
    except ValueError:
        return dict(result, status="publisher_identity_mismatch")

    receipt, _ = _receipt(state, expected)
    if completed.returncode == 0 and receipt is not None:
        return dict(result, status="published", receipt=str(receipt))
    return dict(result, status="apply_unconfirmed", returncode=completed.returncode)


def run_pending_hub(state: Path, publisher: Path, *, inspect=False) -> list[dict]:
    """Scan the existing publisher's staged manifests without reopening completed work.

    Check pending local bytes in both modes. Apply delegates the upload,
    remote verification and publication receipt to the maintained publisher.
    """
    if type(inspect) is not bool:
        raise ValueError("inspection selection must be boolean")
    state = state.resolve(strict=True)
    manifests = state / "manifests"
    for directory in (manifests, state / "objects"):
        if not stat.S_ISDIR(directory.lstat().st_mode):
            raise ValueError("expected existing publication state directories")
    return [
        _run_pending_manifest(path, state, publisher.absolute(), inspect)
        for path in sorted(manifests.glob("*.json"))
        if _DIGEST.fullmatch(path.stem)
    ]
