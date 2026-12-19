import fcntl
import hashlib
import os
from pathlib import Path
import random
import subprocess
from tempfile import TemporaryDirectory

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
    original = publish.github_origin
    monkeypatch.setattr(publish, "github_origin", lambda value: value)
    return original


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


@pytest.mark.parametrize("filtered", [False, True], ids=["ordinary", "promisor"])
@pytest.mark.parametrize("split", [False, True], ids=["linear", "merged"])
def test_restore_qualified_branch_without_original_worktree(tmp_path, filtered, split):
    source, origin, _ = make_repo(tmp_path, "project")
    remote = tmp_path / "project.git"
    if filtered:
        run(remote, "config", "uploadpack.allowFilter", "true")
        run(remote, "config", "uploadpack.allowAnySHA1InWant", "true")
    if split:
        run(source, "switch", "-c", "review")
        reviewed = change(source, "reviewed")
        run(source, "switch", "main")
    change(source, "other-work")
    base = change(source, "other-publication")
    run(source, "push", "origin", "main")
    if split:
        run(source, "merge", "--no-ff", "-m", "join reviewed branch", "review")
    else:
        reviewed = change(source, "reviewed")
    selected = change(source, "handoff [skip ci]")
    state, job = stage(tmp_path, [git_step(source, origin, base, selected)])
    source.rename(tmp_path / "removed-source")

    result, = publish.publish_git(state, False, local_ci_only=True)
    assert "blocker" not in result, result
    assert run(remote, "rev-parse", "main") == selected
    run(remote, "merge-base", "--is-ancestor", reviewed, selected)
    assert (state / "git-ready" / job / "published.json").is_file()
    assert publish.publish_git(state, False, local_ci_only=True) == []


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


@pytest.mark.parametrize("restore", [False, True], ids=["stage", "restore"])
@pytest.mark.parametrize("variant", [
    "selected", "other-origin", "missing-path", "duplicate-path", "duplicate-url", "removed",
])
def test_gitlink_uses_committed_submodule_origin(tmp_path, monkeypatch, restore, variant):
    _, registered, old = make_repo(tmp_path, "child")
    other, alternate, _ = make_repo(tmp_path, "other")
    selected = change(other, "new-child")
    run(other, "push", "origin", "HEAD:refs/heads/main")
    parent, origin, _ = make_repo(tmp_path, "parent")
    modules = parent / ".gitmodules"
    path = "external/legal source"
    header = f'[submodule "project.child"]\n\tpath = {path}\n'
    initial = header + f"\turl = {registered}\n"
    updated = header + f"\turl = {alternate}\n"
    modules.write_text(initial)
    run(parent, "add", ".gitmodules")
    run(parent, "update-index", "--add", "--cacheinfo", f"160000,{old},{path}")
    run(parent, "commit", "-m", "record old child")
    run(parent, "push", "origin", "HEAD:refs/heads/main")
    base = run(parent, "rev-parse", "HEAD")
    if variant == "removed":
        run(parent, "rm", ".gitmodules")
    else:
        modules.write_text({
            "selected": updated,
            "other-origin": initial,
            "missing-path": updated.replace(path, "external/different"),
            "duplicate-path": initial + updated.replace("project.child", "second"),
            "duplicate-url": initial + f"\turl = {alternate}\n",
        }[variant])
        run(parent, "add", ".gitmodules")
    run(parent, "update-index", "--cacheinfo", f"160000,{selected},{path}")
    run(parent, "commit", "-m", "pin intended child [skip ci]")
    tip = run(parent, "rev-parse", "HEAD")
    # The caller's current file deliberately disagrees with the commit.
    modules.write_text(initial if variant == "selected" else updated)
    steps = [git_step(parent, origin, base, tip, [{"path": path, "origin": alternate, "commit": selected}])]
    if not restore and variant != "selected":
        with pytest.raises(publish.PublicationError, match="gitlink"):
            stage(tmp_path, steps)
        return
    if restore:
        with monkeypatch.context() as legacy:
            legacy.setattr(publish, "check_links", lambda *_: None)
            state, job = stage(tmp_path, steps)
    else:
        state, job = stage(tmp_path, steps)
    parent.rename(tmp_path / "previous-checkout")
    outcome, = publish.publish_git(state, False, local_ci_only=True)
    if variant == "selected":
        assert outcome["steps"][0]["after"] == tip
        assert run(tmp_path / "parent.git", "rev-parse", "main") == tip
    else:
        assert run(tmp_path / "parent.git", "rev-parse", "main") == base
        assert "gitlink" in outcome["blocker"]
        assert (state / "git-ready" / job / "0.bundle").is_file()
        assert not (state / "git-ready" / job / "published.json").exists()


@pytest.mark.parametrize("restore", [False, True], ids=["stage", "restore"])
@pytest.mark.parametrize("mode", ["undeclared", "selected", "removed", "extra-url", "metadata"])
def test_registration_changed_at_same_child_commit(tmp_path, monkeypatch, restore, mode):
    _, registered, pin = make_repo(tmp_path, "child")
    run(tmp_path, "clone", "--bare", registered, "peer.git")
    peer = (tmp_path / "peer.git").as_uri()
    parent, origin, _ = make_repo(tmp_path, "parent")
    path = "external/child"
    modules = parent / ".gitmodules"
    initial = f'[submodule "child"]\n\tpath = {path}\n\turl = {registered}\n'
    modules.write_text(initial)
    run(parent, "add", ".gitmodules")
    run(parent, "update-index", "--add", "--cacheinfo", f"160000,{pin},{path}")
    run(parent, "commit", "-m", "register child")
    run(parent, "push", "origin", "main")
    base = run(parent, "rev-parse", "main")
    if mode == "removed":
        run(parent, "rm", ".gitmodules")
    else:
        data = {"extra-url": initial + f"\turl = {peer}\n",
                "metadata": initial + "\tbranch = main\n"}.get(mode, initial.replace(registered, peer))
        modules.write_text(data)
        run(parent, "add", ".gitmodules")
    run(parent, "commit", "-m", "registration edit [skip ci]")
    tip = run(parent, "rev-parse", "main")
    modules.write_text(initial)
    source = parent / "work"
    source.mkdir()
    links = [{"path": path, "origin": peer, "commit": pin}] if mode == "selected" else []
    steps = [git_step(source, origin, base, tip, links)]
    allowed = mode in ("selected", "metadata")
    if not restore and not allowed:
        with pytest.raises(publish.PublicationError, match="gitlink"):
            stage(tmp_path, steps)
        return
    with monkeypatch.context() as local:
        if restore:
            local.setattr(publish, "check_links", lambda *_: None)
        state, job = stage(tmp_path, steps)
    parent.rename(tmp_path / "retired")
    result, = publish.publish_git(state, False, local_ci_only=True)
    assert run(tmp_path / "parent.git", "rev-parse", "main") == (tip if allowed else base)
    if allowed:
        assert result["steps"][0]["after"] == tip
    else:
        assert "gitlink" in result["blocker"]
        assert not (state / "git-ready" / job / "published.json").exists()


def test_selected_parent_cannot_pin_an_earlier_child_in_the_same_plan(tmp_path):
    child, origin, base = make_repo(tmp_path, "child")
    selected = change(child, "new-child")
    parent, destination, previous = make_repo(tmp_path, "parent")
    (parent / ".gitmodules").write_text(f'[submodule "child"]\npath = child\nurl = {origin}\n')
    run(parent, "add", ".gitmodules")
    run(parent, "update-index", "--add", "--cacheinfo", f"160000,{base},child")
    run(parent, "commit", "-m", "pin earlier child")
    tip = run(parent, "rev-parse", "HEAD")
    with pytest.raises(publish.PublicationError, match="gitlink"):
        stage(tmp_path, [
            git_step(child, origin, base, selected),
            git_step(parent, destination, previous, tip, [{"path": "child", "origin": origin, "commit": base}]),
        ])
    assert run(tmp_path / "child.git", "rev-parse", "main") == base


@pytest.mark.parametrize("matching", [False, True], ids=["wrong", "declared"])
def test_gitlink_restores_unchanged_registration_missing_from_staging_store(tmp_path, matching):
    child, origin, first = make_repo(tmp_path, "child")
    selected = change(child, "qualified")
    run(child, "push", "origin", "HEAD:refs/heads/main")
    _, wrong, _ = make_repo(tmp_path, "unrelated")
    parent, target, _ = make_repo(tmp_path, "parent")
    run(tmp_path / "parent.git", "config", "uploadpack.allowFilter", "true")
    (parent / ".gitmodules").write_text(
        f'[submodule "code"]\npath = external/child\nurl = {origin if matching else wrong}\n'
    )
    run(parent, "add", ".gitmodules")
    run(parent, "update-index", "--add", "--cacheinfo", f"160000,{first},external/child")
    run(parent, "commit", "-m", "register")
    run(parent, "push", "origin", "HEAD:refs/heads/main")
    base = run(parent, "rev-parse", "HEAD")
    run(parent, "update-index", "--cacheinfo", f"160000,{selected},external/child")
    run(parent, "commit", "-m", "update [skip ci]")
    tip = run(parent, "rev-parse", "HEAD")

    # Workers can stage from a bare tree-only copy with no promisor.
    packed = subprocess.check_output(
        ["git", "pack-objects", "--stdout", "--revs", "--filter=blob:none"],
        cwd=parent, input=(tip + "\n").encode(),
    )
    worker = tmp_path / "worker.git"
    run(tmp_path, "init", "--bare", worker.name)
    run(worker, "remote", "add", "origin", target)
    subprocess.run(["git", "index-pack", "--stdin"], cwd=worker, input=packed, check=True)
    run(worker, "update-ref", "refs/heads/main", tip)
    manifest_id = run(parent, "rev-parse", "HEAD:.gitmodules")
    assert f"?{manifest_id}" in run(worker, "rev-list", "--objects", "--missing=print", tip).splitlines()
    link = {"path": "external/child", "origin": origin, "commit": selected}
    state, job = stage(tmp_path, [git_step(worker, target, base, tip, [link])])
    worker.rename(tmp_path / "removed-worker")
    outcome, = publish.publish_git(state, False, local_ci_only=True)
    assert run(tmp_path / "parent.git", "rev-parse", "main") == (tip if matching else base)
    if matching:
        assert outcome["steps"][0]["after"] == tip
    else:
        assert "gitlink" in outcome["blocker"]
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


@pytest.mark.parametrize("fault", [
    "untouched", "empty", "duplicate", "aliased", "job", "partial", "origin",
    "before", "after", "status", "inconsistent_reuse", "evidence",
    "missing-bundle", "damaged-bundle", "damaged-pins", "plan-bytes",
])
def test_validate_saved_publication_before_skipping(tmp_path, monkeypatch, fault):
    source, origin, base = make_repo(tmp_path, "project")
    selected = change(source, "selected [skip ci]")
    state, job = stage(tmp_path, [git_step(source, origin, base, selected)])
    folder = state / "git-ready" / job
    publish.publish_git(state, False, local_ci_only=True)
    receipt = folder / "published.json"
    result = publish.read_json(receipt)
    assert result["steps"][0]["after"] == selected
    if fault == "empty":
        receipt.write_bytes(b"")
    elif fault == "duplicate":
        receipt.write_bytes(b'{"job":"another",' + receipt.read_bytes()[1:])
    elif fault == "aliased":
        target = receipt.rename(receipt.with_suffix(".original"))
        receipt.symlink_to(target)
    elif fault == "evidence":
        (folder / "evidence").write_text("other evidence")
    elif fault == "missing-bundle":
        (folder / "0.bundle").unlink()
    elif fault == "damaged-bundle":
        (folder / "0.bundle").write_bytes(b"truncated")
    elif fault == "damaged-pins":
        (folder / "bundle-pins.json").write_bytes(publish.json_bytes(["0" * 64]))
    elif fault == "plan-bytes":
        with (folder / "plan.json").open("ab") as handle:
            handle.write(b" ")
    elif fault != "untouched":
        if fault == "job":
            result["job"] = "0" * 64
        elif fault == "partial":
            result["steps"] = []
        elif fault == "inconsistent_reuse":
            result["steps"][0]["status"] = "already_published"
        else:
            result["steps"][0][fault] = {
                "origin": "file:///wrong", "before": selected, "after": base, "status": "ready",
            }[fault]
        receipt.write_bytes(publish.json_bytes(result))
    existing = receipt.read_bytes()
    monkeypatch.setattr(publish, "remote_main", lambda *a: pytest.fail("unnecessary Git retry"))
    for inspect in [True, False]:
        outcomes = publish.publish_git(state, inspect)
        if fault == "untouched":
            assert not outcomes
        else:
            assert len(outcomes) == 1 and outcomes[0].get("blocker")
            assert outcomes[0]["job"] == job
    assert receipt.read_bytes() == existing
    assert run(tmp_path / "project.git", "rev-parse", "main") == selected


def test_interrupted_publication_record_recovers_without_a_second_push(tmp_path, monkeypatch):
    source, origin, base = make_repo(tmp_path, "project")
    selected = change(source, "restartable")
    state, job = stage(tmp_path, [git_step(source, origin, base, selected)])
    receipt = state / "git-ready" / job / "published.json"
    calls = []
    git = publish.git

    def observe(repository, *args, **kwargs):
        if args[0] == "push":
            calls.append(args[-1])
        return git(repository, *args, **kwargs)

    monkeypatch.setattr(publish, "git", observe)
    with monkeypatch.context() as interruption:
        def stop(_fd):
            raise OSError("interrupted before receipt became durable")

        interruption.setattr(os, "fsync", stop)
        interrupted, = publish.publish_git(state, False)
        assert interrupted["blocker"] == "OSError"
        assert run(tmp_path / "project.git", "rev-parse", "main") == selected
        assert not receipt.exists()
    recovered, = publish.publish_git(state, False)
    assert recovered["steps"][0]["status"] == "already_published"
    assert publish.read_json(receipt) == recovered
    assert not publish.publish_git(state, False)
    assert len(calls) == 1


def test_aliased_shared_lock_never_grants_a_second_git_owner(tmp_path):
    source, origin, base = make_repo(tmp_path, "project")
    selected = change(source, "selected")
    state, job = stage(tmp_path, [git_step(source, origin, base, selected)])
    lock = tmp_path / "shared.lock"
    other = tmp_path / "different.lock"
    other.touch()
    lock.symlink_to(other)
    assert publish.publish_git(state, False, lock) == [{"status": "publication_lock_unavailable"}]
    assert run(tmp_path / "project.git", "rev-parse", "main") == base
    assert not (state / "git-ready" / job / "published.json").exists()


def test_retained_multi_origin_receipt_requires_publication_order(tmp_path, monkeypatch):
    first, origin_a, base_a = make_repo(tmp_path, "first")
    second, origin_b, base_b = make_repo(tmp_path, "second")
    state, job = stage(tmp_path, [
        git_step(first, origin_a, base_a, change(first, "a")),
        git_step(second, origin_b, base_b, change(second, "b")),
    ])
    receipt = state / "git-ready" / job / "published.json"
    outcome, = publish.publish_git(state, False)
    monkeypatch.setattr(publish, "remote_main", lambda *a: pytest.fail("unexpected retry"))
    # Earlier publishers attached optional transport telemetry to successful steps.
    outcome["steps"][0].update(advertised_tip_guard_sha256="7" * 64,
                                source_ref="refs/heads/review/check", push="local transport",
                                started="2026-12-18T08:00:00Z", verified_utc="2026-12-18T08:00:08Z")
    outcome["steps"][1]["status"] = "present_after_push_error"
    receipt.write_bytes(publish.json_bytes(outcome))
    assert not publish.publish_git(state, True)
    outcome["steps"].reverse()
    receipt.write_bytes(publish.json_bytes(outcome))
    blocked, = publish.publish_git(state, False)
    assert blocked["blocker"] and not blocked["steps"]


@pytest.mark.parametrize("fault", [
    "confirmed", "old-hook", "short-url", "wrong-url", "wrong-branch", "wrong-ref",
    "foreign-before", "foreign-after", "rejected", "forced", "extra", "no-finish",
    "reversed-clock", "bad-time", "missing-hook", "changed-hook", "changed-child",
    "wrong-status", "nontext", "empty", "wrong-source-and-output",
    "unstructured", "truncated-range", "invalid-source", "missing-zone",
])
def test_saved_review_push_matches_selected_transport(tmp_path, monkeypatch, local_destinations, fault):
    # Replay the two actual hook formats without issuing a remote request.
    monkeypatch.setattr(publish, "github_origin", local_destinations)
    url = "https://github.com/endomorphosis/lift_coding"
    origin = url + ".git"
    source_ref = "refs/heads/review/proof-replay"
    child = "https://github.com/endomorphosis/ipfs_datasets_py.git"
    before, after, pin = "a" * 40, "b" * 40, "c" * 40
    step = git_step(tmp_path, origin, before, after,
                    [{"path": "external/ipfs_datasets", "origin": child, "commit": pin}])
    hook = (
        "#!/bin/sh\n"
        "IFS=' ' read -r source_ref source_oid remote_ref remote_oid || exit 1\n"
        f'[ "$source_ref" = "{source_ref}" ] && [ "$source_oid" = "{after}" ] && '
        f'[ "$remote_ref" = "refs/heads/main" ] && [ "$remote_oid" = "{before}" ] || exit 1\n'
    )
    if fault == "old-hook":
        hook += "! IFS= read -r extra\n"
    else:
        hook += (
            "if IFS= read -r extra; then exit 1; fi\n"
            f"child=$(git ls-remote --exit-code --refs {child} refs/heads/main) || exit 1\n"
            f"[ \"$child\" = '{pin}\trefs/heads/main' ] || exit 1\n"
        )
    push = f"To {origin}\n \t{source_ref}:refs/heads/main\t{before[:9]}..{after[:9]}\nDone"
    row = dict(origin=origin, before=before, after=after, status="published", source_ref=source_ref,
               advertised_tip_guard_sha256=hashlib.sha256(hook.encode()).hexdigest(), push=push,
               started="2026-12-18T08:00:00Z", verified_utc="2026-12-18T08:00:03Z")
    changes = {
        "short-url": dict(push=push.replace(origin, url)),
        "wrong-url": dict(push=push.replace(origin, child)),
        "wrong-branch": dict(push=push.replace(":refs/heads/main", ":refs/heads/other")),
        "wrong-ref": dict(push=push.replace(source_ref, "refs/heads/other")),
        "foreign-before": dict(push=push.replace(before[:9], pin[:9])),
        "foreign-after": dict(push=push.replace(after[:9], pin[:9])),
        "rejected": dict(push=push.replace("\n \t", "\n!\t")),
        "forced": dict(push=push.replace("\n \t", "\n+\t")),
        "extra": dict(push=push.replace("\nDone", "\n!\trefs/tags/x:refs/tags/x\t[rejected]\nDone")),
        "no-finish": dict(push=push.removesuffix("\nDone")),
        "reversed-clock": dict(verified_utc="2026-12-18T07:55:03Z"),
        "bad-time": dict(started=False),
        "missing-hook": dict(advertised_tip_guard_sha256=None),
        "changed-hook": dict(advertised_tip_guard_sha256="e" * 64),
        "wrong-status": dict(status="present_after_push_error"),
        "unstructured": dict(push="delivery reported"),
        "truncated-range": dict(push=push.replace(before[:9], before[:2])),
        "invalid-source": dict(source_ref=False),
        "missing-zone": dict(started="2026-12-18T08:00:00"),
        "nontext": dict(push=[]),
        "empty": dict(push=""),
        "wrong-source-and-output": dict(source_ref="refs/heads/other",
                                        push=push.replace(source_ref, "refs/heads/other")),
    }
    if fault == "changed-child":
        step["links"][0]["commit"] = "d" * 40
    result = {"job": tmp_path.name, "steps": [{**row, **changes.get(fault, {})}]}
    if fault in ("confirmed", "old-hook", "short-url"):
        publish.verify_published(tmp_path, {"steps": [step]}, result)
    else:
        with pytest.raises(publish.PublicationError, match="transport"):
            publish.verify_published(tmp_path, {"steps": [step]}, result)


@pytest.mark.parametrize("damaged", ["plan.json", "bundle-pins.json", "published.json"])
def test_unreadable_git_record_keeps_an_independent_delivery_available(tmp_path, damaged):
    first, origin, base = make_repo(tmp_path, "first")
    second, peer, other = make_repo(tmp_path, "peer")
    selected = change(second, "selected [skip ci]")
    state, (held, good) = stage_ordered(
        tmp_path, [git_step(first, origin, base, change(first, "damaged [skip ci]"))],
        [git_step(second, peer, other, selected)],
    )
    record = state / "git-ready" / held / damaged
    raw = b"[" * 10000 + b"]" * 10000
    record.write_bytes(raw)

    refused, delivered = publish.publish_git(state, False, local_ci_only=True)
    assert refused["job"] == held and refused["blocker"] and not refused["steps"]
    assert record.read_bytes() == raw
    assert run(tmp_path / "first.git", "rev-parse", "main") == base
    assert delivered["job"] == good and delivered["steps"][0]["status"] == "published"
    assert run(tmp_path / "peer.git", "rev-parse", "main") == selected


@pytest.mark.parametrize("inspect", [False, True])
def test_conflicting_saved_push_blocks_without_contacting_origin(tmp_path, monkeypatch, inspect):
    source, origin, base = make_repo(tmp_path, "project")
    commit = change(source, "selected [skip ci]")
    state, job = stage(tmp_path, [git_step(source, origin, base, commit)])
    result, = publish.publish_git(state, False, local_ci_only=True)
    step, = result["steps"]
    ref = "refs/heads/review/check"
    step.update(source_ref=ref, advertised_tip_guard_sha256="1" * 64,
                push=f"To {origin}\n!\t{ref}:refs/heads/main\t[rejected]\nDone",
                started="2026-12-19T12:00:00Z", verified_utc="2026-12-19T12:00:01Z")
    receipt = state / "git-ready" / job / "published.json"
    saved = publish.json_bytes(result)
    receipt.write_bytes(saved)
    monkeypatch.setattr(publish, "git", lambda *a, **kw: pytest.fail("unexpected retry"))
    held, = publish.publish_git(state, inspect, local_ci_only=True)
    assert held["job"] == job and "transport" in held["blocker"] and not held["steps"]
    assert receipt.read_bytes() == saved


def test_publication_lock_replaced_during_acquisition_is_unavailable(tmp_path, monkeypatch):
    lock = tmp_path / "owner.lock"
    lock.touch()
    acquire = fcntl.flock

    def rotate(stream, operation):
        acquire(stream, operation)
        lock.rename(tmp_path / "prior.lock")
        lock.touch()

    monkeypatch.setattr(fcntl, "flock", rotate)
    assert publish.publish_git(tmp_path, False, lock) == [{"status": "publication_lock_unavailable"}]


def test_write_report_never_overwrites_an_existing_record(tmp_path):
    path = tmp_path / "published.json"
    publish.write_report(path, {"job": "original"})
    with pytest.raises(FileExistsError):
        publish.write_report(path, {"job": "another"})
    assert publish.read_json(path) == {"job": "original"}


@pytest.mark.parametrize("change_kind", ["intact", "missing_bundle", "wrong_bundle", "wrong_evidence", "aliased_bundle", "wrong_count"])
def test_repeated_staging_requires_the_actual_recovery_files(tmp_path, change_kind):
    source, origin, base = make_repo(tmp_path, "project")
    selected = change(source, "independent-branch")
    state, job = stage(tmp_path, [git_step(source, origin, base, selected)])
    directory = state / "git-ready" / job
    source.rename(tmp_path / "closed-checkout")
    payload = directory / "0.bundle"
    if change_kind == "intact":
        assert publish.stage_git(state, tmp_path / "plan.json") == job
        return
    if change_kind == "missing_bundle":
        payload.unlink()
    elif change_kind == "wrong_bundle":
        payload.write_bytes(b"truncated")
    elif change_kind == "wrong_evidence":
        (directory / "evidence").write_bytes(b"unrelated")
    elif change_kind == "aliased_bundle":
        payload.symlink_to(payload.rename(tmp_path / "external-copy"))
    else:
        pins = directory / "bundle-pins.json"
        pins.write_bytes(publish.json_bytes(publish.read_json(pins) * 2))
    with pytest.raises((publish.PublicationError, OSError)):
        publish.stage_git(state, tmp_path / "plan.json")
    assert run(tmp_path / "project.git", "rev-parse", "main") == base


@pytest.mark.parametrize("name", ["feature\u2028one", "first\u0085second", "same-as-tag"])
def test_inventory_preserves_branch_names(tmp_path, name):
    source, _, tip = make_repo(tmp_path, "project")
    run(source, "branch", name)
    if name == "same-as-tag":
        run(source, "tag", name)
    row, = publish.inventory(source)
    assert sorted(row["branches"]) == sorted([f"{tip} main", f"{tip} {name}"])


@pytest.mark.parametrize("name", ["review build", "working\ncopy", "draft\u2029experiment"])
def test_inventory_preserves_worktree_entries(tmp_path, name):
    source, _, tip = make_repo(tmp_path, "project")
    other = tmp_path / name
    run(source, "worktree", "add", "--detach", str(other), tip)
    row, = publish.inventory(source)
    assert [v for v in row["worktrees"] if v.startswith("worktree ")] == [
        f"worktree {source}", f"worktree {other}",
    ]
    assert row["worktrees"].count(f"HEAD {tip}") == 2


@pytest.mark.parametrize("kind", ["owner", "submodule", "unborn", "clean"])
def test_inventory_linked_worktree_reports_only_this_checkouts_edits(tmp_path, kind):
    root, _, tip = make_repo(tmp_path, "project")
    source = root
    if kind == "submodule":
        source, _, tip = make_repo(root, "child")
        run(root, "config", "-f", ".gitmodules", "submodule.child.path", "child")
    tree = root / "agent\ncheckout"
    run(source, "worktree", "add", "--detach", str(tree), tip)
    if kind == "unborn":
        run(tree, "switch", "--orphan", "new-work")
    if kind != "clean":
        (tree / "readme").write_text("pending bytes in index\n")
        run(tree, "add", "readme")
        (tree / "readme").write_text("local edit must stay private\n")
        (tree / "file\nwith spaces").write_text("private artifact\n")
    index = Path(run(tree, "rev-parse", "--absolute-git-dir")) / "index"
    original = index.read_bytes()
    (tmp_path / "state").mkdir()
    report = publish.save_inventory(tmp_path / "state", root)
    assert report["incomplete_stores"] == 0
    saved = Path(report["path"])
    assert b"local edit must stay private" not in saved.read_bytes()
    rows = publish.read_json(saved)
    row, = [r for r in rows if r["checkout"] == str(source)]
    assert "file\nwith spaces" not in "\n".join(row["local_status"])
    assert index.read_bytes() == original
    assert run(source, "rev-parse", "HEAD") == tip
    assert report["linked_checkouts"] == 1
    assert report["linked_with_changes"] == int(kind != "clean")
    assert report["linked_unavailable"] == 0
    status = row["linked_status"][str(tree)]
    if kind == "clean":
        assert status == []
    else:
        tracked, created = status
        assert tracked.startswith("1 AM " if kind == "unborn" else "1 MM ")
        assert tracked.endswith(" readme")
        assert created == "? file\nwith spaces"


@pytest.mark.parametrize("nested", [False, True])
@pytest.mark.parametrize("registration", ["complete", "sparse", "staged-only", "moved", "unreadable"])
def test_inventory_keeps_initialized_primary_gitlinks(tmp_path, registration, nested):
    root, _, _ = make_repo(tmp_path, "project")
    owner = root
    if nested:
        owner, _, _ = make_repo(root, "nested")
        run(root, "config", "-f", ".gitmodules", "submodule.nested.path", "nested")
    _, remote, _ = make_repo(tmp_path, "proofs")
    path = "deps/lean results"
    run(owner, "-c", "protocol.file.allow=always", "submodule", "add", "--name", "proofs", remote, path)
    child = owner / path
    run(child, "switch", "-c", "written-by-agent")
    tip = change(child, "retained-proof")
    (child / "draft").write_text("private trial proof\n")
    run(child, "add", "draft")
    modules = owner / ".gitmodules"
    if registration == "staged-only":
        run(owner, "update-index", "--force-remove", ".gitmodules")
        modules.unlink()
    else:
        run(owner, "commit", "-m", "register child")
        if registration == "sparse":
            run(owner, "update-index", "--skip-worktree", ".gitmodules")
            modules.unlink()
        elif registration == "moved":
            run(owner, "config", "-f", ".gitmodules", "submodule.proofs.path", "old-directory")
        elif registration == "unreadable":
            modules.write_text("[broken\n")
    indices = [Path(run(p, "rev-parse", "--absolute-git-dir")) / "index" for p in (root, owner, child)]
    before = [file.read_bytes() for file in indices]
    state = tmp_path / "state"
    state.mkdir()
    report = publish.save_inventory(state, root)
    rows = {r["checkout"]: r for r in publish.read_json(Path(report["path"]))}
    assert [file.read_bytes() for file in indices] == before
    assert b"private trial proof" not in Path(report["path"]).read_bytes()
    assert str(child) in rows
    assert f"{tip} written-by-agent" in rows[str(child)]["branches"]
    assert rows[str(child)]["local_status"] == ["A  draft"]
    assert report["repository_stores"] == 2 + nested
    assert report["incomplete_stores"] == int(registration != "complete")
    if registration != "complete":
        assert "submodules" in rows[str(owner)]["unavailable"]


def test_inventory_index_read_failure_preserves_registered_children(tmp_path, monkeypatch):
    root, _, _ = make_repo(tmp_path, "project")
    child, _, _ = make_repo(root, "proofs")
    run(root, "config", "-f", ".gitmodules", "submodule.proofs.path", "proofs")
    real_git = publish.git

    def fail_index(path, *args, **kwargs):
        if path == root and "ls-files" in args and "--stage" in args:
            raise publish.PublicationError("index unavailable")
        return real_git(path, *args, **kwargs)

    monkeypatch.setattr(publish, "git", fail_index)
    owner, nested = publish.inventory(root)
    assert owner["unavailable"] == ["submodules"]
    assert nested["checkout"] == str(child)
    assert "unavailable" not in nested


@pytest.mark.parametrize("state", ["independent", "empty", "redirected", "broken"])
def test_inventory_bounds_primary_index_discovery(tmp_path, monkeypatch, state):
    root, _, _ = make_repo(tmp_path, "project")
    other, _, tip = make_repo(tmp_path, "external")
    unrelated, _, _ = make_repo(root, "unrelated")
    child = root / "local\narchive"
    run(root, "update-index", "--add", "--cacheinfo", "160000", tip, child.name)
    if state == "independent":
        run(root, "clone", str(other), child.name)
        run(child, "branch", "recovered")
    elif state == "redirected":
        child.symlink_to(other, target_is_directory=True)
    else:
        child.mkdir()
        if state == "broken":
            (child / ".git").write_text("gitdir: ../missing\n")
    real_git = publish.git

    def in_scope(path, *args, **kwargs):
        assert path.resolve() not in (other, unrelated)
        return real_git(path, *args, **kwargs)

    monkeypatch.setattr(publish, "git", in_scope)
    rows = publish.inventory(root)
    assert rows[0]["unavailable"] == ["submodules"]
    if state == "independent":
        assert [row["checkout"] for row in rows] == [str(root), str(child)]
        assert f"{tip} recovered" in rows[1]["branches"]
    else:
        assert len(rows) == 1
    if state == "broken":
        assert rows[0]["unreadable_submodules"] == [child.name]


@pytest.mark.parametrize("checkout", ["primary", "nested", "linked", "linked-nested"])
@pytest.mark.parametrize("removed", [True, False])
def test_inventory_keeps_checkout_during_staged_submodule_removal(tmp_path, checkout, removed):
    if checkout.startswith("linked"):
        root, _, owner, child = linked_submodule(tmp_path, nested=checkout == "linked-nested")
    else:
        root, _, _ = make_repo(tmp_path, "project")
        owner = root
        if checkout == "nested":
            owner, _, _ = make_repo(root, "nested")
            run(root, "config", "-f", ".gitmodules", "submodule.nested.path", "nested")
        _, remote, _ = make_repo(tmp_path, "proofs")
        run(owner, "-c", "protocol.file.allow=always", "submodule", "add",
            "--name", "proofs", remote, "deps/lean cache")
        child = owner / "deps/lean cache"
    path = str(child.relative_to(owner))
    modules = owner / ".gitmodules"
    # Keep another registration so the file itself is present at both revisions.
    run(owner, "config", "-f", str(modules), "submodule.peer.path", "other")
    run(owner, "add", ".gitmodules")
    run(owner, "commit", "-m", "record submodules")
    run(child, "switch", "-c", "agent-work")
    tip = change(child, "saved-lemma")
    (child / "new.lean").write_text("private lemma in progress\n")
    if removed:
        run(owner, "rm", "--cached", "--", path)
        run(owner, "config", "-f", str(modules), "--remove-section", "submodule.proofs")
        run(owner, "add", ".gitmodules")
    run(owner, "config", "diff.ignoreSubmodules", "all")
    indices = [Path(run(p, "rev-parse", "--absolute-git-dir")) / "index" for p in (owner, child)]
    original = [p.read_bytes() for p in indices]
    (tmp_path / "records").mkdir()
    report = publish.save_inventory(tmp_path / "records", root)
    rows = {r["checkout"]: r for r in publish.read_json(Path(report["path"]))}
    assert [p.read_bytes() for p in indices] == original
    assert str(child) in rows
    assert f"{tip} agent-work" in rows[str(child)]["branches"]
    assert rows[str(child)]["local_status"] == ["?? new.lean"]
    assert b"private lemma in progress" not in Path(report["path"]).read_bytes()


@pytest.mark.parametrize("checkout", ["primary", "nested", "linked"])
def test_inventory_keeps_untracked_files_when_user_hides_them(tmp_path, checkout):
    root, _, tip = make_repo(tmp_path, "project")
    source = root
    if checkout == "nested":
        source, _, _ = make_repo(root, "nested")
        run(root, "config", "-f", ".gitmodules", "submodule.nested.path", "nested")
    elif checkout == "linked":
        source = root / "linked"
        run(root, "worktree", "add", "--detach", str(source), tip)
    run(source, "config", "status.showUntrackedFiles", "no")
    (source / "draft.lean").write_text("unsaved proof\n")
    (source / ".gitignore").write_text("scratch\n")
    (source / "scratch").write_text("ignored bytes\n")
    assert run(source, "status", "--porcelain") == ""
    rows = publish.inventory(root)
    if checkout == "linked":
        assert rows[0]["linked_status"][str(source)] == ["? .gitignore", "? draft.lean"]
    else:
        row, = (r for r in rows if r["checkout"] == str(source))
        assert row["local_status"] == ["?? .gitignore", "?? draft.lean"]
    assert run(source, "status", "--porcelain") == ""


@pytest.mark.parametrize("mode", ["changed-type", "removed", "ordinary", "moved", "symlink", "replaced-by-file"])
def test_inventory_only_recovers_existing_retired_gitlinks(tmp_path, mode, monkeypatch):
    root, _, _ = make_repo(tmp_path, "project")
    other, _, tip = make_repo(tmp_path, "other")
    name = "old path\nwith a\ttab"
    child = root / name
    run(root, "update-index", "--add", "--cacheinfo",
        "100644" if mode == "ordinary" else "160000",
        run(root, "rev-parse", "HEAD:readme") if mode == "ordinary" else tip, name)
    run(root, "commit", "-m", "old path")
    run(root, "update-index", "--force-remove", "--", name)
    if mode in ("changed-type", "replaced-by-file"):
        run(root, "update-index", "--add", "--cacheinfo", "100644", run(root, "rev-parse", "HEAD:readme"), name)
    if mode == "moved":
        run(root, "update-index", "--add", "--cacheinfo", "160000", tip, "new")
    if mode == "replaced-by-file":
        child.write_text("replacement\n")
    elif mode == "symlink":
        child.symlink_to(other, target_is_directory=True)
    elif mode != "removed":
        run(root, "clone", str(other), name)
    allowed = mode in ("changed-type", "moved")
    original_git = publish.git

    def checked(repo, *args, **kw):
        assert repo == root or (allowed and repo == child)
        return original_git(repo, *args, **kw)

    monkeypatch.setattr(publish, "git", checked)
    rows = publish.inventory(root)
    assert {row["checkout"] for row in rows} == ({str(root), str(child)} if allowed else {str(root)})
    if not allowed:
        assert "unavailable" not in rows[0]


@pytest.mark.parametrize("linked", [False, True])
@pytest.mark.parametrize("failure", ["unreadable", "incomplete"])
def test_inventory_retains_index_on_deleted_link_read_failure(tmp_path, linked, failure, monkeypatch):
    if linked:
        root, _, owner, child = linked_submodule(tmp_path)
    else:
        root, _, _ = make_repo(tmp_path, "primary")
        owner = root
        _, remote, _ = make_repo(tmp_path, "proofs")
        run(owner, "-c", "protocol.file.allow=always", "submodule", "add", remote, "proofs")
        child = root / "proofs"
    original_git = publish.git

    def broken(repo, *args, **kw):
        if repo == owner and "--cached" in args and "diff" in args:
            if failure == "incomplete":
                return ":160000 000000 1234567 0000000 D\0"
            raise publish.PublicationError("unavailable")
        return original_git(repo, *args, **kw)

    monkeypatch.setattr(publish, "git", broken)
    rows = publish.inventory(root)
    assert {row["checkout"] for row in rows} == {str(root), str(child)}
    assert rows[0]["unavailable"] == ["submodules"]
    assert rows[0]["branches"] and rows[0]["worktrees"]
    if linked:
        assert rows[0]["linked_status"][str(owner)] is not None


def linked_submodule(tmp_path, *, nested=False):
    root, _, tip = make_repo(tmp_path, "project")
    source = root
    if nested:
        source, _, tip = make_repo(root, "child")
        run(root, "config", "-f", ".gitmodules", "submodule.child.path", "child")
    _, remote, _ = make_repo(tmp_path, "proofs")
    tree = root / "agent\ncheckout"
    run(source, "worktree", "add", "-b", "review", str(tree), tip)
    run(tree, "-c", "protocol.file.allow=always", "submodule", "add",
        "--name", "proofs", remote, "deps/lean cache")
    return root, source, tree, tree / "deps/lean cache"


@pytest.mark.parametrize("nested", [False, True])
@pytest.mark.parametrize("state", ["staged", "committed", "sparse-registration"])
def test_inventory_includes_submodule_initialized_only_in_linked_checkout(tmp_path, nested, state):
    root, source, tree, child = linked_submodule(tmp_path, nested=nested)
    run(child, "switch", "-c", "proofs")
    tip = change(child, "local-proof")
    run(tree, "add", "deps/lean cache")
    if state != "staged":
        run(tree, "commit", "-m", "pin the local proof in this worktree")
    if state == "sparse-registration":
        run(tree, "update-index", "--skip-worktree", ".gitmodules")
        (tree / ".gitmodules").unlink()
    (child / "draft").write_text("agent proof content stays local\n")
    (child / "readme").write_text("unstaged")
    run(child, "add", "draft")
    assert not (source / "deps").exists()
    indices = [Path(run(p, "rev-parse", "--absolute-git-dir")) / "index" for p in (source, tree, child)]
    original = [p.read_bytes() for p in indices]
    (tmp_path / "receipts").mkdir()
    report = publish.save_inventory(tmp_path / "receipts", root)
    rows = {r["checkout"]: r for r in publish.read_json(Path(report["path"]))}
    assert [p.read_bytes() for p in indices] == original
    assert b"agent proof content stays local" not in Path(report["path"]).read_bytes()
    assert str(tree) in rows[str(source)]["linked_status"]
    assert report["incomplete_stores"] == 0
    assert str(child) in rows
    assert f"{tip} proofs" in rows[str(child)]["branches"]
    assert set(rows[str(child)]["local_status"]) == {"A  draft", " M readme"}
    assert report["repository_stores"] == 2 + nested


@pytest.mark.parametrize("kind", ["not-initialized", "outside", "unrelated"])
def test_inventory_only_visits_initialized_linked_submodules_in_scope(tmp_path, monkeypatch, kind):
    root, _, tree, child = linked_submodule(tmp_path)
    other, _, _ = make_repo(tmp_path, "unrelated")
    if kind == "not-initialized":
        run(tree, "submodule", "deinit", "-f", "--", "deps/lean cache")
    elif kind == "outside":
        child.rename(tmp_path / "old")
        child.symlink_to(other, target_is_directory=True)
    else:
        other, _, _ = make_repo(tree, "unrelated")
    git = publish.git

    def bounded(repo, *args, **kwargs):
        assert repo != other
        return git(repo, *args, **kwargs)

    monkeypatch.setattr(publish, "git", bounded)
    rows = publish.inventory(root)
    assert {r["checkout"] for r in rows} == ({str(root), str(child)} if kind == "unrelated" else {str(root)})
    assert "unavailable" not in rows[0]


def test_inventory_distinguishes_separate_submodule_stores_at_the_same_gitlink(tmp_path):
    root, _, tree, child = linked_submodule(tmp_path)
    run(tree, "commit", "-m", "share a starting point")
    run(root, "merge", "--ff-only", "review")
    run(root, "-c", "protocol.file.allow=always", "submodule", "update", "--init")
    primary = root / "deps/lean cache"
    assert run(primary, "rev-parse", "HEAD") == run(child, "rev-parse", "HEAD")
    run(child, "branch", "independent-branch")
    (primary / "primary-edit").write_text("primary")
    (child / "linked-edit").write_text("linked")
    rows = {r["checkout"]: r for r in publish.inventory(root)}
    assert set(rows) == {str(root), str(primary), str(child)}
    assert rows[str(primary)]["local_status"] == ["?? primary-edit"]
    assert rows[str(child)]["local_status"] == ["?? linked-edit"]
    assert any(b.endswith(" independent-branch") for b in rows[str(child)]["branches"])
    assert not any(b.endswith(" independent-branch") for b in rows[str(primary)]["branches"])


@pytest.mark.parametrize("change", ["index-read", "head-changed", "pruned"])
def test_inventory_does_not_descend_from_an_unconfirmed_linked_checkout(tmp_path, monkeypatch, change):
    root, _, tree, child = linked_submodule(tmp_path)
    run(tree, "commit", "-m", "attach dependency")
    git = publish.git
    visited = []

    def inspect(repo, *args, **kwargs):
        if repo == child:
            visited.append(repo)
        if repo == tree and change == "index-read" and "ls-files" in args:
            raise publish.PublicationError("linked index unavailable")
        output = git(repo, *args, **kwargs)
        if repo == tree and "status" in args:
            if change == "head-changed":
                run(tree, "switch", "-c", "other")
            elif change == "pruned":
                tree.rename(tmp_path / "removed")
        return output

    monkeypatch.setattr(publish, "git", inspect)
    rows = publish.inventory(root)
    assert not visited and len(rows) == 1
    assert rows[0]["linked_status"][str(tree)] is None
    assert "linked_status" in rows[0]["unavailable"]


def test_inventory_keeps_primary_submodule_when_linked_checkout_shares_its_store(tmp_path):
    root, _, tip = make_repo(tmp_path, "project")
    primary, _, child_tip = make_repo(root, "child")
    run(root, "config", "-f", ".gitmodules", "submodule.child.path", "child")
    tree = root / "agent"
    run(root, "worktree", "add", "--detach", str(tree), tip)
    linked_child = tree / "child"
    run(primary, "worktree", "add", "--detach", str(linked_child), child_tip)
    run(tree, "update-index", "--add", "--cacheinfo", f"160000,{child_tip},child")
    (primary / "draft-one").write_text("primary")
    (linked_child / "draft-two").write_text("linked")

    rows = {r["checkout"]: r for r in publish.inventory(root)}
    assert set(rows) == {str(root), str(primary)}
    assert rows[str(primary)]["local_status"] == ["?? draft-one"]
    assert rows[str(primary)]["linked_status"] == {str(linked_child): ["? draft-two"]}
    assert "unavailable" not in rows[str(primary)]


def test_inventory_unreadable_linked_child_keeps_its_sibling(tmp_path, monkeypatch):
    root, _, tree, child = linked_submodule(tmp_path)
    peer, _, tip = make_repo(tree, "other")
    run(tree, "update-index", "--add", "--cacheinfo", f"160000,{tip},other")
    git = publish.git

    def unreadable(repo, *args, **kwargs):
        if repo == child:
            raise publish.PublicationError("cannot read child")
        return git(repo, *args, **kwargs)

    monkeypatch.setattr(publish, "git", unreadable)
    rows = {r["checkout"]: r for r in publish.inventory(root)}
    assert set(rows) == {str(root), str(peer)}
    assert rows[str(root)]["unavailable"] == ["submodules"]
    assert rows[str(root)]["unreadable_submodules"] == [str(child.relative_to(root))]
    assert "unavailable" not in rows[str(peer)]


@pytest.mark.parametrize("fault", ["broken-index", "foreign", "moved", "new-head", "different-branch"])
def test_inventory_linked_worktree_failure_keeps_other_observations(tmp_path, monkeypatch, fault):
    root, _, tip = make_repo(tmp_path, "project")
    tree, peer = root / "agent", root / "other"
    for link in (tree, peer):
        run(root, "worktree", "add", "--detach", str(link), tip)
    (peer / "draft").write_text("keep this local")
    if fault == "broken-index":
        (Path(run(tree, "rev-parse", "--absolute-git-dir")) / "index").write_bytes(b"broken")
    if fault in {"foreign", "moved"}:
        original = tree.rename(tmp_path / "original")
        if fault == "foreign":
            make_repo(root, tree.name)
        else:
            tree.symlink_to(original, target_is_directory=True)
    git = publish.git
    observed = []

    def concurrent(repo, *args, **kwargs):
        result = git(repo, *args, **kwargs)
        if repo == tree and "status" in args:
            observed.append(repo)
            if fault == "new-head":
                change(tree, "later")
            if fault == "different-branch":
                run(tree, "switch", "-c", "peer")
        return result

    monkeypatch.setattr(publish, "git", concurrent)
    (tmp_path / "state").mkdir()
    report = publish.save_inventory(tmp_path / "state", root)
    row, = publish.read_json(Path(report["path"]))
    assert row["branches"] == [f"{tip} main"]
    assert f"worktree {peer}" in row["worktrees"]
    if fault in {"moved", "foreign"}:
        assert not observed
    assert report["incomplete_stores"] == 1
    if fault in {"new-head", "different-branch"}:
        expected = row["worktrees"].copy()
        index = expected.index(f"worktree {tree}")
        if fault == "different-branch":
            expected[index + 2] = "branch refs/heads/peer"
            assert row["closing_branches"] == [f"{tip} main", f"{tip} peer"]
            assert row["unavailable"] == ["worktrees", "linked_status", "branches"]
        else:
            expected[index + 1] = "HEAD " + run(tree, "rev-parse", "HEAD")
            assert "closing_branches" not in row
            assert row["unavailable"] == ["worktrees", "linked_status"]
        assert row["closing_worktrees"] == expected
    else:
        assert row["unavailable"] == ["linked_status"]
    assert row["linked_status"] == {str(tree): None, str(peer): ["? draft"]}
    assert report["linked_checkouts"] == 2
    assert report["linked_with_changes"] == report["linked_unavailable"] == 1


@pytest.mark.parametrize("when", ["before", "after", "other-repository"])
def test_inventory_linked_worktree_rechecks_the_per_checkout_index(tmp_path, monkeypatch, when):
    root, _, tip = make_repo(tmp_path, "project")
    tree, peer = root / "agent", root / "other"
    for link in (tree, peer):
        run(root, "worktree", "add", "--detach", str(link), tip)
    (peer / "draft").write_text("belongs to another index")
    run(peer, "add", "draft")
    git = publish.git
    visited = []

    def redirect():
        (tree / ".git").write_bytes((peer / ".git").read_bytes())

    def change_registration(repo, *args, **kwargs):
        output = git(repo, *args, **kwargs)
        if repo == tree and "status" in args:
            visited.append(repo)
            if when == "after":
                redirect()
            if when == "other-repository":
                tree.rename(tmp_path / "previous")
                make_repo(root, tree.name)
        return output

    if when == "before":
        redirect()
    monkeypatch.setattr(publish, "git", change_registration)
    row, = publish.inventory(root)
    assert row["linked_status"][str(peer)][0].endswith(" draft")
    assert row["linked_status"][str(tree)] is None
    assert row["unavailable"] == ["linked_status"]
    assert visited == ([] if when == "before" else [tree])


@pytest.mark.parametrize("kind", ["outside", "prunable", "no-owned-origin", "nested-project"])
def test_inventory_linked_worktree_stays_in_the_configured_projects(tmp_path, monkeypatch, kind):
    root, _, tip = make_repo(tmp_path, "project")
    source = root
    if kind == "nested-project":
        for name in ["child", "grandchild"]:
            run(source, "config", "-f", ".gitmodules", f"submodule.{name}.path", name)
            source, _, tip = make_repo(source, name)
    tree = (tmp_path if kind == "outside" else root) / "agent"
    run(source, "worktree", "add", "--detach", str(tree), tip)
    if kind == "prunable":
        tree.rename(tmp_path / "decommissioned")
    if kind == "no-owned-origin":
        run(source, "remote", "remove", "origin")
    git = publish.git

    def bounded(repo, *args, **kwargs):
        assert repo != tree
        return git(repo, *args, **kwargs)

    monkeypatch.setattr(publish, "git", bounded)
    row, = [r for r in publish.inventory(root) if r["checkout"] == str(source)]
    assert f"worktree {tree}" in row["worktrees"]
    assert not row.get("linked_status") and "unavailable" not in row


@pytest.mark.parametrize("setting", [True, False, "true"])
def test_scheduled_inventory_reads_only_enabled_registered_tmp_worktrees(tmp_path, monkeypatch, setting):
    import sys

    root, _, tip = make_repo(tmp_path, "project")
    state = tmp_path / "state"
    config = tmp_path / "config.json"
    publish.write_report(config, {"workspace": str(root), "hub_state": str(tmp_path / "hub"),
        "hub_publisher": str(tmp_path / "unused-uploader.py"), "hub_publisher_sha256": "0" * 64,
        "include_registered_tmp_worktrees": setting})
    monkeypatch.setattr(publish, "_configured_hub_queue", lambda *args: [])
    monkeypatch.setattr(sys, "argv", ["publish.py", "--config", str(config), "--state", str(state), "run", "--inspect"])
    with TemporaryDirectory(dir="/tmp", prefix="legalir-periodic-worktree-fixture-") as temp:
        fixture = Path(temp)
        live, stale = fixture / "live", fixture / "stale"
        for tree in (live, stale):
            run(root, "worktree", "add", "--detach", str(tree), tip)
        stale.rename(fixture / "retired")
        unrelated, _, _ = make_repo(fixture, "unrelated")
        source_child, _, child_tip = make_repo(fixture, "nested-project")
        child = source_child.rename(live / "nested-draft")
        run(live, "update-index", "--add", "--cacheinfo", f"160000,{child_tip},nested-draft")
        (live / "draft").write_text("private checkpoint bytes that must stay local\n")
        index = Path(run(live, "rev-parse", "--absolute-git-dir")) / "index"
        original = index.read_bytes()
        git = publish.git

        def bounded(repo, *args, **kwargs):
            assert repo not in (unrelated, stale, child)
            if repo == live:
                assert setting is True
            return git(repo, *args, **kwargs)

        monkeypatch.setattr(publish, "git", bounded)
        old_umask = os.umask(0o077)
        try:
            publish.main()
        finally:
            os.umask(old_umask)
        report_file, = (state / "runs").glob("*.json")
        report = publish.read_json(report_file)["git_inventory"]
        if setting == "true":
            assert report == {"blocker": "include_registered_tmp_worktrees must be a boolean"}
            return
        snapshot = Path(report["path"])
        row, = publish.read_json(snapshot)
        assert row["checkout"] == str(root)
        assert set(f"worktree {tree}" for tree in (live, stale)) <= set(row["worktrees"])
        assert any(entry.startswith("prunable ") for entry in row["worktrees"])
        assert index.read_bytes() == original
        assert b"private checkpoint bytes that must stay local" not in snapshot.read_bytes()
        assert report["linked_checkouts"] == report["linked_with_changes"] == int(setting)
        assert report["linked_unavailable"] == 0
        if setting:
            assert set(row["linked_status"]) == {str(live)}
            gitlink, untracked = row["linked_status"][str(live)]
            assert gitlink.startswith("1 A") and gitlink.endswith(" nested-draft")
            assert untracked == "? draft"
        else:
            assert "linked_status" not in row


@pytest.mark.parametrize("fault", ["redirected-index", "advanced-head", "unknown-origin", "foreign-user"])
def test_registered_tmp_status_requires_current_owned_worktree(tmp_path, monkeypatch, fault):
    root, _, tip = make_repo(tmp_path, "project")
    with TemporaryDirectory(dir="/tmp", prefix="legalir-periodic-worktree-fixture-") as temp:
        tree, peer = Path(temp) / "agent", Path(temp) / "other"
        for path in (tree, peer):
            run(root, "worktree", "add", "--detach", str(path), tip)
        (peer / "draft").write_text("other checkout's private data")
        if fault == "redirected-index":
            (tree / ".git").write_bytes((peer / ".git").read_bytes())
        if fault == "unknown-origin":
            run(root, "remote", "remove", "origin")
        if fault == "foreign-user":
            other_uid = os.getuid() + 1
            monkeypatch.setattr(os, "getuid", lambda: other_uid)
        git = publish.git
        status_reads = []

        def changed(repo, *args, **kwargs):
            result = git(repo, *args, **kwargs)
            if repo == tree and "status" in args:
                status_reads.append(repo)
                if fault == "advanced-head":
                    change(tree, "new-tip")
            return result

        monkeypatch.setattr(publish, "git", changed)
        row, = publish.inventory(root, include_registered_tmp_worktrees=True)
        if fault == "unknown-origin":
            assert "linked_status" not in row and "unavailable" not in row
        elif fault == "foreign-user":
            assert row["linked_status"] == {str(tree): None, str(peer): None}
            assert row["unavailable"] == ["linked_status"]
        else:
            assert row["linked_status"] == {str(tree): None, str(peer): ["? draft"]}
            if fault == "advanced-head":
                expected = row["worktrees"].copy()
                expected[expected.index(f"worktree {tree}") + 1] = "HEAD " + run(tree, "rev-parse", "HEAD")
                assert row["closing_worktrees"] == expected
                assert row["unavailable"] == ["worktrees", "linked_status"]
            else:
                assert row["unavailable"] == ["linked_status"]
        assert status_reads == ([tree] if fault == "advanced-head" else [])


@pytest.mark.parametrize("name", ["review build", " copy", "second\ncopy", "child\u2028one", "last\n"])
def test_inventory_preserves_child_paths(tmp_path, name):
    source, _, _ = make_repo(tmp_path, "project")
    child, _, tip = make_repo(source, name)
    run(source, "config", "-f", ".gitmodules", "submodule.example.path", name)
    rows = publish.inventory(source)
    assert [r["checkout"] for r in rows] == [str(source), str(child)]
    assert rows[1]["branches"] == [f"{tip} main"]


@pytest.mark.parametrize("operation", ["status", "worktree", "for-each-ref"])
def test_inventory_keeps_other_observations_if_one_read_fails(tmp_path, monkeypatch, operation):
    source, _, tip = make_repo(tmp_path, "project")
    child, _, _ = make_repo(source, "child")
    run(source, "config", "-f", ".gitmodules", "submodule.example.path", "child")
    field = {"status": "local_status", "worktree": "worktrees", "for-each-ref": "branches"}[operation]
    original = publish.git

    def fail_one_read(repo, *args, **kwargs):
        if repo == source and args[0] == operation:
            raise publish.PublicationError("fixture read failed")
        return original(repo, *args, **kwargs)

    monkeypatch.setattr(publish, "git", fail_one_read)
    (tmp_path / "receipts").mkdir()
    snapshot = publish.save_inventory(tmp_path / "receipts", source)
    assert snapshot["repository_stores"] == 2
    root, nested = publish.read_json(Path(snapshot["path"]))
    assert root["checkout"] == str(source) and nested["checkout"] == str(child)
    assert snapshot["incomplete_stores"] == 1 and root["unavailable"] == [field]
    assert root[field] is None and "unavailable" not in nested
    if field != "branches":
        assert root["branches"] == [f"{tip} main"]
    if field != "worktrees":
        assert f"HEAD {tip}" in root["worktrees"]


def test_inventory_reports_a_partial_submodule_inventory(tmp_path):
    source, _, tip = make_repo(tmp_path, "project")
    (source / ".gitmodules").write_text("[submodule missing-close\n")
    (tmp_path / "receipts").mkdir()
    nested = publish.save_inventory(tmp_path / "receipts", source)
    row, = publish.read_json(Path(nested["path"]))
    assert row["branches"] == [f"{tip} main"]
    assert row["unavailable"] == ["submodules"] and nested["incomplete_stores"] == 1


def test_inventory_keeps_other_children_after_unresolvable_path(tmp_path):
    source, _, _ = make_repo(tmp_path, "project")
    (source / "cycle").symlink_to("cycle")
    child, _, _ = make_repo(source, "valid")
    run(source, "config", "-f", ".gitmodules", "submodule.first.path", "cycle/link")
    run(source, "config", "-f", ".gitmodules", "submodule.second.path", "valid")
    root, nested = publish.inventory(source)
    assert root["unavailable"] == ["submodules"]
    assert nested["checkout"] == str(child) and "unavailable" not in nested


def test_inventory_skips_uninitialized_child_and_external_checkout(tmp_path):
    source, _, _ = make_repo(tmp_path, "project")
    (source / "empty").mkdir()
    other, _, _ = make_repo(tmp_path, "other")
    run(source, "config", "-f", ".gitmodules", "submodule.empty.path", "empty")
    run(source, "config", "-f", ".gitmodules", "submodule.external.path", str(other))
    (tmp_path / "receipts").mkdir()
    report = publish.save_inventory(tmp_path / "receipts", source)
    row, = publish.read_json(Path(report["path"]))
    assert row["checkout"] == str(source)
    assert "unavailable" not in row


@pytest.mark.parametrize("kind", ["missing", "subdirectory", "broken"])
def test_inventory_recovery_requires_the_configured_git_root(tmp_path, kind):
    source, _, _ = make_repo(tmp_path, "workspace")
    path = tmp_path / "gone"
    if kind == "subdirectory":
        path = source / "nested"
        path.mkdir()
    if kind == "broken":
        path = tmp_path / "detached"
        path.mkdir()
        (path / ".git").write_text("gitdir: ../gone\n")
    state = tmp_path / "state"
    state.mkdir()
    with pytest.raises(publish.PublicationError, match="workspace"):
        publish.save_inventory(state, path)
    assert not list(state.rglob("*.json"))


@pytest.mark.parametrize("problem", ["gitfile", "head", "common", "missing-marker"])
def test_inventory_recovery_keeps_healthy_siblings(tmp_path, monkeypatch, problem):
    root, _, base = make_repo(tmp_path, "project")
    other, _, tip = make_repo(root, "other")
    child = root / "interrupted"
    child.mkdir()
    for name in ("other", "interrupted"):
        run(root, "config", "-f", ".gitmodules", f"submodule.{name}.path", name)
    if problem == "gitfile":
        (child / ".git").write_text("gitdir: ../removed-storage\n")
    if problem == "head":
        run(child, "init", "--initial-branch=main")
        (child / ".git" / "HEAD").write_bytes(b"")
    if problem == "common":
        run(child, "init", "--initial-branch=main")
        git = publish.git

        def unreadable(repo, *args, **kwargs):
            if repo == child and "--git-common-dir" in args:
                raise publish.PublicationError("fixture cannot read the common directory")
            return git(repo, *args, **kwargs)

        monkeypatch.setattr(publish, "git", unreadable)
    state = tmp_path / "state"
    state.mkdir()
    report = publish.save_inventory(state, root)
    rows = {v["checkout"]: v for v in publish.read_json(Path(report["path"]))}
    assert rows[str(root)]["branches"] == [f"{base} main"]
    assert rows[str(other)]["branches"] == [f"{tip} main"]
    assert report["repository_stores"] == 2
    if problem == "missing-marker":
        assert report["incomplete_stores"] == 0
    else:
        assert report["incomplete_stores"] == 1
        assert "submodules" in rows[str(root)]["unavailable"]
        assert rows[str(root)]["unreadable_submodules"] == ["interrupted"]


@pytest.mark.parametrize("problem", ["deleted", "staged", "sparse"])
def test_inventory_recovery_reports_a_missing_tracked_registration(tmp_path, problem):
    source, _, _ = make_repo(tmp_path, "project")
    run(source, "config", "-f", ".gitmodules", "submodule.example.path", "child")
    run(source, "add", ".gitmodules")
    run(source, "commit", "-m", "register child")
    if problem == "sparse":
        run(source, "update-index", "--skip-worktree", ".gitmodules")
    (source / ".gitmodules").unlink()
    if problem == "staged":
        run(source, "add", "-u")
    row, = publish.inventory(source)
    assert row["branches"] == [f"{run(source, 'rev-parse', 'HEAD')} main"]
    assert row["unavailable"] == ["submodules"]
    assert not (source / ".gitmodules").exists()


def test_inventory_recovery_keeps_similarly_named_files_separate(tmp_path):
    source, _, _ = make_repo(tmp_path, "project")
    tip = change(source, ".gitmodules.example")
    run(source, "rm", ".gitmodules.example")
    row, = publish.inventory(source)
    assert row["branches"] == [f"{tip} main"]
    assert "unavailable" not in row


@pytest.mark.parametrize("problem", ["directory", "dangling-link", "absent"])
def test_inventory_recovery_distinguishes_absent_and_unreadable_registration(tmp_path, problem):
    source, _, tip = make_repo(tmp_path, "project")
    modules = source / ".gitmodules"
    if problem == "directory":
        modules.mkdir()
    if problem == "dangling-link":
        modules.symlink_to("missing")
    row, = publish.inventory(source)
    assert row["branches"] == [f"{tip} main"]
    if problem == "absent":
        assert "unavailable" not in row
    else:
        assert "submodules" in row["unavailable"]


def test_inventory_preserves_refs_with_unreadable_index(tmp_path):
    source, _, tip = make_repo(tmp_path, "project")
    before = run(source, "rev-parse", "HEAD")
    index = source / ".git/index"
    index.write_bytes(b"incomplete fixture index")
    row, = publish.inventory(source)
    # Neither status nor the staged submodule list can be read.
    assert row["unavailable"] == ["local_status", "submodules"]
    assert row["local_status"] is None and row["branches"] == [f"{tip} main"]
    assert f"HEAD {tip}" in row["worktrees"]
    assert run(source, "rev-parse", "HEAD") == before
    assert index.read_bytes() == b"incomplete fixture index"


@pytest.mark.parametrize("fault", ["unchanged", "truncated", "aliased"])
def test_inventory_never_claims_a_missing_or_changed_snapshot(tmp_path, fault):
    source, _, _ = make_repo(tmp_path, "project")
    state = tmp_path / "state"
    state.mkdir()
    first = publish.save_inventory(state, source)
    assert first["worktree_entries"] == first["branch_refs"] == 1
    snapshot = Path(first["path"])
    if fault == "unchanged":
        assert publish.save_inventory(state, source) == first
        return
    if fault == "truncated":
        snapshot.write_text("[]")
    else:
        snapshot.symlink_to(snapshot.rename(tmp_path / "outside.json"))
    prior = snapshot.read_bytes()
    with pytest.raises((publish.PublicationError, OSError)):
        publish.save_inventory(state, source)
    assert snapshot.read_bytes() == prior


def test_missing_second_bundle_blocks_delivery_before_the_first_push(tmp_path):
    first, origin_a, base_a = make_repo(tmp_path, "first")
    second, origin_b, base_b = make_repo(tmp_path, "second")
    state, job = stage(tmp_path, [
        git_step(first, origin_a, base_a, change(first, "change-a")),
        git_step(second, origin_b, base_b, change(second, "change-b")),
    ])
    (state / "git-ready" / job / "1.bundle").unlink()
    blocked, = publish.publish_git(state, False)
    assert blocked["blocker"] and not blocked["steps"]
    assert run(tmp_path / "first.git", "rev-parse", "main") == base_a
    assert run(tmp_path / "second.git", "rev-parse", "main") == base_b


@pytest.mark.parametrize("change", [
    None,
    ("role", "Hallucinate"),
    ("normal_fast_forward", False),
    ("normal_fast_forward", 1),
    ("returncode", 1),
    ("returncode", False),
    ("status", "pending"),
    ("before", "3" * 40),
    ("after", "a" * 40),
    ("origin", "https://github.com/endomorphosis/lift_coding.git"),
    ("extra", "unrecognized"),
])
def test_saved_publication_roles_match_exact_successful_fast_forwards(tmp_path, change):
    steps, records = [], []
    for index, (repo, role) in enumerate([
        ("ipfs_datasets_py", "Datasets"), ("hallucinate_app", "Hallucinate"),
        ("lift_coding", "Workspace"),
    ]):
        origin = "https://github.com/endomorphosis/" + repo + ".git"
        base, tip = str(index + 1) * 40, str(index + 4) * 40
        steps.append(git_step(tmp_path, origin, base, tip))
        records.append(dict(origin=origin, role=role, before=base, after=tip, status="published",
                            returncode=0, normal_fast_forward=True))
    plan = {"steps": steps}
    job = tmp_path / ("1" * 64)
    saved = {"job": job.name, "steps": records}
    if change is None:
        publish.verify_published(job, plan, saved)
        return
    records[0][change[0]] = change[1]
    with pytest.raises(publish.PublicationError):
        publish.verify_published(job, plan, saved)


def test_unknown_publication_role_cannot_close_a_different_origin(tmp_path):
    base, tip = "1" * 40, "2" * 40
    origin = "https://github.com/endomorphosis/other.git"
    job = tmp_path / ("3" * 64)
    plan = {"steps": [git_step(tmp_path, origin, base, tip)]}
    row = dict(origin=origin, before=base, after=tip, status="published", role="Workspace",
               returncode=0, normal_fast_forward=True)
    with pytest.raises(publish.PublicationError):
        publish.verify_published(job, plan, {"job": job.name, "steps": [row]})


@pytest.mark.parametrize("phase", ["steady", "transport", "after", "recovery"])
@pytest.mark.parametrize("child_in_plan", [False, True])
def test_parent_rechecks_child_publication(tmp_path, monkeypatch, phase, child_in_plan):
    child, child_origin, start = make_repo(tmp_path, "child")
    parent, parent_origin, parent_base = make_repo(tmp_path, "parent")
    selected = change(child, "selected")
    peer = change(child, "peer")
    run(parent, "update-index", "--add", "--cacheinfo", f"160000,{selected},external/child")
    run(parent, "commit", "-m", "pin child")
    parent_tip = run(parent, "rev-parse", "HEAD")
    links = [{"path": "external/child", "origin": child_origin, "commit": selected}]
    steps = []
    if child_in_plan:
        steps.append(git_step(child, child_origin, start, selected))
    else:
        run(child, "push", "origin", f"{selected}:refs/heads/main")
    steps.append(git_step(parent, parent_origin, parent_base, parent_tip, links))
    state, job = stage(tmp_path, steps)
    folder = state / "git-ready" / job
    preview, = publish.publish_git(state, True)
    assert [s["status"] for s in preview["steps"]] == ["ready"] * len(steps)
    calls = []
    real_git = publish.git

    def advance():
        run(child, "push", "origin", f"{peer}:refs/heads/main")

    def observe(repo, *args, **kwargs):
        if args[0] == "push" and run(repo, "remote", "get-url", "origin") == parent_origin:
            calls.append("parent")
            if phase == "transport":
                advance()
            response = real_git(repo, *args, **kwargs)
            if phase == "after":
                advance()
            return response
        return real_git(repo, *args, **kwargs)

    monkeypatch.setattr(publish, "git", observe)
    if phase == "recovery":
        # Both tips had landed but the process exited before saving the receipt.
        if child_in_plan:
            run(child, "push", "origin", f"{selected}:refs/heads/main")
        run(parent, "push", "origin", "HEAD:refs/heads/main")
        advance()
    outcome, = publish.publish_git(state, False)
    if phase == "steady":
        assert remote_tips(tmp_path) == (selected, parent_tip)
        assert (folder / "published.json").is_file() and "blocker" not in outcome
        advance()
        # A verified immutable receipt stays historical after new work lands.
        assert publish.publish_git(state, False) == []
        assert calls == ["parent"]
        return
    assert remote_tips(tmp_path) == (peer, parent_base if phase == "transport" else parent_tip)
    assert "blocker" in outcome
    assert not (folder / "published.json").exists()
    assert all((folder / f"{i}.bundle").is_file() for i in range(len(steps)))
    retry, = publish.publish_git(state, False)
    assert "blocker" in retry and not (folder / "published.json").exists()
    assert calls == ([] if phase == "recovery" else ["parent"])


@pytest.mark.parametrize("point", ["between", "last"])
@pytest.mark.parametrize("leaf", ["plan.json", "evidence", "0.bundle", "bundle-pins.json", "both"])
def test_retains_handoff_if_recovery_inputs_change_during_push(tmp_path, monkeypatch, leaf, point):
    child, child_origin, start = make_repo(tmp_path, "child")
    parent, parent_origin, parent_base = make_repo(tmp_path, "parent")
    child_tip = change(child, "update")
    run(parent, "update-index", "--add", "--cacheinfo", f"160000,{child_tip},external/child")
    run(parent, "commit", "-m", "pin child")
    selected = run(parent, "rev-parse", "HEAD")
    link = {"path": "external/child", "origin": child_origin, "commit": child_tip}
    steps = [git_step(child, child_origin, start, child_tip),
             git_step(parent, parent_origin, parent_base, selected, [link])]
    state, job = stage(tmp_path, steps)
    folder = state / "git-ready" / job
    pins = folder / "bundle-pins.json"
    saved = pins.read_bytes()
    changing = folder / ("0.bundle" if leaf == "both" else leaf)
    original = changing.read_bytes()
    written = []
    git = publish.git

    def interleave(repo, *args, **kwargs):
        reply = git(repo, *args, **kwargs)
        if args[0] == "push":
            written.append(run(repo, "remote", "get-url", "origin"))
            if len(written) == (1 if point == "between" else 2):
                changing.write_bytes(b"partial")
                if leaf == "both":
                    values = publish.read_json(pins)
                    values[0] = publish.digest(changing)
                    pins.write_bytes(publish.json_bytes(values))
        return reply

    monkeypatch.setattr(publish, "git", interleave)
    outcome, = publish.publish_git(state, False)
    assert "blocker" in outcome
    assert remote_tips(tmp_path) == (child_tip, parent_base if point == "between" else selected)
    assert not (folder / "published.json").exists()
    assert (folder / "1.bundle").is_file()
    changing.write_bytes(original)
    pins.write_bytes(saved)
    complete, = publish.publish_git(state, False)
    assert [row["after"] for row in complete["steps"]] == [child_tip, selected]
    assert written == [child_origin, parent_origin]
    assert (folder / "published.json").is_file()


@pytest.mark.parametrize("case", [
    "current", "resume-child", "both-present", "parent-advanced", "sibling-advanced",
    "parent-missing-marker", "wrong-parent-bundle", "parent-moves-during-restore",
])
def test_checked_multi_origin_plan_before_first_push(tmp_path, monkeypatch, case):
    child, child_origin, child_base = make_repo(tmp_path, "child")
    parent, parent_origin, parent_base = make_repo(tmp_path, "parent")
    child_tip = change(child, "result [skip ci]")
    links = [{"path": "external/child", "origin": child_origin, "commit": child_tip}]
    if case == "sibling-advanced":
        sibling, sibling_origin, sibling_base = make_repo(tmp_path, "sibling")
        links.append({"path": "external/sibling", "origin": sibling_origin, "commit": sibling_base})
        change(sibling, "sibling update")
        run(sibling, "push", "origin", "HEAD:refs/heads/main")
    for link in links:
        run(parent, "update-index", "--add", "--cacheinfo", "160000", link["commit"], link["path"])
    message = "pin child" if case == "parent-missing-marker" else "pin child [skip ci]"
    run(parent, "commit", "-m", message)
    selected = run(parent, "rev-parse", "HEAD")
    state, job = stage(tmp_path, [
        git_step(child, child_origin, child_base, child_tip),
        git_step(parent, parent_origin, parent_base, selected, links),
    ])
    folder = state / "git-ready" / job
    if case == "wrong-parent-bundle":
        # Both files have valid local checksums, but the second belongs to another step.
        (folder / "1.bundle").write_bytes((folder / "0.bundle").read_bytes())
        (folder / "bundle-pins.json").write_bytes(
            publish.json_bytes([publish.digest(folder / "0.bundle")] * 2)
        )
    if case in ("resume-child", "both-present"):
        run(child, "push", "origin", "HEAD:refs/heads/main")
    if case == "both-present":
        run(parent, "push", "origin", "HEAD:refs/heads/main")
    if case in ("parent-advanced", "parent-moves-during-restore"):
        run(parent, "switch", "--detach", parent_base)
        peer = change(parent, "unrelated update")
        if case == "parent-advanced":
            run(parent, "push", "origin", "HEAD:refs/heads/main")

    before = publish.verify_staged_copy(folder, publish.read_json(folder / "plan.json"))
    pushes = []
    original = publish.git

    def observe(repo, *args, **kwargs):
        if args[0] == "push":
            pushes.append(run(repo, "remote", "get-url", "origin"))
        result = original(repo, *args, **kwargs)
        if case == "parent-moves-during-restore" and args[0] == "fetch" and str(folder / "1.bundle") in args:
            run(parent, "push", "origin", "HEAD:refs/heads/main")
        return result

    monkeypatch.setattr(publish, "git", observe)
    outcome, = publish.publish_git(state, False, local_ci_only=True)
    assert publish.verify_staged_copy(folder, publish.read_json(folder / "plan.json")) == before
    assert not list(folder.glob(".restore-*"))
    expected = {"current": [child_origin, parent_origin], "resume-child": [parent_origin], "both-present": []}
    if case in expected:
        assert pushes == expected[case]
        assert remote_tips(tmp_path) == (child_tip, selected)
        assert publish.read_json(folder / "published.json") == outcome
    else:
        assert "blocker" in outcome
        assert not (folder / "published.json").exists()
        assert not pushes
        assert remote_tips(tmp_path) == (
            child_base, peer if case in ("parent-advanced", "parent-moves-during-restore") else parent_base
        )


@pytest.mark.parametrize("inspect", [True, False])
@pytest.mark.parametrize("problem", [
    "healthy", "missing-uploader", "different-uploader", "missing-hub-store",
    "missing-git-queue", "bad-git-lock", "bad-ci-selection",
])
def test_scheduled_run_preserves_independent_publications(tmp_path, monkeypatch, inspect, problem):
    import sys
    import hf_publish

    source, origin, base = make_repo(tmp_path, "child")
    tip = change(source, "qualified [skip ci]")
    state, job = stage(tmp_path, [git_step(source, origin, base, tip)])
    lock = tmp_path / "shared.lock"
    lock.touch()
    hub = tmp_path / "hub"
    (hub / "manifests").mkdir(parents=True)
    (hub / "objects").mkdir()
    publisher = tmp_path / "uploader.py"
    publisher.write_text("raise AssertionError('fixture uploader must not run')\n")
    config = dict(workspace=str(source), git_publication_lock=str(lock), local_ci_only=True,
                  hub_state=str(hub), hub_publisher=str(publisher),
                  hub_publisher_sha256=publish.digest(publisher))
    if problem == "missing-uploader":
        publisher.unlink()
    elif problem == "different-uploader":
        publisher.write_text("raise AssertionError('replacement must not run')\n")
    elif problem == "missing-hub-store":
        (hub / "objects").rmdir()
    elif problem == "missing-git-queue":
        # Preserve the original while testing a file where the queue should be.
        (state / "git-ready").rename(state / "retained")
        (state / "git-ready").touch()
    elif problem == "bad-git-lock":
        config["git_publication_lock"] = "relative.lock"
    elif problem == "bad-ci-selection":
        config["local_ci_only"] = "true"
    config_path = tmp_path / "config.json"
    publish.write_report(config_path, config)

    calls = []
    scan = hf_publish.run_pending_hub

    def observed_scan(*args, **kwargs):
        calls.append(kwargs["inspect"])
        return scan(*args, **kwargs)

    monkeypatch.setattr(hf_publish, "run_pending_hub", observed_scan)
    args = ["publish.py", "--config", str(config_path), "--state", str(state), "run"]
    monkeypatch.setattr(sys, "argv", args + (["--inspect"] if inspect else []))
    old_mask = os.umask(0o077)
    issue = None
    try:
        publish.main()
    except (publish.PublicationError, OSError, ValueError, SystemExit) as error:
        issue = error
    finally:
        os.umask(old_mask)

    git_blocked = problem in ("bad-git-lock", "bad-ci-selection", "missing-git-queue")
    hub_blocked = problem in ("missing-uploader", "different-uploader", "missing-hub-store")
    expected = base if inspect or git_blocked else tip
    assert run(tmp_path / "child.git", "rev-parse", "main") == expected
    assert calls == ([] if problem in ("missing-uploader", "different-uploader") else [inspect])
    reports = list((state / "runs").glob("*.json"))
    assert len(reports) == 1, issue
    report = publish.read_json(reports[0])
    assert report["inspect"] is inspect
    assert report["github_retained"] == []
    inventory = report["git_inventory"]
    assert publish.digest(Path(inventory["path"])) == inventory["sha256"]
    assert inventory["branch_refs"] == inventory["worktree_entries"] == 1
    if git_blocked or hub_blocked:
        assert isinstance(issue, SystemExit) and issue.code == 1
        (failure,) = report["github" if git_blocked else "huggingface"]
        assert failure["status"] == "queue_unavailable" and failure["blocker"]
    else:
        assert issue is None
    if not git_blocked:
        (row,) = report["github"]
        assert row["steps"][0]["status"] == ("ready" if inspect else "published")
        assert (state / "git-ready" / job / "published.json").is_file() is not inspect
    if not hub_blocked:
        assert report["huggingface"] == []


@pytest.mark.parametrize("when", ["before", "damaged", "while-packing", "ready-alias"])
def test_resubmission_cannot_reactivate_a_retained_plan(tmp_path, monkeypatch, when):
    import shutil

    source, origin, base = make_repo(tmp_path, "project")
    tip = change(source, "first choice [skip ci]")
    state, job = stage(tmp_path, [git_step(source, origin, base, tip)])
    ready = state / "git-ready"
    archive = state / "git-retained" / job
    archive.parent.mkdir()
    original = (ready / job).rename(tmp_path / "first")
    if when == "while-packing":
        write = publish.write_report

        def concurrent_retention(path, data):
            write(path, data)
            if path.name == "bundle-pins.json":
                original.rename(archive)

        monkeypatch.setattr(publish, "write_report", concurrent_retention)
    else:
        shutil.copytree(original, archive)
        if when == "damaged":
            (archive / "evidence").write_text("damaged")
        if when == "ready-alias":
            ready.rmdir()
            ready.symlink_to(archive.parent, target_is_directory=True)

    error = None
    try:
        publish.stage_git(state, tmp_path / "plan.json")
    except publish.PublicationError as exc:
        error = str(exc)
    if when != "ready-alias":
        publish.publish_git(state, False, local_ci_only=True)
        assert not (ready / job).exists()
    assert run(tmp_path / "project.git", "rev-parse", "main") == base
    assert error and ("retained" in error or "staging directory" in error)
    assert not (archive / "published.json").exists()
    assert publish.inspect_retained_git(state)[0]["status"] == (
        "invalid" if when == "damaged" else "local_copy_verified"
    )


@pytest.mark.parametrize("step", ["inspect", "apply", "after-preview", "final-check"])
def test_retained_duplicate_never_sends_and_independent_plan_still_runs(tmp_path, monkeypatch, step):
    import shutil

    source, origin, base = make_repo(tmp_path, "first")
    other, peer, prior = make_repo(tmp_path, "peer")
    tip = change(source, "retained [skip ci]")
    next_tip = change(other, "separate [skip ci]")
    state, (job, active) = stage_ordered(
        tmp_path, [git_step(source, origin, base, tip)], [git_step(other, peer, prior, next_tip)]
    )
    live = state / "git-ready" / job
    held = state / "git-retained" / job
    if step == "after-preview":
        restore = publish.restore_step

        def retain_during_restore(current, *args):
            checkout = restore(current, *args)
            if current == live:
                shutil.copytree(live, held)
            return checkout

        monkeypatch.setattr(publish, "restore_step", retain_during_restore)
    elif step == "final-check":
        inspect = publish.inspect_step

        def retain_during_check(current, selected, checked, *, awaiting=None):
            result = inspect(current, selected, checked, awaiting=awaiting)
            if current == live and awaiting is None:
                shutil.copytree(live, held)
            return result

        monkeypatch.setattr(publish, "inspect_step", retain_during_check)
    else:
        shutil.copytree(live, held)

    rows = publish.publish_git(state, step == "inspect", local_ci_only=True)
    assert run(tmp_path / "first.git", "rev-parse", "main") == base
    assert run(tmp_path / "peer.git", "rev-parse", "main") == (prior if step == "inspect" else next_tip)
    by_id = {row["job"]: row for row in rows}
    assert "retained" in by_id[job]["blocker"] and not by_id[job]["steps"]
    assert "blocker" not in by_id[active]
    assert not (live / "published.json").exists() and not (held / "published.json").exists()
    assert publish.digest(live / "0.bundle") == publish.digest(held / "0.bundle")


def test_reconciled_plan_can_publish_the_same_origin_after_retention(tmp_path):
    source, origin, base = make_repo(tmp_path, "project")
    old = change(source, "superseded [skip ci]")
    state, job = stage(tmp_path, [git_step(source, origin, base, old)])
    archive = state / "git-retained" / job
    archive.parent.mkdir()
    (state / "git-ready" / job).rename(archive)
    before = {f.name: publish.digest(f) for f in archive.iterdir()}
    run(source, "switch", "--detach", base)
    peer = change(source, "other work [skip ci]")
    run(source, "push", "origin", "HEAD:main")
    successor = change(source, "integrated [skip ci]")
    revised = publish.read_json(tmp_path / "plan.json")
    revised["steps"] = [git_step(source, origin, peer, successor)]
    manifest = tmp_path / "current.json"
    publish.write_report(manifest, revised)
    selected = publish.stage_git(state, manifest)
    assert selected != job
    row, = publish.publish_git(state, False, local_ci_only=True)
    assert row["job"] == selected and row["steps"][0]["after"] == successor
    assert run(tmp_path / "project.git", "rev-parse", "main") == successor
    assert {f.name: publish.digest(f) for f in archive.iterdir()} == before
    assert not publish.publish_git(state, False, local_ci_only=True)


def test_scheduled_reports_retained_handoffs_without_requeuing(tmp_path, monkeypatch):
    import sys

    source, origin, base = make_repo(tmp_path, "project")
    subjects = ("ready", "retained", "missing-bundle", "damaged-evidence", "malformed-plan")
    tips = [change(source, f"{subject} [skip ci]") for subject in subjects]
    state, jobs = stage_ordered(tmp_path, *([git_step(source, origin, base, tip)] for tip in tips))
    ready = state / "git-ready"
    retained = state / "git-retained"
    retained.mkdir()
    for job in jobs[1:]:
        (ready / job).rename(retained / job)
    (retained / jobs[2] / "0.bundle").unlink()
    (retained / jobs[3] / "evidence").write_text("changed fixture evidence\n")
    (retained / jobs[4] / "plan.json").write_text("{")
    valid_alias = "a" * 64
    (retained / valid_alias).symlink_to(retained / jobs[1], target_is_directory=True)
    before = {path.name: publish.digest(path) for path in (retained / jobs[1]).iterdir()}

    config = tmp_path / "config.json"
    publish.write_report(config, {"workspace": str(source), "local_ci_only": True,
        "hub_state": str(tmp_path / "unused-hub"), "hub_publisher": str(tmp_path / "unused.py"),
        "hub_publisher_sha256": "0" * 64})
    hub_result = [{"status": "already_published"}]
    monkeypatch.setattr(publish, "_configured_hub_queue", lambda *args: hub_result)
    monkeypatch.setattr(sys, "argv", ["publish.py", "--state", str(state), "--config", str(config), "run"])
    old_mask = os.umask(0o077)
    try:
        publish.main()
    finally:
        os.umask(old_mask)

    run_path, = (state / "runs").glob("*.json")
    report = publish.read_json(run_path)
    assert report["huggingface"] == hub_result
    assert [row["job"] for row in report["github"]] == [jobs[0]]
    assert run(tmp_path / "project.git", "rev-parse", "main") == tips[0]
    rows = {row["job"]: row for row in report["github_retained"]}
    assert set(rows) == {*jobs[1:], valid_alias}
    assert rows[jobs[1]] == {"job": jobs[1], "status": "local_copy_verified", "publication_receipt": "not_present",
        "steps": [{"origin": origin, "base": base, "commit": tips[1]}]}
    assert rows[jobs[2]]["status"] == "unavailable"
    assert rows[jobs[2]]["steps"] == [{"origin": origin, "base": base, "commit": tips[2]}]
    assert rows[jobs[3]]["status"] == "invalid"
    assert "evidence" in rows[jobs[3]]["blocker"]
    assert rows[jobs[4]]["status"] == rows[valid_alias]["status"] == "invalid"
    assert "steps" not in rows[jobs[4]] and "steps" not in rows[valid_alias]
    assert all("publication_receipt" not in rows[job] for job in jobs[2:])
    assert {path.name: publish.digest(path) for path in (retained / jobs[1]).iterdir()} == before
    assert sorted(path.name for path in ready.iterdir()) == [jobs[0]]


def test_retained_handoff_report_refuses_directory_alias(tmp_path):
    retained = tmp_path / "external"
    retained.mkdir()
    (tmp_path / "git-retained").symlink_to(retained, target_is_directory=True)
    row, = publish.inspect_retained_git(tmp_path)
    assert row == {"status": "inventory_unavailable", "blocker": "expected a retained Git directory"}


@pytest.mark.parametrize("missing", ["workspace", "hub_state", "hub_publisher", "hub_publisher_sha256"])
def test_incomplete_shared_configuration_cannot_publish(tmp_path, monkeypatch, missing):
    import sys
    import hf_publish

    uploader = tmp_path / "uploader.py"
    uploader.touch()
    path = tmp_path / "settings.json"
    config = dict(workspace=str(tmp_path), hub_state=str(tmp_path / "hub"),
                  hub_publisher=str(uploader), hub_publisher_sha256=publish.digest(uploader))
    config.pop(missing)
    publish.write_report(path, config)

    def unexpected(*args, **kwargs):
        pytest.fail("incomplete settings must not reach either publisher")

    monkeypatch.setattr(publish, "publish_git", unexpected)
    monkeypatch.setattr(hf_publish, "run_pending_hub", unexpected)
    monkeypatch.setattr(sys, "argv", [
        "publish.py", "--config", str(path), "--state", str(tmp_path / "state"), "run",
    ])
    old_mask = os.umask(0o077)
    try:
        with pytest.raises((KeyError, publish.PublicationError)):
            publish.main()
    finally:
        os.umask(old_mask)


@pytest.fixture
def local_smart_http(tmp_path, monkeypatch):
    """Serve only this test's bare origin over Git's HTTP transport."""
    from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
    from threading import Thread
    from urllib.parse import urlsplit

    monkeypatch.setenv("GIT_ALLOW_PROTOCOL", "file:http")
    monkeypatch.setenv("NO_PROXY", "127.0.0.1")
    monkeypatch.setenv("no_proxy", "127.0.0.1")

    class Handler(BaseHTTPRequestHandler):
        def handle_git(self):
            url = urlsplit(self.path)
            if url.path not in ("/project.git/info/refs", "/project.git/git-upload-pack",
                                "/project.git/git-receive-pack"):
                self.send_error(404)
                return
            request = self.rfile.read(int(self.headers.get("Content-Length", "0")))
            result = subprocess.run(
                ["git", "http-backend"], check=True, timeout=15, input=request, capture_output=True,
                env={**os.environ, "GIT_PROJECT_ROOT": str(tmp_path),
                     "REQUEST_METHOD": self.command, "PATH_INFO": url.path, "QUERY_STRING": url.query,
                     "HTTP_GIT_PROTOCOL": self.headers.get("Git-Protocol", ""),
                     "CONTENT_TYPE": self.headers.get("Content-Type", ""), "CONTENT_LENGTH": str(len(request)),
                     "REMOTE_ADDR": "127.0.0.1"},
            )
            raw, body = result.stdout.split(b"\r\n\r\n", 1)
            headers = dict(line.split(": ", 1) for line in raw.decode("ascii").splitlines())
            self.send_response(int(headers.pop("Status", "200").split()[0]))
            for key, value in headers.items():
                self.send_header(key, value)
            self.send_header("Content-Length", str(len(body)))
            self.end_headers()
            self.wfile.write(body)

        do_GET = do_POST = handle_git

    with ThreadingHTTPServer(("127.0.0.1", 0), Handler) as server:
        thread = Thread(target=server.serve_forever, kwargs={"poll_interval": 0.01}, daemon=True)
        thread.start()
        try:
            yield f"http://127.0.0.1:{server.server_port}/project.git"
        finally:
            server.shutdown()
            thread.join()


def test_smart_http_push_does_not_fetch_the_replaced_blob(tmp_path, local_smart_http, monkeypatch):
    source, _, _ = make_repo(tmp_path, "project")
    remote = tmp_path / "project.git"
    run(remote, "config", "uploadpack.allowFilter", "true")
    (remote / "git-daemon-export-ok").touch()
    run(remote, "config", "http.receivepack", "true")
    path = source / "snapshot"
    path.write_bytes(random.Random(20).randbytes(128 * 1024))
    run(source, "add", path.name)
    run(source, "commit", "-m", "old snapshot")
    run(source, "push", "origin", "HEAD:refs/heads/main")
    base = run(source, "rev-parse", "HEAD")
    original = run(source, "rev-parse", "HEAD:snapshot")
    run(source, "remote", "set-url", "origin", local_smart_http)
    path.write_bytes(random.Random(21).randbytes(128 * 1024))
    run(source, "commit", "-am", "full replacement [skip ci]")
    tip = run(source, "rev-parse", "HEAD")
    replacement = run(source, "rev-parse", "HEAD:snapshot")
    state, job = stage(tmp_path, [git_step(source, local_smart_http, base, tip)])
    source.rename(tmp_path / "removed-worker")
    publish_step = publish.publish_step
    observed = []

    def local_objects(repo):
        return set(run(repo, "cat-file", "--batch-all-objects", "--batch-check=%(objectname)").splitlines())

    def observe(directory, step, repo):
        before = local_objects(repo)
        assert replacement in before and original not in before
        result = publish_step(directory, step, repo)
        observed.append(original in local_objects(repo))
        return result

    monkeypatch.setattr(publish, "publish_step", observe)
    complete, = publish.publish_git(state, False, local_ci_only=True)
    assert "blocker" not in complete, complete
    assert run(remote, "rev-parse", "main:snapshot") == replacement
    assert run(remote, "rev-parse", "main") == tip
    assert (state / "git-ready" / job / "published.json").is_file()
    assert observed == [False]


def stage_ordered(tmp_path, *plans):
    """Control arrival order independently of the test filesystem's timestamp resolution."""
    state, first = stage(tmp_path, plans[0])
    jobs = [first]
    plan = publish.read_json(tmp_path / "plan.json")
    for index, steps in enumerate(plans[1:], 1):
        manifest = tmp_path / f"plan-{index}.json"
        publish.write_report(manifest, {**plan, "steps": steps})
        jobs.append(publish.stage_git(state, manifest))
    for index, job in enumerate(jobs, 1):
        os.utime(state / "git-ready" / job, (index, index))
    return state, jobs


@pytest.mark.parametrize("arrival", [(2, 1, 0), (1, 0, 2), (0, 1, 2)])
def test_drains_selected_chain_in_one_run(tmp_path, arrival):
    source, origin, initial = make_repo(tmp_path, "project")
    tips = [initial] + [change(source, f"change-{i} [skip ci]") for i in range(3)]
    state, jobs = stage_ordered(tmp_path, *(
        [git_step(source, origin, tips[i], tips[i + 1])] for i in arrival
    ))
    source.rename(tmp_path / "removed")
    # The preview describes the real heads. No staged job is a remote receipt.
    check = publish.publish_git(state, True, local_ci_only=True)
    assert sum("blocker" in result for result in check) == 2
    assert run(tmp_path / "project.git", "rev-parse", "main") == initial
    results = publish.publish_git(state, False, local_ci_only=True)
    assert run(tmp_path / "project.git", "rev-parse", "main") == tips[-1]
    assert [r["job"] for r in results] == [jobs[arrival.index(i)] for i in range(3)]
    for index, result in enumerate(results):
        assert result["steps"] == [{"origin": origin, "before": tips[index],
                                    "after": tips[index + 1], "status": "published"}]
        assert publish.read_json(state / "git-ready" / result["job"] / "published.json") == result
    assert publish.publish_git(state, False, local_ci_only=True) == []


@pytest.mark.parametrize("arrival", [(0, 1, 2), (2, 0, 1), (0, 2, 1), (2, 1, 0), (1, 0, 2), (1, 2, 0)])
def test_waiting_gitlink_publishes_between_child_changes(tmp_path, arrival):
    child, child_origin, child_base = make_repo(tmp_path, "child")
    parent, parent_origin, parent_base = make_repo(tmp_path, "parent")
    pinned = change(child, "requested [skip ci]")
    later = change(child, "next [skip ci]")
    run(parent, "update-index", "--add", "--cacheinfo", f"160000,{pinned},external/child")
    run(parent, "commit", "-m", "pin requested child [skip ci]")
    selected = run(parent, "rev-parse", "HEAD")
    plans = ([
        git_step(parent, parent_origin, parent_base, selected,
                 [{"path": "external/child", "origin": child_origin, "commit": pinned}])],
        [git_step(child, child_origin, child_base, pinned)],
        [git_step(child, child_origin, pinned, later)],
    )
    state, jobs = stage_ordered(tmp_path, *(plans[i] for i in arrival))
    results = publish.publish_git(state, False, local_ci_only=True)
    assert remote_tips(tmp_path) == (later, selected)
    assert [result["job"] for result in results] == [jobs[arrival.index(i)] for i in (1, 0, 2)]
    assert all(result["steps"][0]["status"] == "published" for result in results)
    assert run(tmp_path / "parent.git", "ls-tree", "main", "external/child").split()[2] == pinned


@pytest.mark.parametrize("held", ["unmarked", "broken", "competing"])
def test_unresolved_predecessor_never_authorizes_a_successor(tmp_path, held):
    source, origin, initial = make_repo(tmp_path, "project")
    needed = change(source, "unmarked" if held == "unmarked" else "prerequisite [skip ci]")
    selected = change(source, "successor [skip ci]")
    other, other_origin, other_base = make_repo(tmp_path, "sibling")
    unrelated = change(other, "independent [skip ci]")
    state, jobs = stage_ordered(tmp_path,
        [git_step(source, origin, needed, selected)],
        [git_step(source, origin, initial, needed)],
        [git_step(other, other_origin, other_base, unrelated)],
    )
    expected = initial
    if held == "broken":
        (state / "git-ready" / jobs[1] / "0.bundle").unlink()
    if held == "competing":
        run(source, "switch", "--detach", initial)
        expected = change(source, "peer [skip ci]")
        run(source, "push", "origin", "HEAD:main")
    results = publish.publish_git(state, False, local_ci_only=True)
    assert {r["job"] for r in results if "blocker" in r} == set(jobs[:2])
    assert run(tmp_path / "project.git", "rev-parse", "main") == expected
    assert run(tmp_path / "sibling.git", "rev-parse", "main") == unrelated
    assert not (state / "git-ready" / jobs[0] / "published.json").exists()



@pytest.mark.parametrize("event", ["damaged", "no-receipt", "lost-race", "late-check"])
def test_deferred_job_needs_fresh_files_and_confirmed_head(tmp_path, monkeypatch, event):
    source, origin, base = make_repo(tmp_path, "project")
    needed = change(source, "prior [skip ci]")
    next_tip = change(source, "selected [skip ci]")
    sibling, sibling_origin, start = make_repo(tmp_path, "sibling")
    independent = change(sibling, "other [skip ci]")
    state, (waiting, prior, other) = stage_ordered(
        tmp_path, [git_step(source, origin, needed, next_tip)],
        [git_step(source, origin, base, needed)],
        [git_step(sibling, sibling_origin, start, independent)],
    )
    run(source, "switch", "--detach", needed)
    peer = change(source, "peer [skip ci]")
    original = publish.write_report
    calls = []

    def save(path, data):
        if path.parent.name == prior:
            if event == "no-receipt":
                raise OSError("unavailable receipt")
            if event == "lost-race":
                run(source, "push", "origin", "HEAD:main")
            if event == "damaged":
                (state / "git-ready" / waiting / "evidence").write_text("replaced")
        original(path, data)

    deliver = publish.publish_step

    def observe(job, step, checkout):
        calls.append(job.name)
        if job.name == waiting and event == "late-check":
            run(source, "push", "origin", "HEAD:main")
        return deliver(job, step, checkout)

    monkeypatch.setattr(publish, "write_report", save)
    monkeypatch.setattr(publish, "publish_step", observe)
    results = publish.publish_git(state, False, local_ci_only=True)
    assert len(results) == len({row["job"] for row in results}) == 3
    assert {row["job"] for row in results if "blocker" in row} == (
        {waiting, prior} if event == "no-receipt" else {waiting}
    )
    assert calls == ([prior, waiting, other] if event == "late-check" else [prior, other])
    assert run(tmp_path / "project.git", "rev-parse", "main") == (
        peer if event in ("lost-race", "late-check") else needed
    )
    assert not (state / "git-ready" / waiting / "published.json").exists()
    assert run(tmp_path / "sibling.git", "rev-parse", "main") == independent


def test_unrelated_origin_cannot_wake_waiting_job_with_same_commit(tmp_path, monkeypatch):
    source, origin, initial = make_repo(tmp_path, "project")
    tip = change(source, "prerequisite [skip ci]")
    next_tip = change(source, "next [skip ci]")
    alternate = tmp_path / "other"
    bare = tmp_path / "mirror.git"
    run(tmp_path, "clone", "--bare", origin, str(bare))
    run(tmp_path, "clone", str(source), str(alternate))
    run(alternate, "remote", "set-url", "origin", bare.as_uri())
    state, (waiting, unrelated) = stage_ordered(
        tmp_path, [git_step(source, origin, tip, next_tip)],
        [git_step(alternate, bare.as_uri(), initial, tip)],
    )
    calls = []
    original = publish.inspect_steps

    def inspect(job, steps, **kwargs):
        calls.append(job.name)
        return original(job, steps, **kwargs)

    monkeypatch.setattr(publish, "inspect_steps", inspect)
    results = publish.publish_git(state, False, local_ci_only=True)
    assert calls == [waiting, unrelated]
    assert [r["job"] for r in results if "blocker" in r] == [waiting]
    assert run(tmp_path / "project.git", "rev-parse", "main") == initial
    assert run(bare, "rev-parse", "main") == tip



@pytest.mark.parametrize("interruption", ["readback", "receipt"])
def test_incomplete_delivery_recovers_before_consumers_and_successors(tmp_path, monkeypatch, interruption):
    child, child_origin, initial = make_repo(tmp_path, "child")
    parent, parent_origin, parent_base = make_repo(tmp_path, "parent")
    target = change(child, "requested [skip ci]")
    later = change(child, "next [skip ci]")
    run(parent, "update-index", "--add", "--cacheinfo", f"160000,{target},external/child")
    run(parent, "commit", "-m", "pin child [skip ci]")
    selected = run(parent, "rev-parse", "HEAD")
    state, (first, pin, successor) = stage_ordered(
        tmp_path,
        [git_step(child, child_origin, initial, target)],
        [git_step(parent, parent_origin, parent_base, selected,
                  [{"path": "external/child", "origin": child_origin, "commit": target}])],
        [git_step(child, child_origin, target, later)],
    )
    remote = publish.remote_main
    save = publish.write_report
    observed = []
    pushed = []
    git = publish.git

    def observe(repo, *args, **kwargs):
        if args[0] == "push":
            pushed.append(run(repo, "rev-parse", publish.STAGED_REF))
        return git(repo, *args, **kwargs)

    def read(repo, origin):
        value = remote(repo, origin)
        if interruption == "readback" and value == target and not observed:
            observed.append(value)
            raise publish.PublicationError("readback interrupted")
        return value

    def write(path, data):
        if interruption == "receipt" and path.parent.name == first and not observed:
            observed.append(target)
            raise OSError("receipt interrupted")
        save(path, data)

    monkeypatch.setattr(publish, "git", observe)
    monkeypatch.setattr(publish, "remote_main", read)
    monkeypatch.setattr(publish, "write_report", write)
    blocked = publish.publish_git(state, False, local_ci_only=True)
    assert observed == [target]
    assert pushed == [target]
    assert remote_tips(tmp_path) == (target, parent_base)
    assert len(blocked) == 3 and all("blocker" in row for row in blocked)
    assert not list((state / "git-ready").glob("*/published.json"))

    recovered = publish.publish_git(state, False, local_ci_only=True)
    assert [r["job"] for r in recovered] == [first, pin, successor]
    assert [r["steps"][0]["status"] for r in recovered] == ["already_published", "published", "published"]
    assert pushed == [target, selected, later]
    assert remote_tips(tmp_path) == (later, selected)
    assert publish.publish_git(state, False, local_ci_only=True) == []


def test_cyclic_pins_leave_independent_chain_in_order(tmp_path):
    a, url_a, a0 = make_repo(tmp_path, "one")
    b, url_b, b0 = make_repo(tmp_path, "two")
    c, url_c, c0 = make_repo(tmp_path, "third")
    c1 = change(c, "middle [skip ci]")
    c2 = change(c, "finish [skip ci]")

    def pin(source, origin, base, other, commit):
        run(source, "update-index", "--add", "--cacheinfo", f"160000,{commit},external/sibling")
        run(source, "commit", "-m", "pin sibling [skip ci]")
        return git_step(source, origin, base, run(source, "rev-parse", "HEAD"),
                        [{"path": "external/sibling", "origin": other, "commit": commit}])

    first = pin(a, url_a, a0, url_b, b0)
    second = pin(b, url_b, b0, url_a, a0)
    state, jobs = stage_ordered(tmp_path, [first], [second],
                                [git_step(c, url_c, c1, c2)], [git_step(c, url_c, c0, c1)])
    results = publish.publish_git(state, False, local_ci_only=True)
    assert run(tmp_path / "third.git", "rev-parse", "main") == c2
    assert run(tmp_path / "one.git", "rev-parse", "main") == first["commit"]
    assert run(tmp_path / "two.git", "rev-parse", "main") == b0
    assert [row["job"] for row in results if "blocker" in row] == [jobs[1]]
    for row in results:
        path = state / "git-ready" / row["job"] / "published.json"
        if "blocker" in row:
            assert not path.exists()
        else:
            assert publish.read_json(path) == row


@pytest.mark.parametrize("interruption", ["readback", "receipt"])
def test_parent_confirmation_keeps_child_pin_available_for_recovery(tmp_path, monkeypatch, interruption):
    child, child_origin, initial = make_repo(tmp_path, "child")
    pinned = change(child, "first [skip ci]")
    later = change(child, "next [skip ci]")

    def parent(name):
        repo, origin, base = make_repo(tmp_path, name)
        run(repo, "update-index", "--add", "--cacheinfo", f"160000,{pinned},external/child")
        run(repo, "commit", "-m", f"{name} pin [skip ci]")
        link = {"path": "external/child", "origin": child_origin, "commit": pinned}
        return git_step(repo, origin, base, run(repo, "rev-parse", "HEAD"), [link])

    primary, peer = parent("parent"), parent("peer")
    state, (first, pin, other, successor) = stage_ordered(
        tmp_path, [git_step(child, child_origin, initial, pinned)], [primary], [peer],
        [git_step(child, child_origin, pinned, later)],
    )
    pushes = []
    interrupted = []
    git, remote, save = publish.git, publish.remote_main, publish.write_report

    def observe(repo, *args, **kwargs):
        if args[0] == "push":
            pushes.append(run(repo, "rev-parse", publish.STAGED_REF))
        return git(repo, *args, **kwargs)

    def read(repo, origin):
        tip = remote(repo, origin)
        if interruption == "readback" and tip == primary["commit"] and not interrupted:
            interrupted.append(tip)
            raise publish.PublicationError("parent readback interrupted")
        return tip

    def write(path, data):
        if interruption == "receipt" and path.parent.name == pin and not interrupted:
            interrupted.append(primary["commit"])
            raise OSError("parent receipt interrupted")
        return save(path, data)

    monkeypatch.setattr(publish, "git", observe)
    monkeypatch.setattr(publish, "remote_main", read)
    monkeypatch.setattr(publish, "write_report", write)
    results = publish.publish_git(state, False, local_ci_only=True)
    assert interrupted == [primary["commit"]]
    assert remote_tips(tmp_path) == (pinned, primary["commit"])
    # The other parent can use the confirmed child without advancing it.
    assert run(tmp_path / "peer.git", "rev-parse", "main") == peer["commit"]
    assert [r["job"] for r in results if "blocker" in r] == [pin, successor]
    assert {p.parent.name for p in (state / "git-ready").glob("*/published.json")} == {first, other}

    recovered = publish.publish_git(state, False, local_ci_only=True)
    assert [r["job"] for r in recovered] == [pin, successor]
    assert [r["steps"][0]["status"] for r in recovered] == ["already_published", "published"]
    assert pushes == [pinned, primary["commit"], peer["commit"], later]
    assert remote_tips(tmp_path) == (later, primary["commit"])
    assert publish.publish_git(state, False, local_ci_only=True) == []


@pytest.mark.parametrize("missing,unreadable", [("child", "selected"), ("parent", "selected"), ("parent", "linked")])
def test_failed_retry_keeps_exact_tip_for_pending_receipt(tmp_path, monkeypatch, missing, unreadable):
    child, child_origin, initial = make_repo(tmp_path, "child")
    parent, parent_origin, base = make_repo(tmp_path, "parent")
    pinned = change(child, "selected [skip ci]")
    later = change(child, "later [skip ci]")
    run(parent, "update-index", "--add", "--cacheinfo", f"160000,{pinned},external/child")
    run(parent, "commit", "-m", "pin [skip ci]")
    selected = run(parent, "rev-parse", "HEAD")
    link = {"path": "external/child", "origin": child_origin, "commit": pinned}
    state, (first, pin, successor) = stage_ordered(
        tmp_path,
        [git_step(child, child_origin, initial, pinned)],
        [git_step(parent, parent_origin, base, selected, [link])],
        [git_step(child, child_origin, pinned, later)],
    )
    lost = first if missing == "child" else pin
    real_write, real_remote = publish.write_report, publish.remote_main

    def interrupted(path, data):
        if path.parent.name == lost:
            raise OSError("interrupted receipt")
        real_write(path, data)

    with monkeypatch.context() as patch:
        patch.setattr(publish, "write_report", interrupted)
        initial_pass = publish.publish_git(state, False, local_ci_only=True)
    expected = pinned, base if missing == "child" else selected
    assert remote_tips(tmp_path) == expected
    assert any(r["job"] == lost and "blocker" in r for r in initial_pass)

    # A second, independent interruption occurs before any new push.
    def unavailable(job, origin):
        if job.name == lost and (unreadable == "selected" or origin == child_origin):
            raise publish.PublicationError("temporary main read failure")
        return real_remote(job, origin)

    with monkeypatch.context() as patch:
        patch.setattr(publish, "remote_main", unavailable)
        retry = publish.publish_git(state, False, local_ci_only=True)
    assert remote_tips(tmp_path) == expected
    assert {lost, successor} <= {r["job"] for r in retry if "blocker" in r}

    recovered = publish.publish_git(state, False, local_ci_only=True)
    assert recovered[0]["job"] == lost and recovered[0]["steps"][0]["status"] == "already_published"
    assert remote_tips(tmp_path) == (later, selected)
    assert publish.publish_git(state, False, local_ci_only=True) == []


@pytest.mark.parametrize("prior", ["base", "other", "selected"])
def test_retry_reserves_only_an_unconfirmed_parent_pin(tmp_path, monkeypatch, prior):
    child, child_origin, initial = make_repo(tmp_path, "child")
    parent, parent_origin, base = make_repo(tmp_path, "parent")
    peer, peer_origin, start = make_repo(tmp_path, "peer")
    independent = change(peer, "independent [skip ci]")
    pinned = change(child, "pinned [skip ci]")
    later = change(child, "later [skip ci]")
    run(child, "push", "origin", f"{pinned}:main")
    run(parent, "update-index", "--add", "--cacheinfo", f"160000,{pinned},external/child")
    run(parent, "commit", "-m", "pin [skip ci]")
    selected = run(parent, "rev-parse", "HEAD")
    link = {"path": "external/child", "origin": child_origin, "commit": pinned}
    state, (successor, pin, sibling) = stage_ordered(
        tmp_path, [git_step(child, child_origin, pinned, later)],
        [git_step(parent, parent_origin, base, selected, [link])],
        [git_step(peer, peer_origin, start, independent)],
    )
    if prior == "selected":
        run(parent, "push", "origin", "HEAD:main")
    elif prior == "other":
        run(parent, "switch", "--detach", base)
        change(parent, "competing [skip ci]")
        run(parent, "push", "origin", "HEAD:main")
    owner = run(tmp_path / "parent.git", "rev-parse", "main")
    real_read = publish.remote_main

    def lost_child_read(job, origin):
        if job.name == pin and origin == child_origin:
            raise publish.PublicationError("child read interrupted")
        return real_read(job, origin)

    monkeypatch.setattr(publish, "remote_main", lost_child_read)
    results = publish.publish_git(state, False, local_ci_only=True)
    assert {r["job"] for r in results if "blocker" in r} == (
        {pin, successor} if prior == "selected" else {pin}
    )
    assert remote_tips(tmp_path) == (pinned if prior == "selected" else later, owner)
    assert run(tmp_path / "peer.git", "rev-parse", "main") == independent
    assert (state / "git-ready" / sibling / "published.json").is_file()


@pytest.mark.parametrize("missing_index", [0, 1])
def test_failed_retry_holds_the_other_step_of_a_delivered_plan(tmp_path, monkeypatch, missing_index):
    steps, later = [], []
    for name in ("first", "second"):
        repo, origin, base = make_repo(tmp_path, name)
        tip = change(repo, f"select {name} [skip ci]")
        steps.append(git_step(repo, origin, base, tip))
        later.append(git_step(repo, origin, tip, change(repo, f"advance {name} [skip ci]")))
    state, (pair, a, b) = stage_ordered(tmp_path, steps, [later[0]], [later[1]])
    # Simulate the interruption after both transports, before recording the pair.
    for step in steps:
        run(Path(step["source"]), "push", "origin", step["commit"] + ":main")
    real_read = publish.remote_main

    def unavailable(job, origin):
        if job.name == pair and origin == steps[missing_index]["origin"]:
            raise publish.PublicationError("one main read unavailable")
        return real_read(job, origin)

    with monkeypatch.context() as patch:
        patch.setattr(publish, "remote_main", unavailable)
        blocked = publish.publish_git(state, False, local_ci_only=True)
    assert {r["job"] for r in blocked if "blocker" in r} == {pair, a, b}
    assert not list((state / "git-ready").glob("*/published.json"))
    recovered = publish.publish_git(state, False, local_ci_only=True)
    assert [r["job"] for r in recovered] == [pair, a, b]
    assert [s["status"] for s in recovered[0]["steps"]] == ["already_published"] * 2
    assert [r["steps"][0]["after"] for r in recovered[1:]] == [s["commit"] for s in later]


@pytest.mark.parametrize("merged", [False, True], ids=["linear", "joined"])
def test_staged_branch_keeps_old_deletions_out_of_the_push(tmp_path, monkeypatch, merged):
    source, origin, _ = make_repo(tmp_path, "project")
    remote = tmp_path / "project.git"
    run(remote, "config", "uploadpack.allowFilter", "true")
    run(remote, "config", "uploadpack.allowAnySHA1InWant", "true")
    (source / "retired").write_bytes(random.Random(42).randbytes(256 * 1024))
    run(source, "add", "retired")
    run(source, "commit", "-m", "previously published artifact")
    retired = run(source, "rev-parse", "HEAD:retired")
    run(source, "rm", "retired")
    run(source, "commit", "-m", "remove the artifact before the fork")
    if merged:
        run(source, "switch", "-c", "review")
        change(source, "reviewed")
        run(source, "switch", "main")
    change(source, "peer-work")
    base = change(source, "peer-publication")
    run(source, "push", "origin", "main")
    run(remote, "config", "receive.maxInputSize", "65536")
    if merged:
        run(source, "merge", "--no-ff", "-m", "include the reviewed branch", "review")
    tip = change(source, "handoff [skip ci]")
    state, job = stage(tmp_path, [git_step(source, origin, base, tip)])
    source.rename(tmp_path / "removed-source")

    trace = tmp_path / "local-packets"
    monkeypatch.setenv("GIT_TRACE_PACKET", str(trace))
    outcome, = publish.publish_git(state, False, local_ci_only=True)
    assert "blocker" not in outcome, outcome
    assert run(remote, "rev-parse", "main") == tip
    assert (state / "git-ready" / job / "published.json").is_file()
    assert f"want {retired}" not in trace.read_text()


@pytest.mark.parametrize("response", ["stable", "advanced", "stalled"])
def test_old_review_branches_recheck_main_during_restore(tmp_path, monkeypatch, response):
    source, origin, _ = make_repo(tmp_path, "project")
    remote = tmp_path / "project.git"
    run(remote, "config", "uploadpack.allowFilter", "true")
    run(remote, "config", "uploadpack.allowAnySHA1InWant", "true")
    run(source, "switch", "-c", "older")
    older = change(source, "first-review")
    run(source, "switch", "main")
    for i in range(9):
        change(source, f"peer-{i}")
    run(source, "switch", "-c", "recent")
    recent = change(source, "second-review")
    run(source, "switch", "main")
    base = change(source, "peer-base")
    run(source, "push", "origin", "main")
    run(source, "merge", "--no-ff", "-m", "join both reviews [skip ci]", "older", "recent")
    selected = run(source, "rev-parse", "HEAD")
    state, job = stage(tmp_path, [git_step(source, origin, base, selected)])

    original_git = publish.git
    checkpoints = []

    def observe_restore(repo, *args, **kwargs):
        if args[0] == "fetch" and "origin" in args:
            if checkpoints and response == "advanced":
                run(source, "push", "origin", f"{selected}:refs/heads/main")
            if response == "stalled" and checkpoints:
                assert len(checkpoints) == 1, "publisher kept fetching an unchanged shallow graph"
                args = checkpoints[0]
            checkpoints.append(args)
        return original_git(repo, *args, **kwargs)

    monkeypatch.setattr(publish, "git", observe_restore)
    outcome, = publish.publish_git(state, False, local_ci_only=True)
    receipt = state / "git-ready" / job / "published.json"
    if response != "stable":
        reason = ("origin/main changed during checkout" if response == "advanced"
                  else "Git restore could not reach the staged prerequisites")
        assert reason in outcome["blocker"]
        assert not receipt.exists()
        assert (state / "git-ready" / job / "0.bundle").is_file()
    else:
        assert len(checkpoints) >= 2
        assert "blocker" not in outcome, outcome
        assert receipt.is_file()
    if response == "stalled":
        assert run(remote, "rev-parse", "main") == base
        return
    assert run(remote, "rev-parse", "main") == selected
    for commit in (older, recent, base):
        run(remote, "merge-base", "--is-ancestor", commit, "main")


@pytest.mark.parametrize("setting", [True, False, 1, "true"])
def test_scheduled_nested_worktree_inventory_is_explicit(tmp_path, monkeypatch, setting):
    import sys

    root, _, _ = make_repo(tmp_path, "workspace")
    source = root
    for name in ("component", "dependency"):
        run(source, "config", "-f", ".gitmodules", f"submodule.{name}.path", name)
        source, _, tip = make_repo(source, name)
    linked = root / "research" / "proof work"
    run(source, "worktree", "add", "--detach", str(linked), tip)
    (linked / "readme").write_text("work in progress\n")
    (linked / "session.lean").write_text("private draft body\n")
    run(linked, "config", "status.showUntrackedFiles", "no")
    index = Path(run(linked, "rev-parse", "--absolute-git-dir")) / "index"
    before = index.read_bytes()

    state, config = tmp_path / "state", tmp_path / "config.json"
    publish.write_report(config, {"workspace": str(root), "hub_state": str(tmp_path / "hub"),
        "hub_publisher": str(tmp_path / "unused.py"), "hub_publisher_sha256": "0" * 64,
        "include_nested_project_worktrees": setting})
    monkeypatch.setattr(publish, "_configured_hub_queue", lambda *args: [])
    monkeypatch.setattr(sys, "argv", ["publish.py", "--config", str(config), "--state", str(state), "run", "--inspect"])
    publish.main()
    run_path, = (state / "runs").glob("*.json")
    report = publish.read_json(run_path)["git_inventory"]
    assert index.read_bytes() == before
    assert not list((state / "git-ready").glob("*/plan.json"))
    if type(setting) is not bool:
        assert report == {"blocker": "include_nested_project_worktrees must be a boolean"}
        return
    assert report["linked_checkouts"] == report["linked_with_changes"] == int(setting)
    stored = Path(report["path"])
    assert b"private draft body" not in stored.read_bytes()
    row, = [r for r in publish.read_json(stored) if r["checkout"] == str(source)]
    if setting:
        changed, added = row["linked_status"][str(linked)]
        assert changed.startswith("1 .M ") and changed.endswith(" readme")
        assert added == "? session.lean"
    else:
        assert "linked_status" not in row


@pytest.mark.parametrize("kind", ["active", "removed", "missing-locked", "moved", "unowned", "outside", "prunable"])
def test_nested_project_checks_worktree_registration_and_its_index(tmp_path, monkeypatch, kind):
    root, _, _ = make_repo(tmp_path, "workspace")
    source = root
    for name in ("component", "dependency"):
        run(source, "config", "-f", ".gitmodules", f"submodule.{name}.path", name)
        source, _, tip = make_repo(source, name)
    linked = (tmp_path if kind == "outside" else root) / "agent"
    run(source, "worktree", "add", "--detach", str(linked), tip)
    module, _, child_tip = make_repo(tmp_path, "module")
    child = module.rename(linked / "child")
    run(linked, "update-index", "--add", "--cacheinfo", f"160000,{child_tip},child")
    if kind == "removed":
        run(linked, "commit", "-m", "local child")
        run(linked, "update-index", "--force-remove", "child")
    if kind == "unowned":
        run(source, "remote", "remove", "origin")
    if kind == "missing-locked":
        run(source, "worktree", "lock", str(linked))
    if kind in ("missing-locked", "prunable"):
        linked.rename(tmp_path / "relocated")
    git = publish.git

    def observed(repo, *args, **kwargs):
        if kind in ("unowned", "outside", "prunable", "missing-locked"):
            assert repo not in (linked, child)
        result = git(repo, *args, **kwargs)
        if repo == linked and kind == "moved" and "status" in args:
            run(linked, "commit", "--allow-empty", "-m", "changed during inspection")
        return result

    monkeypatch.setattr(publish, "git", observed)
    rows = {r["checkout"]: r for r in publish.inventory(root, include_nested_project_worktrees=True)}
    row = rows[str(source)]
    if kind in ("unowned", "outside", "prunable"):
        assert not row.get("linked_status")
    elif kind in ("missing-locked", "moved"):
        assert row["linked_status"][str(linked)] is None
        assert "linked_status" in row["unavailable"]
    else:
        assert row["linked_status"][str(linked)]
    assert (str(child) in rows) == (kind in ("active", "removed"))


@pytest.mark.parametrize("when", ["stable", "before-status", "after-status", "closing-list"])
@pytest.mark.parametrize("nested", [False, True])
def test_linked_inventory_binds_status_and_child_paths_to_one_index(tmp_path, monkeypatch, when, nested):
    root, source, tree, child = linked_submodule(tmp_path, nested=nested)
    peer = root / "other agent"
    run(source, "worktree", "add", "--detach", str(peer), "HEAD")
    (peer / "review.md").write_text("local review")
    second, _, pin = make_repo(tmp_path, "translation")
    extra = second.rename(tree / "translated")
    original = run(tree, "rev-parse", "HEAD")
    git = publish.git
    changes = []

    def stage():
        run(tree, "update-index", "--add", "--cacheinfo", f"160000,{pin},translated")
        changes.append(pin)

    def concurrent_git(repo, *args, **kwargs):
        inspecting = repo == tree and "status" in args
        if inspecting and when == "before-status":
            stage()
        result = git(repo, *args, **kwargs)
        if inspecting and when == "after-status":
            stage()
        if repo == source and "worktree" in args and when == "closing-list" and scanned:
            stage()
        if inspecting:
            scanned.append(tree)
        return result

    scanned = []
    if when == "stable":
        stage()
    with monkeypatch.context() as patch:
        patch.setattr(publish, "git", concurrent_git)
        rows = {r["checkout"]: r for r in publish.inventory(root, include_nested_project_worktrees=True)}
    assert changes == [pin] and run(tree, "rev-parse", "HEAD") == original
    row = rows[str(source)]
    assert row["linked_status"][str(peer)] == ["? review.md"]
    if when == "stable":
        assert row["linked_status"][str(tree)]
        assert str(child) in rows and str(extra) in rows
    else:
        assert row["linked_status"][str(tree)] is None
        assert "linked_status" in row["unavailable"]
        assert str(child) not in rows and str(extra) not in rows
        # A fresh, stable scan recovers both registered children without a commit.
        retry = {r["checkout"]: r for r in publish.inventory(root, include_nested_project_worktrees=True)}
        assert str(child) in retry and str(extra) in retry
        assert retry[str(source)]["linked_status"][str(tree)]


@pytest.mark.parametrize("nested", [False, True])
@pytest.mark.parametrize("when", ["stable", "after-status", "after-links"])
def test_inventory_marks_changed_primary_index_for_recheck(tmp_path, monkeypatch, nested, when):
    root, _, _ = make_repo(tmp_path, "project")
    source = root
    if nested:
        run(root, "config", "-f", ".gitmodules", "submodule.package.path", "package")
        source, _, _ = make_repo(root, "package")
    known, _, _ = make_repo(source, "existing")
    run(source, "config", "-f", ".gitmodules", "submodule.existing.path", "existing")
    module, _, pin = make_repo(tmp_path, "work")
    extra = module.rename(source / "translated")
    original = run(source, "rev-parse", "HEAD")
    git = publish.git
    changes = []

    def stage():
        run(source, "update-index", "--add", "--cacheinfo", f"160000,{pin},translated")
        changes.append(pin)

    def concurrent_git(repo, *args, **kwargs):
        result = git(repo, *args, **kwargs)
        if repo == source and ((when == "after-status" and "status" in args)
                               or (when == "after-links" and "--stage" in args)):
            stage()
        return result

    if when == "stable":
        stage()
    with monkeypatch.context() as patch:
        patch.setattr(publish, "git", concurrent_git)
        rows = {r["checkout"]: r for r in publish.inventory(root)}
    assert changes == [pin] and run(source, "rev-parse", "HEAD") == original
    assert str(known) in rows
    row = rows[str(source)]
    assert row["branches"] and row["worktrees"]
    if when == "stable":
        assert row["local_status"] and str(extra) in rows
    else:
        assert row["local_status"] is None
        assert {"local_status", "submodules"} <= set(row["unavailable"])
        assert str(extra) not in rows
        fresh = {r["checkout"]: r for r in publish.inventory(root)}
        assert str(extra) in fresh and fresh[str(source)]["local_status"]

@pytest.mark.parametrize("nested", [False, True])
@pytest.mark.parametrize("when", ["stable", "after-branches", "before-status", "after-status", "after-links"])
def test_primary_checkout_does_not_pair_old_head_with_new_edits(tmp_path, monkeypatch, nested, when):
    root, _, base = make_repo(tmp_path, "project")
    source = root
    if nested:
        run(root, "config", "-f", ".gitmodules", "submodule.child.path", "child")
        source, _, base = make_repo(root, "child")
    # The staged bytes already match the next commit. Advancing the branch
    # changes the meaning of status without replacing this checkout's index.
    tip = change(source, "next")
    run(source, "update-ref", "refs/heads/main", base, tip)
    assert "A  next" in run(source, "status", "--porcelain")
    admin = Path(run(source, "rev-parse", "--absolute-git-dir"))
    original = publish._index_version(admin)
    git = publish.git
    advanced = []

    def observe(repo, *args, **kwargs):
        result = git(repo, *args, **kwargs)
        if repo == source and not advanced and (
                (when == "after-branches" and args[0] == "for-each-ref")
                or (when == "before-status" and args[:2] == ("worktree", "list"))
                or (when == "after-status" and args[0] == "status")
                or (when == "after-links" and "--stage" in args)):
            run(source, "update-ref", "refs/heads/main", tip, base)
            advanced.append(tip)
        return result

    state = tmp_path / "archive"
    state.mkdir()
    with monkeypatch.context() as patch:
        patch.setattr(publish, "git", observe)
        report = publish.save_inventory(state, root)
    rows = {r["checkout"]: r for r in publish.read_json(Path(report["path"]))}
    assert publish._index_version(admin) == original
    item = rows[str(source)]
    assert item["branches"] == [f"{base} main"]
    if nested:
        assert "unavailable" not in rows[str(root)]
    if when == "stable":
        assert not advanced and report["incomplete_stores"] == 0
        assert item["local_status"] == ["A  next"]
        return

    assert advanced == [tip]
    assert report["incomplete_stores"] == 1
    assert item["local_status"] is None
    assert {"local_status", "submodules"} <= set(item["unavailable"])
    assert f"HEAD {tip if when == 'after-branches' else base}" in item["worktrees"]
    again = {r["checkout"]: r for r in publish.inventory(root)}[str(source)]
    assert again["local_status"] == [] and "unavailable" not in again
    assert again["branches"] == [f"{tip} main"] and f"HEAD {tip}" in again["worktrees"]


@pytest.mark.parametrize("switch", ["same-commit", "detach", "move-detached", "unborn", "stable-unborn"])
def test_primary_inventory_checks_symbolic_and_detached_head(tmp_path, monkeypatch, switch):
    source, _, base = make_repo(tmp_path, "project")
    tip = change(source, "second")
    if switch == "move-detached":
        run(source, "switch", "--detach", tip)
    if switch in ("unborn", "stable-unborn"):
        run(source, "symbolic-ref", "HEAD", "refs/heads/new")
    if switch == "same-commit":
        run(source, "branch", "sibling", tip)
    admin = Path(run(source, "rev-parse", "--absolute-git-dir"))
    original = publish._index_version(admin)
    git = publish.git
    reads = []

    def observe(repo, *args, **kwargs):
        result = git(repo, *args, **kwargs)
        if repo == source and args[0] == "status" and not reads:
            reads.append(repo)
            if switch in ("same-commit", "unborn"):
                run(source, "symbolic-ref", "HEAD", "refs/heads/sibling")
            if switch in ("detach", "move-detached"):
                run(source, "update-ref", "--no-deref", "HEAD",
                    base if switch == "move-detached" else tip, tip)
        return result

    with monkeypatch.context() as patch:
        patch.setattr(publish, "git", observe)
        row, = publish.inventory(source)
    assert reads == [source] and publish._index_version(admin) == original
    assert row["branches"] and row["worktrees"]
    if switch == "stable-unborn":
        assert row["local_status"] and "unavailable" not in row
    else:
        assert row["local_status"] is None and "local_status" in row["unavailable"]
    fresh, = publish.inventory(source)
    assert "unavailable" not in fresh and fresh["local_status"] is not None


@pytest.mark.parametrize("when", ["opening", "closing", "stable"])
def test_primary_head_recheck_preserves_independent_child(tmp_path, monkeypatch, when):
    root, _, tip = make_repo(tmp_path, "project")
    child, _, _ = make_repo(root, "known")
    run(root, "config", "-f", ".gitmodules", "submodule.known.path", "known")
    other, _, new = make_repo(root, "staged")
    run(root, "update-index", "--add", "--cacheinfo", "160000", new, "staged")
    git = publish.git
    reads = []

    def read(repo, *args, **kwargs):
        if repo == root and args[0] == "rev-parse" and "--revs-only" in args:
            reads.append("closing" if reads else "opening")
            if when == reads[-1]:
                raise publish.PublicationError("temporary revision failure")
        return git(repo, *args, **kwargs)

    monkeypatch.setattr(publish, "git", read)
    rows = {row["checkout"]: row for row in publish.inventory(root)}
    assert reads and str(child) in rows
    assert rows[str(root)]["branches"] == [f"{tip} main"]
    if when == "stable":
        assert str(other) in rows and rows[str(root)]["local_status"]
    else:
        assert when in reads
        assert rows[str(root)]["local_status"] is None
        assert str(other) not in rows
        assert {"local_status", "submodules"} <= set(rows[str(root)]["unavailable"])


@pytest.mark.parametrize("advance", [False, True])
def test_status_and_deleted_child_refer_to_the_same_primary_revision(tmp_path, monkeypatch, advance):
    project, _, _ = make_repo(tmp_path, "project")
    child, _, child_tip = make_repo(project, "lean")
    run(project, "update-index", "--add", "--cacheinfo", "160000", child_tip, "lean")
    run(project, "commit", "-m", "track module")
    first = run(project, "rev-parse", "HEAD")
    run(project, "rm", "--cached", "--", "lean")
    run(project, "commit", "-m", "finish removal")
    second = run(project, "rev-parse", "HEAD")
    run(project, "update-ref", "refs/heads/main", first, second)
    git = publish.git

    def finish_removal(repo, *args, **kwargs):
        answer = git(repo, *args, **kwargs)
        if advance and repo == project and args[0] == "status":
            run(project, "update-ref", "refs/heads/main", second, first)
        return answer

    monkeypatch.setattr(publish, "git", finish_removal)
    rows = {r["checkout"]: r for r in publish.inventory(project)}
    assert run(project, "rev-parse", "HEAD") == (second if advance else first)
    before = rows[str(project)]
    assert before["branches"] == [f"{first} main"]
    if advance:
        assert before["local_status"] is None and "submodules" in before["unavailable"]
    else:
        assert before["local_status"] and "unavailable" not in before
        assert rows[str(child)]["branches"] == [f"{child_tip} main"]


@pytest.mark.parametrize("nested", [False, True])
@pytest.mark.parametrize("event", ["stable", "advance", "created", "deleted", "closing-error"])
def test_inventory_rechecks_other_branches_before_calling_the_store_complete(
        tmp_path, monkeypatch, nested, event):
    root, _, _ = make_repo(tmp_path, "source")
    source = root
    if nested:
        run(root, "config", "-f", ".gitmodules", "submodule.child.path", "child")
        source, _, _ = make_repo(root, "child")
    base = run(source, "rev-parse", "HEAD")
    tip = change(source, "next")
    peer = "peer\u2028review"
    ref = f"refs/heads/{peer}"
    if event != "created":
        run(source, "branch", peer, base)
    if event in ("stable", "advance"):
        linked = root / "peer"
        run(source, "worktree", "add", str(linked), peer)
    expected = [f"{tip} main"]
    opening = expected if event == "created" else [*expected, f"{base} {peer}"]
    observations = []
    git = publish.git

    def observe(repo, *args, **kwargs):
        if repo != source or args[0] != "for-each-ref":
            return git(repo, *args, **kwargs)
        if event == "closing-error" and observations:
            raise publish.PublicationError("cannot recheck peer")
        raw = git(repo, *args, **kwargs)
        observations.append(raw)
        if len(observations) == 1:
            if event == "advance":
                run(source, "update-ref", ref, tip, base)
            elif event == "created":
                run(source, "branch", peer, tip)
            elif event == "deleted":
                run(source, "update-ref", "-d", ref, base)
        return raw

    state = tmp_path / "archive"
    state.mkdir()
    with monkeypatch.context() as patch:
        patch.setattr(publish, "git", observe)
        report = publish.save_inventory(state, root)
    checked = {r["checkout"]: r for r in publish.read_json(Path(report["path"]))}
    row = checked[str(source)]
    assert observations and row["branches"] == opening
    assert row["local_status"] is not None and row["worktrees"]
    if nested:
        assert "unavailable" not in checked[str(root)]
    if event in ("stable", "advance"):
        assert f"branch {ref}" in row["worktrees"]
        assert row["linked_status"][str(linked)] is not None
    if event == "stable":
        assert report["incomplete_stores"] == 0 and "unavailable" not in row
        assert "closing_branches" not in row
        return

    assert report["incomplete_stores"] == 1
    assert row["unavailable"] == ["branches"]
    if event == "closing-error":
        assert row["closing_branches"] is None
    else:
        observed = expected if event == "deleted" else [*expected, f"{tip} {peer}"]
        assert row["closing_branches"] == observed
    retry = {r["checkout"]: r for r in publish.inventory(root)}[str(source)]
    assert "unavailable" not in retry and "closing_branches" not in retry
    assert retry["branches"] == (opening if event == "closing-error" else observed)


@pytest.mark.parametrize("prior", ["none", "linked", "outside"])
@pytest.mark.parametrize("event", ["stable", "registered", "closing-error"])
def test_inventory_rechecks_registrations_including_the_first_worktree(
        tmp_path, monkeypatch, prior, event):
    root, _, tip = make_repo(tmp_path, "source")
    if prior != "none":
        peer = (root if prior == "linked" else tmp_path) / "peer"
        run(root, "worktree", "add", "--detach", str(peer), tip)
    linked = root / "second\nagent"
    reads = []
    git = publish.git

    def observe(repo, *args, **kwargs):
        if repo != root or args[:2] != ("worktree", "list"):
            return git(repo, *args, **kwargs)
        if event == "closing-error" and reads:
            raise OSError("cannot read registrations")
        raw = git(repo, *args, **kwargs)
        reads.append(raw)
        if event == "registered" and len(reads) == 1:
            run(root, "worktree", "add", "--detach", str(linked), tip)
        return raw

    state = tmp_path / "archive"
    state.mkdir()
    with monkeypatch.context() as patch:
        patch.setattr(publish, "git", observe)
        report = publish.save_inventory(state, root)
    row, = publish.read_json(Path(report["path"]))
    assert reads and row["worktrees"] == reads[0].rstrip("\0").split("\0")
    assert row["branches"] == [f"{tip} main"] and row["local_status"] is not None
    if event == "stable":
        assert report["incomplete_stores"] == 0
        assert "closing_worktrees" not in row
        return

    assert report["incomplete_stores"] == 1
    assert "worktrees" in row["unavailable"]
    if event == "closing-error":
        assert row["closing_worktrees"] is None
    else:
        assert f"worktree {linked}" not in row["worktrees"]
        assert f"worktree {linked}" in row["closing_worktrees"]
        assert str(linked) not in row.get("linked_status", {})
    retry, = publish.inventory(root)
    assert "unavailable" not in retry
    if event == "registered":
        assert retry["worktrees"] == row["closing_worktrees"]
        assert retry["linked_status"][str(linked)] == []
