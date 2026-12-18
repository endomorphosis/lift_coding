import hashlib
import json
from pathlib import Path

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
