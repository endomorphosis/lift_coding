import hashlib
import json
from pathlib import Path
import sys

import pytest

import hf_publish


_PAYLOAD = b"authored test artifact\n"
_REVISION = "b" * 40


@pytest.fixture
def state(tmp_path):
    state = tmp_path / "state"
    (state / "manifests").mkdir(parents=True)
    (state / "objects").mkdir()
    return state


def stage(state, *, repo="Publicus/autoformalization-artifacts", kind="dataset", ready=True):
    digest = hashlib.sha256(_PAYLOAD).hexdigest()
    row = {
        "source": str(state.parent / "gone-source"),
        "path": "releases/fixture/checkpoint.bin",
        "bytes": len(_PAYLOAD),
        "sha256": digest,
        "git_blob_sha1": hashlib.sha1(f"blob {len(_PAYLOAD)}\0".encode() + _PAYLOAD).hexdigest(),
    }
    data = {"repo_id": repo, "repo_type": kind, "files": [row]}
    raw = json.dumps(data, sort_keys=True).encode()
    path = state / "manifests" / (hashlib.sha256(raw).hexdigest() + ".json")
    path.write_bytes(raw)
    object_path = state / "objects" / digest
    if ready:
        object_path.write_bytes(_PAYLOAD)
    return path, data, object_path


def receipt(state, manifest, data):
    files = [{key: value for key, value in row.items() if key != "source"} for row in data["files"]]
    result = dict(data, files=files, manifest_sha256=manifest.stem, revision=_REVISION,
                  anonymous_verification=True)
    path = state / f"{manifest.stem}-{_REVISION}.json"
    path.write_text(json.dumps(result))
    return path


@pytest.fixture
def publisher(tmp_path, monkeypatch):
    path = tmp_path / "fake_publisher.py"
    path.write_text(
        "from pathlib import Path\n"
        "import json, sys\n"
        "manifest_name, state_flag, state_name, apply = sys.argv[1:]\n"
        "assert state_flag == '--state' and apply == '--apply'\n"
        "manifest, state = Path(manifest_name), Path(state_name)\n"
        "with (state / 'calls').open('a') as log: log.write(manifest.stem + '\\n')\n"
        "print('fixture stdout marker')\n"
        "print('fixture stderr marker', file=sys.stderr)\n"
        "if (state / 'omit_receipt').exists(): sys.exit(0)\n"
        "data = json.loads(manifest.read_bytes())\n"
        "for row in data['files']: row.pop('source')\n"
        "revision = 'b' * 40\n"
        "data.update(manifest_sha256=manifest.stem, revision=revision, anonymous_verification=True)\n"
        "(state / f'{manifest.stem}-{revision}.json').write_text(json.dumps(data))\n"
    )
    monkeypatch.setattr(hf_publish, "_PUBLISHER_SHA256", hashlib.sha256(path.read_bytes()).hexdigest())
    return path


def test_inspection_waits_for_staging_and_apply_observes_receipt(state, publisher, capfd):
    manifest, _, object_path = stage(state, ready=False)
    assert hf_publish.run_pending_hub(state, publisher)[0]["status"] == "waiting_for_objects"
    object_path.write_bytes(_PAYLOAD)
    assert hf_publish.run_pending_hub(state, publisher, inspect=True)[0]["status"] == "ready"
    assert not (state / "calls").exists()

    result, = hf_publish.run_pending_hub(state, publisher)
    assert result["status"] == "published"
    assert Path(result["receipt"]).is_file()
    assert hf_publish.run_pending_hub(state, publisher)[0]["status"] == "already_published"
    assert (state / "calls").read_text().splitlines() == [manifest.stem]
    assert capfd.readouterr() == ("", "")


def test_historical_receipt_does_not_need_local_objects_or_publisher(state):
    manifest, data, _ = stage(state, repo="Publicus/legal-ir-autoencoder", kind="model", ready=False)
    archived = receipt(state, manifest, data)
    result, = hf_publish.run_pending_hub(state, state / "unused-publisher")
    assert result["receipt"] == str(archived)
    assert result["status"] == "already_published"


@pytest.mark.parametrize("damage", ["wrong-repository", "wrong-type", "manifest-bytes", "symlink-object"])
def test_bad_inputs_cannot_start_cli(state, publisher, damage):
    if damage == "wrong-repository":
        stage(state, repo="Other/unknown")
    elif damage == "wrong-type":
        stage(state, kind="model")
    else:
        manifest, _, object_path = stage(state)
        if damage == "manifest-bytes":
            manifest.write_bytes(manifest.read_bytes() + b"\n")
        else:
            object_path.unlink()
            object_path.symlink_to(manifest)
    assert hf_publish.run_pending_hub(state, publisher)[0]["status"] == "invalid_staged_input"
    assert not (state / "calls").exists()


def test_matching_filename_without_exact_receipt_blocks_apply(state, publisher):
    manifest, data, _ = stage(state)
    archived = receipt(state, manifest, data)
    conflicting = json.loads(archived.read_bytes())
    conflicting["files"][0]["bytes"] += 1
    archived.write_text(json.dumps(conflicting))
    assert hf_publish.run_pending_hub(state, publisher)[0]["status"] == "invalid_receipt"
    assert not (state / "calls").exists()


def test_success_exit_without_receipt_is_unconfirmed(state, publisher):
    stage(state)
    (state / "omit_receipt").touch()
    result, = hf_publish.run_pending_hub(state, publisher)
    assert result["status"] == "apply_unconfirmed"
    assert result["returncode"] == 0


def test_changed_publisher_is_never_executed(state, publisher):
    stage(state)
    publisher.write_bytes(publisher.read_bytes() + b"\n")
    assert hf_publish.run_pending_hub(state, publisher)[0]["status"] == "publisher_identity_mismatch"
    assert not (state / "calls").exists()


@pytest.mark.parametrize("role", ["manifest", "publisher", "both"])
def test_invocation_uses_the_checked_manifest_and_publisher(state, publisher, monkeypatch, role):
    """Replace the queue entries between validation and starting the uploader."""
    manifest, data, _ = stage(state)
    checked = publisher.read_bytes()
    run = hf_publish.subprocess.run

    def replace_before_launch(*args, **kwargs):
        if role in ("manifest", "both"):
            other = json.loads(json.dumps(data))
            other["files"][0]["path"] = "releases/other/checkpoint.bin"
            peer = state.parent / "other.json"
            peer.write_text(json.dumps(other))
            peer.replace(manifest)
        if role in ("publisher", "both"):
            publisher.write_bytes(checked.replace(b"'calls'", b"'unselected'"))
        return run(*args, **kwargs)

    monkeypatch.setattr(hf_publish.subprocess, "run", replace_before_launch)
    result, = hf_publish.run_pending_hub(state, publisher)
    assert not (state / "unselected").exists()
    assert (state / "calls").read_text().splitlines() == [manifest.stem]
    saved = json.loads((state / f"{manifest.stem}-{_REVISION}.json").read_bytes())
    assert saved["files"][0]["path"] == data["files"][0]["path"]
    assert result["status"] == "published"
    assert not list(state.glob(".hub-attempt-*"))


@pytest.mark.parametrize("stage_name", ["manifest", "receipt"])
@pytest.mark.parametrize("issue", ["destination", "revision", "size", "deep"])
def test_ambiguous_records_do_not_hide_other_releases(state, publisher, stage_name, issue):
    manifest, data, _ = stage(state)
    other, _, _ = stage(state, repo="Publicus/legal-ir-autoencoder", kind="model")
    path = receipt(state, manifest, data) if stage_name == "receipt" else manifest
    raw = path.read_bytes()
    if issue == "deep":
        changed = b'[' * (sys.getrecursionlimit() + 200) + b'0' + b']' * (sys.getrecursionlimit() + 200)
    else:
        key = {"destination": b'path', "size": b'bytes',
               "revision": b'revision' if stage_name == 'receipt' else b'repo_id'}[issue]
        marker = b'"' + key + b'":'
        assert raw.count(marker) == 1
        changed = raw.replace(marker, marker + b'"other",' + marker)
    path.write_bytes(changed)
    if stage_name == "manifest":
        manifest = path.rename(path.with_name(hashlib.sha256(changed).hexdigest() + ".json"))
    results = hf_publish.run_pending_hub(state, publisher)
    status = {item["manifest_sha256"]: item["status"] for item in results}
    expected = "invalid_staged_input" if stage_name == "manifest" else "invalid_receipt"
    assert status == {other.stem: "published", manifest.stem: expected}
    assert (state / "calls").read_text().splitlines() == [other.stem]


@pytest.mark.parametrize("issue", ["same-size", "wrong-blob", "wrong-digest"])
def test_inspection_detects_damaged_pending_payloads(state, publisher, issue):
    manifest, data, payload = stage(state)
    if issue == "same-size":
        payload.write_bytes(bytes([_PAYLOAD[0] ^ 1]) + _PAYLOAD[1:])
    else:
        if issue == "wrong-digest":
            data["files"][0]["sha256"] = "9" * 64
            payload.rename(payload.with_name("9" * 64))
        else:
            data["files"][0]["git_blob_sha1"] = "8" * 40
        raw = json.dumps(data, sort_keys=True).encode()
        manifest.write_bytes(raw)
        manifest.rename(manifest.with_name(hashlib.sha256(raw).hexdigest() + ".json"))
    result, = hf_publish.run_pending_hub(state, publisher, inspect=True)
    assert result["status"] == "invalid_staged_input"
    assert not (state / "calls").exists()
    result, = hf_publish.run_pending_hub(state, publisher)
    assert result["status"] == "invalid_staged_input"
    assert not (state / "calls").exists()


@pytest.mark.parametrize("size", [0, 1024 * 1024, 1024 * 1024 + 17])
def test_pending_check_preserves_exact_chunk_boundaries(state, publisher, size):
    path, data, payload = stage(state)
    raw = b"x" * size
    digest = hashlib.sha256(raw).hexdigest()
    blob = hashlib.sha1(f"blob {size}\0".encode() + raw, usedforsecurity=False).hexdigest()
    data["files"][0].update(bytes=size, sha256=digest, git_blob_sha1=blob)
    payload.write_bytes(raw)
    payload.rename(payload.with_name(digest))
    record = json.dumps(data, sort_keys=True).encode()
    path.write_bytes(record)
    path.rename(path.with_name(hashlib.sha256(record).hexdigest() + ".json"))
    result, = hf_publish.run_pending_hub(state, publisher, inspect=True)
    assert result["status"] == "ready"
    assert hf_publish.run_pending_hub(state, publisher)[0]["status"] == "published"


def test_timeout_leaves_only_the_durable_inputs_and_can_retry(state, publisher, monkeypatch):
    manifest, _, obj = stage(state)
    raw = manifest.read_bytes()

    def timeout(cmd, **kwargs):
        assert Path(cmd[1]).read_bytes() == publisher.read_bytes()
        assert Path(cmd[2]).read_bytes() == raw
        assert Path(cmd[1]).parent == Path(cmd[2]).parent
        assert all(Path(p).stat().st_mode & 0o777 == 0o400 for p in cmd[1:3])
        raise hf_publish.subprocess.TimeoutExpired(cmd, kwargs["timeout"])

    with monkeypatch.context() as patch:
        patch.setattr(hf_publish.subprocess, "run", timeout)
        result, = hf_publish.run_pending_hub(state, publisher)
    assert result["status"] == "apply_unconfirmed" and result["reason"] == "timeout"
    assert manifest.read_bytes() == raw and obj.read_bytes() == _PAYLOAD
    assert not list(state.glob(".hub-attempt-*"))
    assert hf_publish.run_pending_hub(state, publisher)[0]["status"] == "published"


def test_verified_receipt_skips_payload_scan_and_publisher(state, monkeypatch):
    manifest, data, _ = stage(state)
    archived = receipt(state, manifest, data)

    def unexpected(*args, **kwargs):
        raise AssertionError("a completed snapshot has no pending payloads")

    monkeypatch.setattr(hf_publish, "_missing_objects", unexpected)
    for inspect in (True, False):
        result, = hf_publish.run_pending_hub(state, state / "unused", inspect=inspect)
        assert result["status"] == "already_published"
        assert result["receipt"] == str(archived)


@pytest.mark.parametrize("targets, valid", [
    (("/module.lean",), False),
    (("run/./data",), False),
    (("run//proof.json",), False),
    (("run/../proof.json",), False),
    (("run/record/",), False),
    (("run/.cache",), False),
    ((".hidden/module.lean",), False),
    (("run\\proof",), False),
    (("run/\nmodel",), False),
    (("ReAdMe.Md",), False),
    (("CONFIG.json",), False),
    (("run/\ud800",), False),
    (("out", "out.lean", "out/Main.lean"), False),
    (("out/Law/Claim.lean", "out"), False),
    (("proof/module", "proof/module/A/B"), False),
    (("one/Law.lean", "later/.config"), False),
    (("run/README.md", "run/config.json", "run/Claim.lean", "run/権利.olean"), True),
    (("runs/1", "runs/10/A", "runs/1a/A"), True),
], ids=[
    "absolute", "dot", "separator", "parent", "trailing", "hidden-file",
    "hidden-folder", "backslash", "control", "readme", "config", "surrogate",
    "file-as-folder", "folder-as-file", "nested-prefix", "last-path-invalid",
    "nested-metadata-and-unicode", "similar-names",
])
def test_periodic_destination_preflight_keeps_peer_delivery(state, publisher, targets, valid):
    peer, data, _ = stage(state)
    data["files"] = [dict(data["files"][0], path=path) for path in targets]
    raw = json.dumps(data, sort_keys=True).encode()
    selected = hashlib.sha256(raw).hexdigest()
    manifest = peer.with_name(selected + ".json")
    manifest.write_bytes(raw)

    def results(inspect):
        rows = hf_publish.run_pending_hub(state, publisher, inspect=inspect)
        return {row["manifest_sha256"]: row["status"] for row in rows}

    preview = results(True)
    assert not (state / "calls").exists()
    first = results(False)
    second = results(False)
    assert manifest.read_bytes() == raw
    assert (preview[peer.stem], first[peer.stem], second[peer.stem]) == (
        "ready", "published", "already_published")
    assert (preview[selected], first[selected], second[selected]) == (
        ("ready", "published", "already_published") if valid else ("invalid_staged_input",) * 3)
    calls = (state / "calls").read_text().splitlines()
    assert sorted(calls) == sorted([peer.stem, selected] if valid else [peer.stem])


@pytest.mark.parametrize("revision", ["main", "b" * 39, "0" * 40, _REVISION])
def test_periodic_receipt_requires_a_commit_revision(state, publisher, revision):
    manifest, data, _ = stage(state)
    archived = receipt(state, manifest, data)
    saved = json.loads(archived.read_bytes())
    archived.unlink()
    destination = state / f"{manifest.stem}-{revision}.json"
    destination.write_text(json.dumps(dict(saved, revision=revision)))
    expected = "already_published" if revision == _REVISION else "invalid_receipt"
    for inspect in (True, False):
        result, = hf_publish.run_pending_hub(state, publisher, inspect=inspect)
        assert result["status"] == expected
    assert not (state / "calls").exists()
