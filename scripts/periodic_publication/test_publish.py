import fcntl
import os
from pathlib import Path
import random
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
            pushed.append(run(repository, "remote", "get-url", args[-2]))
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


def test_staged_modified_file_restores_on_a_blobless_base(tmp_path, monkeypatch):
    source, origin, _ = make_repo(tmp_path, "project")
    remote = tmp_path / "project.git"
    run(remote, "config", "uploadpack.allowFilter", "true")
    snapshot = source / "snapshot"
    first = random.Random(23).randbytes(128 * 1024)
    snapshot.write_bytes(first)
    run(source, "add", snapshot.name)
    run(source, "commit", "-m", "first retained snapshot")
    base = run(source, "rev-parse", "HEAD")
    base_blob = run(source, "rev-parse", f"HEAD:{snapshot.name}")
    run(source, "push", "origin", "HEAD:refs/heads/main")
    updated = first + b"updated snapshot\n"
    snapshot.write_bytes(updated)
    run(source, "add", snapshot.name)
    run(source, "commit", "-m", "extend retained snapshot")
    selected = run(source, "rev-parse", "HEAD")
    selected_blob = run(source, "rev-parse", f"HEAD:{snapshot.name}")
    state, job = stage(tmp_path, [git_step(source, origin, base, selected)])
    bundle = state / "git-ready" / job / "0.bundle"

    original_git = publish.git
    observed_imports = []

    def observe_bundle_import(repository, *args, **kwargs):
        if args[0] == "push":
            assert "--no-thin" in args
        is_bundle_fetch = args[0] == "fetch" and str(bundle) in args
        assert kwargs.get("allow_promisor", False) == (is_bundle_fetch or args[0] == "push")
        if not is_bundle_fetch:
            return original_git(repository, *args, **kwargs)

        assert run(repository, "remote").splitlines() == ["origin"]
        assert run(repository, "remote", "get-url", "origin") == origin
        assert run(repository, "config", "--get", "remote.origin.promisor") == "true"
        missing = original_git(repository, "rev-list", "--objects", "--all", "--missing=print")
        assert f"?{base_blob}" in missing.splitlines()
        result = original_git(repository, *args, **kwargs)
        assert original_git(repository, "rev-parse", publish.STAGED_REF) == selected
        assert original_git(repository, "cat-file", "-s", base_blob) == str(len(first))
        restored = subprocess.check_output(
            ["git", "-C", str(repository), "cat-file", "blob", selected_blob],
            env=dict(os.environ, GIT_NO_LAZY_FETCH="1"),
        )
        assert restored == updated
        observed_imports.append(selected)
        return result

    source.rename(tmp_path / "removed-checkout")
    monkeypatch.setattr(publish, "git", observe_bundle_import)
    (complete,) = publish.publish_git(state, False)
    assert "blocker" not in complete, complete
    assert observed_imports == [selected]
    assert complete["steps"][0]["after"] == selected
    assert run(remote, "rev-parse", "refs/heads/main") == selected


def test_remote_ancestor_advance_at_transport_does_not_publish(tmp_path, monkeypatch):
    source, origin, base = make_repo(tmp_path, "project")
    intermediate = change(source, "peer_first_commit")
    selected = change(source, "selected_next_commit")
    state, job = stage(tmp_path, [git_step(source, origin, base, selected)])
    original_git = publish.git
    advances = []

    def concurrent_git(repo, *args, **kwargs):
        if "push" in args:
            advances.append(run(source, "push", "origin", f"{intermediate}:refs/heads/main"))
        return original_git(repo, *args, **kwargs)

    monkeypatch.setattr(publish, "git", concurrent_git)
    outcome, = publish.publish_git(state, False)
    assert len(advances) == 1
    assert run(tmp_path / "project.git", "rev-parse", "refs/heads/main") == intermediate
    assert "blocker" in outcome
    assert (state / "git-ready" / job / "0.bundle").is_file()
    assert not (state / "git-ready" / job / "published.json").exists()


@pytest.mark.parametrize("already_staged", [False, True], ids=["stage", "restore"])
def test_refuses_undeclared_gitlink_removal(tmp_path, monkeypatch, already_staged):
    _, child_origin, child_commit = make_repo(tmp_path, "child")
    parent, parent_origin, _ = make_repo(tmp_path, "parent")
    registered_path = "external/child"
    (parent / ".gitmodules").write_text(
        f'[submodule "child"]\n\tpath = {registered_path}\n\turl = {child_origin}\n'
    )
    run(parent, "add", ".gitmodules")
    run(parent, "update-index", "--add", "--cacheinfo", f"160000,{child_commit},{registered_path}")
    run(parent, "commit", "-m", "register the child")
    base = run(parent, "rev-parse", "HEAD")
    run(parent, "push", "origin", "HEAD:refs/heads/main")
    run(parent, "update-index", "--force-remove", "--", registered_path)
    run(parent, "commit", "-m", "drop the gitlink")
    selected = run(parent, "rev-parse", "HEAD")
    assert run(parent, "ls-tree", selected, "--", registered_path) == ""
    steps = [git_step(parent, parent_origin, base, selected)]
    remote = tmp_path / "parent.git"

    if already_staged:
        # Reopen a bundle that could have been queued before deletion checks.
        with monkeypatch.context() as legacy:
            legacy.setattr(publish, "check_links", lambda *_: None)
            state, job = stage(tmp_path, steps)
        (outcome,) = publish.publish_git(state, False)
        assert run(remote, "rev-parse", "refs/heads/main") == base
        assert "gitlink" in outcome["blocker"]
        assert (state / "git-ready" / job / "0.bundle").is_file()
        assert not (state / "git-ready" / job / "published.json").exists()
    else:
        with pytest.raises(publish.PublicationError, match="gitlink"):
            stage(tmp_path, steps)
        assert run(remote, "rev-parse", "refs/heads/main") == base

    assert run(remote, "ls-tree", "main", "--", registered_path).split()[2] == child_commit


@pytest.mark.parametrize("local_ci_marker", [False, True], ids=["held-unmarked-head", "published-marked-head"])
def test_local_ci_only_checks_the_selected_commit_before_git_push(tmp_path, monkeypatch, local_ci_marker):
    source, origin, base = make_repo(tmp_path, "project")
    (source / "prior").write_text("completed prerequisite\n")
    run(source, "add", "prior")
    run(source, "commit", "-m", "Prepare candidate history [skip ci]")

    (source / "current").write_text("qualified local integration\n")
    run(source, "add", "current")
    body = "Local validation completed.\n\n[skip ci]" if local_ci_marker else "Local validation completed."
    run(source, "commit", "-m", "Select current integration", "-m", body)
    selected = run(source, "rev-parse", "HEAD")
    state, job = stage(tmp_path, [git_step(source, origin, base, selected)])
    ready = state / "git-ready" / job
    original_bundle = publish.digest(ready / "0.bundle")
    source.rename(tmp_path / "removed-source")

    pushes = []
    original_git = publish.git

    def observe_push(repository, *args, **kwargs):
        if args[0] == "push":
            pushes.append(repository)
        return original_git(repository, *args, **kwargs)

    monkeypatch.setattr(publish, "git", observe_push)
    (outcome,) = publish.publish_git(state, False, local_ci_only=True)
    actual = run(tmp_path / "project.git", "rev-parse", "refs/heads/main")
    assert publish.digest(ready / "0.bundle") == original_bundle
    if local_ci_marker:
        assert len(pushes) == 1
        assert actual == selected == outcome["steps"][0]["after"]
        assert (ready / "published.json").is_file()
    else:
        assert not pushes
        assert actual == base
        assert outcome["blocker"]
        assert not (ready / "published.json").exists()
