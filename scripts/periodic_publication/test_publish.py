import fcntl
from pathlib import Path
import subprocess

import pytest

import publish


def run(path, *args):
    return subprocess.check_output(
        ["git", "-C", str(path), "-c", "user.name=Fixture", "-c", "user.email=fixture@example.invalid", *args],
        text=True, stderr=subprocess.PIPE,
    ).strip()


def make_repo(root, name):
    source = root / name
    source.mkdir()
    run(source, "init", "--initial-branch=main")
    (source / "readme").write_text("public starting point\n")
    run(source, "add", "readme")
    run(source, "commit", "-m", "initial")
    remote = root / f"{name}.git"
    run(root, "clone", "--bare", str(source), str(remote))
    origin = remote.as_uri()
    run(source, "remote", "add", "origin", origin)
    return source, origin, run(source, "rev-parse", "HEAD")


def change(source, name):
    (source / name).write_text("qualified content\n")
    run(source, "add", name)
    run(source, "commit", "-m", name)
    return run(source, "rev-parse", "HEAD")


def stage(tmp_path, steps):
    state = tmp_path / "state"
    state.mkdir()
    evidence = tmp_path / "evidence"
    evidence.write_text("selected immutable fixture\n")
    manifest = tmp_path / "plan.json"
    publish.write_report(manifest, {"schema": "git-main-publication/v1",
        "evidence": {"path": str(evidence), "sha256": publish.digest(evidence)}, "steps": steps})
    return state, publish.stage_git(state, manifest)


def git_step(source, origin, base, commit, links=None):
    return {"source": str(source), "origin": origin, "base": base, "commit": commit, "links": links or []}


@pytest.fixture(autouse=True)
def local_destinations(monkeypatch):
    monkeypatch.setattr(publish, "github_origin", lambda value: value)


def test_publishes_child_then_parent_after_both_source_checkouts_disappear(tmp_path):
    child, child_origin, child_base = make_repo(tmp_path, "child")
    parent, parent_origin, parent_base = make_repo(tmp_path, "parent")
    child_tip = change(child, "child-recovery")
    run(parent, "update-index", "--add", "--cacheinfo", f"160000,{child_tip},external/child")
    run(parent, "commit", "-m", "pin published child")
    parent_tip = run(parent, "rev-parse", "HEAD")
    state, job = stage(tmp_path, [
        git_step(child, child_origin, child_base, child_tip),
        git_step(parent, parent_origin, parent_base, parent_tip,
                 [{"path": "external/child", "origin": child_origin, "commit": child_tip}]),
    ])
    child.rename(tmp_path / "removed-child")
    parent.rename(tmp_path / "removed-parent")
    check, = publish.publish_git(state, True)
    assert [row["status"] for row in check["steps"]] == ["ready", "ready"]
    assert remote_tips(tmp_path) == (child_base, parent_base)
    complete, = publish.publish_git(state, False)
    assert [row["after"] for row in complete["steps"]] == [child_tip, parent_tip]
    assert run(tmp_path / "parent.git", "ls-tree", "main", "external/child").split()[2] == child_tip
    assert (state / "git-ready" / job / "published.json").is_file()
    assert not publish.publish_git(state, False)


def remote_tips(tmp_path):
    return tuple(run(tmp_path / f"{name}.git", "rev-parse", "refs/heads/main") for name in ("child", "parent"))


def test_remote_advance_preserves_staged_git_bundle(tmp_path):
    source, origin, base = make_repo(tmp_path, "project")
    selected = change(source, "chosen")
    state, job = stage(tmp_path, [git_step(source, origin, base, selected)])
    run(source, "switch", "--detach", base)
    other_tip = change(source, "concurrent")
    run(source, "push", "origin", "HEAD:refs/heads/main")
    outcome, = publish.publish_git(state, False)
    assert "advanced" in outcome["blocker"]
    assert run(tmp_path / "project.git", "rev-parse", "refs/heads/main") == other_tip
    assert (state / "git-ready" / job / "0.bundle").is_file()


def test_running_publication_owner_defers_apply_but_allows_inspection(tmp_path, monkeypatch):
    source, origin, base = make_repo(tmp_path, "project")
    selected = change(source, "chosen")
    state, job = stage(tmp_path, [git_step(source, origin, base, selected)])
    ready = state / "git-ready" / job
    bundle_sha = publish.digest(ready / "0.bundle")
    owner_path = tmp_path / "source-publication.lock"
    readbacks = []
    original_remote_main = publish.remote_main

    def record_readback(repository, destination):
        readbacks.append(destination)
        return original_remote_main(repository, destination)

    monkeypatch.setattr(publish, "remote_main", record_readback)
    with owner_path.open("a") as owner:
        fcntl.flock(owner, fcntl.LOCK_EX | fcntl.LOCK_NB)
        outcome = publish.publish_git(state, False, coordination_lock=owner_path)
        assert outcome == [{"status": "waiting_for_publication_owner"}]
        assert not readbacks
        assert not (ready / "published.json").exists()
        assert publish.digest(ready / "0.bundle") == bundle_sha

        (inspection,) = publish.publish_git(state, True, coordination_lock=owner_path)
        assert inspection["steps"][0]["status"] == "ready"
        assert readbacks == [origin]
        assert run(tmp_path / "project.git", "rev-parse", "refs/heads/main") == base
        assert not (ready / "published.json").exists()

    (complete,) = publish.publish_git(state, False, coordination_lock=owner_path)
    assert complete["steps"][0]["after"] == selected
    assert run(tmp_path / "project.git", "rev-parse", "refs/heads/main") == selected
    assert (ready / "published.json").is_file()


def test_git_interlock_is_held_through_child_and_parent_pushes(tmp_path, monkeypatch):
    child, child_origin, child_base = make_repo(tmp_path, "child")
    parent, parent_origin, parent_base = make_repo(tmp_path, "parent")
    child_tip = change(child, "child-recovery")
    run(parent, "update-index", "--add", "--cacheinfo", f"160000,{child_tip},external/child")
    run(parent, "commit", "-m", "pin published child")
    parent_tip = run(parent, "rev-parse", "HEAD")
    state, _ = stage(tmp_path, [
        git_step(child, child_origin, child_base, child_tip),
        git_step(parent, parent_origin, parent_base, parent_tip,
                 [{"path": "external/child", "origin": child_origin, "commit": child_tip}]),
    ])
    owner_path = tmp_path / "source-publication.lock"
    owner_path.touch()
    pushed = []
    original_git = publish.git

    def check_push_lock(repository, *args, **kwargs):
        if args[0] == "push":
            with owner_path.open("a") as contender:
                with pytest.raises(BlockingIOError):
                    fcntl.flock(contender, fcntl.LOCK_EX | fcntl.LOCK_NB)
            pushed.append(args[-2])
        return original_git(repository, *args, **kwargs)

    monkeypatch.setattr(publish, "git", check_push_lock)
    (complete,) = publish.publish_git(state, False, coordination_lock=owner_path)
    assert pushed == [child_origin, parent_origin]
    assert [step["after"] for step in complete["steps"]] == [child_tip, parent_tip]
    with owner_path.open("a") as contender:
        fcntl.flock(contender, fcntl.LOCK_EX | fcntl.LOCK_NB)


def test_missing_shared_lock_keeps_the_job_ready_without_creating_a_new_lock(tmp_path, monkeypatch):
    source, origin, base = make_repo(tmp_path, "project")
    selected = change(source, "chosen")
    state, job = stage(tmp_path, [git_step(source, origin, base, selected)])
    ready = state / "git-ready" / job
    before = {path.name: publish.digest(path) for path in ready.iterdir()}
    missing_lock = tmp_path / "source-publication.lock"

    def fail_remote_call(*args):
        pytest.fail("Git used a remote despite the missing shared lock")

    monkeypatch.setattr(publish, "remote_main", fail_remote_call)
    outcome = publish.publish_git(state, False, coordination_lock=missing_lock)
    assert outcome == [{"status": "publication_lock_unavailable"}]
    assert {path.name: publish.digest(path) for path in ready.iterdir()} == before
    assert run(tmp_path / "project.git", "rev-parse", "refs/heads/main") == base
    assert not missing_lock.exists()
