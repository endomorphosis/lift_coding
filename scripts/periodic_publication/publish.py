#!/usr/bin/env python3
"""Run the shared, durable publication queue for the LegalIR workspace."""

from __future__ import annotations

import argparse
from collections import defaultdict
from contextlib import ExitStack, nullcontext
from datetime import UTC, datetime
import fcntl
from graphlib import CycleError, TopologicalSorter
import hashlib
import heapq
import json
import os
from pathlib import Path
import re
import shlex
import stat
import subprocess
from tempfile import TemporaryDirectory
from urllib.parse import urlsplit


HOME = Path(__file__).resolve().parent
CONFIG = HOME / "config.json"
TEMPORARY_WORKTREE_ROOT = Path("/tmp")
OID = re.compile(r"[0-9a-f]{40}")
DIGEST = re.compile(r"[0-9a-f]{64}")
STAGED_REF = "refs/heads/staged-publication"
GITHUB_SKIP_MARKERS = ("[skip ci]", "[ci skip]", "[no ci]", "[skip actions]", "[actions skip]")


class PublicationError(Exception):
    """A publication precondition failed or the remote result is unresolved."""


def require(condition, reason):
    if not condition:
        raise PublicationError(reason)


def json_bytes(value):
    return (json.dumps(value, sort_keys=True, indent=2, allow_nan=False) + "\n").encode()


def open_record(path):
    """Open a queued file without following an alias or waiting on a FIFO."""
    fd = os.open(path, os.O_RDONLY | os.O_NOFOLLOW | os.O_NONBLOCK)
    try:
        require(stat.S_ISREG(os.fstat(fd).st_mode), "publication record must be a regular file")
        return os.fdopen(fd, "rb")
    except BaseException:
        os.close(fd)
        raise


def read_json(path):
    def unique(items):
        result = {}
        for key, value in items:
            require(key not in result, "duplicate JSON field")
            result[key] = value
        return result

    with open_record(path) as stream:
        try:
            return json.load(stream, object_pairs_hook=unique)
        except RecursionError as error:
            raise PublicationError("publication record is too deeply nested") from error


def digest(path):
    with open_record(path) as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


def sync_dir(path):
    fd = os.open(path, os.O_RDONLY | os.O_DIRECTORY)
    try:
        os.fsync(fd)
    finally:
        os.close(fd)


def write_report(path, value):
    # A crash before the link leaves no final name. An existing report wins.
    with TemporaryDirectory(prefix=".pending-", dir=path.parent) as directory:
        pending = Path(directory) / "report"
        with pending.open("xb") as stream:
            stream.write(json_bytes(value))
            stream.flush()
            os.fsync(stream.fileno())
        os.link(pending, path)
    sync_dir(path.parent)


def git(repo, *args, alternates=None, allow_promisor=False):
    env = dict(os.environ, GIT_TERMINAL_PROMPT="0", GIT_NO_LAZY_FETCH="1", GIT_OPTIONAL_LOCKS="0")
    if allow_promisor:
        env.pop("GIT_NO_LAZY_FETCH")
    for key in ("GIT_DIR", "GIT_WORK_TREE", "GIT_INDEX_FILE", "GIT_OBJECT_DIRECTORY",
                "GIT_COMMON_DIR", "GIT_ALTERNATE_OBJECT_DIRECTORIES"):
        env.pop(key, None)
    if alternates:
        env["GIT_ALTERNATE_OBJECT_DIRECTORIES"] = str(alternates)
    command = ["git", "-C", str(repo), "-c", "pack.threads=1", "-c", "submodule.recurse=false",
               "-c", "credential.https://github.com.helper=!/usr/bin/gh auth git-credential", *args]
    try:
        process = subprocess.run(command, env=env, capture_output=True, timeout=900)
    except subprocess.TimeoutExpired as error:
        raise PublicationError(f"git {args[0]} timed out") from error
    if process.returncode:
        raise PublicationError(f"git {args[0]} exited {process.returncode}")
    return process.stdout.decode("utf-8", errors="surrogateescape").strip("\n")


def github_origin(value):
    require(type(value) is str, "expected a GitHub origin")
    if value.startswith("git@github.com:"):
        value = "https://github.com/" + value.split(":", 1)[1]
    url = urlsplit(value)
    path = url.path.removesuffix(".git")
    require(url.scheme == "https" and url.netloc == "github.com" and not url.query and not url.fragment
            and re.fullmatch(r"/endomorphosis/[A-Za-z0-9_.-]+", path, re.IGNORECASE)
            and ".." not in path, "expected an owned GitHub origin")
    return "https://github.com" + path + ".git"


def remote_main(repo, origin):
    response = git(repo, "ls-remote", "--exit-code", origin, "refs/heads/main").split()
    require(len(response) == 2 and OID.fullmatch(response[0]) and response[1] == "refs/heads/main",
            "expected one remote main reference")
    return response[0]


def gitlinks(repo, commit):
    links = {}
    for row in git(repo, "ls-tree", "--full-tree", "-r", "-z", commit).split("\0"):
        if row.startswith("160000 commit "):
            meta, path = row.split("\t", 1)
            links[path] = meta.split()[2]
    return links


def module_registrations(repo, row, restoring):
    if not row:
        return {}
    require(row.startswith(("100644 blob ", "100755 blob ")),
            "gitlink requires a regular committed .gitmodules file")
    blob = row.split("\t", 1)[0].split()[2]
    config = git(repo, "config", "--no-includes", "--null", "--blob", blob, "--list",
                 allow_promisor=restoring)
    return _registrations_by_path(config)


def _registrations_by_path(config):
    modules = {}
    for field in config.split("\0"):
        key, _, value = field.partition("\n")
        section, _, name = key.rpartition(".")
        if section.startswith("submodule.") and name in ("path", "url"):
            modules.setdefault(section, {}).setdefault(name, []).append(value)
    by_path = {}
    for fields in modules.values():
        for path in fields.get("path", ()):
            by_path.setdefault(path, []).append(fields)
    return by_path


def check_links(repo, step, *, restoring=False):
    """Check both the selected child commit and its committed repository."""
    previous, current = gitlinks(repo, step["base"]), gitlinks(repo, step["commit"])
    require(previous.keys() <= current.keys(), "publication plan removes an existing gitlink")
    actual = {path: head for path, head in current.items() if previous.get(path) != head}
    expected = {item["path"]: item["commit"] for item in step["links"]}
    if current:
        old = git(repo, "ls-tree", "--full-tree", "-z", step["base"], "--", ".gitmodules")
        new = git(repo, "ls-tree", "--full-tree", "-z", step["commit"], "--", ".gitmodules")
        if old != new or (actual and new):
            changed = check_link_origins(repo, step, old, new, restoring=restoring)
            actual.update((path, current[path]) for path in changed if path in current)
    require(len(expected) == len(step["links"]) and actual == expected, "changed gitlinks differ from the plan")


def check_link_origins(repo, step, old, new, *, restoring):
    require(new, "gitlink requires a committed .gitmodules file")
    if old == new and not restoring:
        try:
            git(repo, "cat-file", "-e", new.split("\t", 1)[0].split()[2])
        except PublicationError:
            # Tree-only staging can lack an unchanged base blob. The isolated
            # restore reads it from the verified origin before any parent push.
            return set()
    updated = module_registrations(repo, new, restoring)
    for link in step["links"]:
        matches = updated.get(link["path"], [])
        require(len(matches) == 1 and matches[0]["path"] == [link["path"]]
                and len(matches[0].get("url", ())) == 1, "gitlink needs one registered path and URL")
        require(github_origin(matches[0]["url"][0]) == github_origin(link["origin"]),
                "gitlink origin differs from the committed .gitmodules URL")
    if old == new:
        return set()
    # The same commit can be available in multiple repositories.
    original = module_registrations(repo, old, restoring)
    return {path for path in original.keys() | updated.keys() if original.get(path) != updated.get(path)}


def validate_plan(plan):
    require(type(plan) is dict and set(plan) == {"schema", "evidence", "steps"}
            and plan["schema"] == "git-main-publication/v1",
            "unsupported Git publication manifest")
    evidence = plan["evidence"]
    require(set(evidence) == {"path", "sha256"} and Path(evidence["path"]).is_absolute()
            and DIGEST.fullmatch(evidence["sha256"]), "expected pinned publication evidence")
    require(type(plan["steps"]) is list and plan["steps"], "expected at least one selected Git step")
    origins = {}
    all_origins = {github_origin(step["origin"]) for step in plan["steps"]}
    for step in plan["steps"]:
        require(set(step) == {"source", "origin", "base", "commit", "links"}
                and Path(step["source"]).is_absolute()
                and OID.fullmatch(step["base"]) and OID.fullmatch(step["commit"])
                and step["base"] != step["commit"] and type(step["links"]) is list,
                "invalid Git publication step")
        origin = github_origin(step["origin"])
        require(origin not in origins, "one step per Git origin")
        for link in step["links"]:
            require(set(link) == {"path", "origin", "commit"} and OID.fullmatch(link["commit"]),
                    "invalid selected child gitlink")
            child = github_origin(link["origin"])
            require(child not in all_origins or child in origins, "publish submodules before their parent")
            if child in origins:
                require(link["commit"] == origins[child], "gitlink differs from the selected child commit")
        origins[origin] = step["commit"]


def verify_staged_bundles(directory, plan):
    """Check the complete handoff before relying on any one step."""
    pins = read_json(directory / "bundle-pins.json")
    require(type(pins) is list and len(pins) == len(plan["steps"]), "expected one bundle per Git step")
    for index, sha256 in enumerate(pins):
        require(digest(directory / f"{index}.bundle") == sha256, "staged Git bundle digest differs")
    return tuple(pins)


def verify_staged_copy(directory, plan):
    require(stat.S_ISDIR(directory.lstat().st_mode), "expected staged Git directory")
    with open_record(directory / "plan.json") as stream:
        require(stream.read() == json_bytes(plan), "saved Git plan differs")
    require(digest(directory / "evidence") == plan["evidence"]["sha256"], "staged publication evidence differs")
    return verify_staged_bundles(directory, plan)


def read_staged_git_plan(job):
    require(stat.S_ISDIR(job.lstat().st_mode), "expected staged Git directory")
    plan = read_json(job / "plan.json")
    validate_plan(plan)
    require(hashlib.sha256(json_bytes(plan)).hexdigest() == job.name, "staged Git manifest digest differs")
    return plan


def _require_active_plan(job):
    """Keep a retained plan out of the active queue, even on a late retry."""
    require(stat.S_ISDIR(job.parent.lstat().st_mode), "expected a Git staging directory")
    retained = job.parent.parent / "git-retained"
    try:
        require(stat.S_ISDIR(retained.lstat().st_mode), "expected a retained Git directory")
        (retained / job.name).lstat()
    except FileNotFoundError:
        return
    raise PublicationError("this Git plan is retained. Preserve it and stage the reconciled plan")


def stage_git(state, path):
    plan = read_json(path)
    validate_plan(plan)
    raw = json_bytes(plan)
    job = hashlib.sha256(raw).hexdigest()
    ready = state / "git-ready"
    ready.mkdir(parents=True, exist_ok=True)
    target = ready / job
    _require_active_plan(target)
    if target.is_dir():
        verify_staged_copy(target, plan)
        _require_active_plan(target)
        return job
    with TemporaryDirectory(prefix=".stage-", dir=ready) as temporary:
        directory = Path(temporary)
        evidence = Path(plan["evidence"]["path"])
        require(evidence.is_file() and not evidence.is_symlink(), "expected regular evidence file")
        frozen = directory / "evidence"
        with evidence.open("rb") as source, frozen.open("xb") as destination:
            while block := source.read(1024 * 1024):
                destination.write(block)
            destination.flush()
            os.fsync(destination.fileno())
        require(digest(frozen) == plan["evidence"]["sha256"], "publication evidence bytes differ")
        bundle_pins = []
        with TemporaryDirectory(dir=state, prefix=".pack-") as scratch:
            packing = Path(scratch)
            git(packing, "init", "--bare")
            for index, step in enumerate(plan["steps"]):
                source = Path(step["source"])
                require(github_origin(git(source, "remote", "get-url", "--push", "origin"))
                        == github_origin(step["origin"]), "source origin differs from the selected destination")
                git(source, "merge-base", "--is-ancestor", step["base"], step["commit"])
                check_links(source, step)
                common = Path(git(source, "rev-parse", "--path-format=absolute", "--git-common-dir"))
                git(packing, "update-ref", STAGED_REF, step["commit"], alternates=common / "objects")
                bundle = directory / f"{index}.bundle"
                git(packing, "bundle", "create", str(bundle), STAGED_REF, "^" + step["base"],
                    alternates=common / "objects")
                git(source, "bundle", "verify", str(bundle))
                with bundle.open("rb") as stream:
                    os.fsync(stream.fileno())
                bundle_pins.append(digest(bundle))
        write_report(directory / "plan.json", plan)
        write_report(directory / "bundle-pins.json", bundle_pins)
        # Another agent could have retained the same plan while we packed it.
        _require_active_plan(target)
        try:
            directory.rename(target)
        except OSError:
            if not target.is_dir():
                raise
            verify_staged_copy(target, plan)
        sync_dir(ready)
        _require_active_plan(target)
    return job


def child_push_guard(links):
    """Check the changed submodules again during the parent transport."""
    commands = []
    for link in links:
        source = shlex.quote(github_origin(link["origin"]))
        expected = shlex.quote(link["commit"] + "\trefs/heads/main")
        commands.append(f"child=$(git ls-remote --exit-code --refs {source} refs/heads/main) || exit 1\n")
        commands.append(f'[ "$child" = {expected} ] || exit 1\n')
    return "".join(commands)


def check_publication_tips(job, steps):
    """Reconcile this attempt before sealing a multi-repository receipt."""
    expected = {}
    for step in steps:
        for item in (step, *step["links"]):
            origin = github_origin(item["origin"])
            require(expected.setdefault(origin, item["commit"]) == item["commit"],
                    "publication selects inconsistent commits for the same origin")
    for origin, tip in expected.items():
        require(remote_main(job, origin) == tip,
                f"origin/main changed before saving the publication receipt for {origin}")


def inspect_step(job, step, checked, *, awaiting=None):
    origin = github_origin(step["origin"])
    before = remote_main(job, origin)
    if awaiting is not None and before != step["commit"]:
        # This origin is known to be off the selected tip, even if a
        # subsequent link check fails. Its pins do not need recovery.
        awaiting.pop(origin, None)
    require(before in (step["base"], step["commit"]),
            "origin/main advanced. Reconcile the selected commit on the new base")
    for link in step["links"]:
        child = github_origin(link["origin"])
        require(checked.get(child) == link["commit"] or remote_main(job, child) == link["commit"],
                "selected child commit is not current on origin/main")
    if before == step["commit"]:
        return {"origin": origin, "before": before, "after": before, "status": "already_published"}
    return {"origin": origin, "before": before, "selected": step["commit"], "status": "ready"}


def inspect_steps(job, steps, *, awaiting=None):
    """Preview each parent against its planned children without changing any ref."""
    checked = {}
    observed = []
    for step in steps:
        row = inspect_step(job, step, checked, awaiting=awaiting)
        observed.append(row)
        checked[row["origin"]] = step["commit"]
    return observed


def _restore_base(checkout, bundle, before):
    # The staged bundle excludes the full history of the selected main.
    # A merge can also have a parent on an older branch of that history.
    # Read only Git's prerequisite records, before the binary pack.
    missing = set()
    with bundle.open("rb") as stream:
        for line in stream:
            if line == b"\n":
                break
            if line.startswith(b"-"):
                oid = line[1:41].decode("ascii", errors="replace")
                require(OID.fullmatch(oid), "invalid staged Git prerequisite")
                missing.add(oid)
    ref = "refs/heads/publication-base"
    missing.discard(before)
    depth = 1
    previous = 0
    while True:
        git(checkout, "fetch", "--no-tags", "--filter=blob:none", f"--depth={depth}", "origin",
            f"refs/heads/main:{ref}")
        require(git(checkout, "rev-parse", ref) == before, "origin/main changed during checkout")
        if not missing:
            return
        # A lazy fetch of a single older commit cannot connect it across
        # a shallow boundary. The push may then resend its entire history.
        ancestry = git(checkout, "rev-list", ref).splitlines()
        require(len(ancestry) > previous, "Git restore could not reach the staged prerequisites")
        previous = len(ancestry)
        missing.difference_update(ancestry)
        if not missing:
            return
        require(git(checkout, "rev-parse", "--is-shallow-repository") == "true",
                "staged Git prerequisite is outside the selected main history")
        depth *= 8


def restore_step(job, index, step, pin, stack, local_ci_only):
    origin = github_origin(step["origin"])
    before = step["base"]
    bundle = job / f"{index}.bundle"
    require(digest(bundle) == pin, "staged Git bundle digest differs")
    checkout = Path(stack.enter_context(TemporaryDirectory(prefix=".restore-", dir=job)))
    git(checkout, "init", "--bare")
    git(checkout, "remote", "add", "origin", origin)
    _restore_base(checkout, bundle, before)
    # A thin bundle can reference a blob in the verified base. This
    # scratch repository has only the selected origin as its promisor.
    git(checkout, "fetch", "--no-tags", str(bundle), f"{STAGED_REF}:{STAGED_REF}", allow_promisor=True)
    require(git(checkout, "rev-parse", STAGED_REF) == step["commit"], "restored Git commit differs")
    git(checkout, "merge-base", "--is-ancestor", before, step["commit"])
    check_links(checkout, step, restoring=True)
    if local_ci_only:
        message = git(checkout, "show", "-s", "--format=%B", step["commit"])
        require(any(marker in message for marker in GITHUB_SKIP_MARKERS),
                "the selected GitHub tip needs a skip-CI marker for local qualification")
    return checkout


def _push_guard_header(step, source_ref):
    return (
        "#!/bin/sh\n"
        "IFS=' ' read -r source_ref source_oid remote_ref remote_oid || exit 1\n"
        f'[ "$source_ref" = "{source_ref}" ] && [ "$source_oid" = "{step["commit"]}" ] && '
        f'[ "$remote_ref" = "refs/heads/main" ] && [ "$remote_oid" = "{step["base"]}" ] || exit 1\n'
    )


def _push_guard_script(step, source_ref):
    return (_push_guard_header(step, source_ref)
            + "if IFS= read -r extra; then exit 1; fi\n"
            + child_push_guard(step["links"]))


def publish_step(job, step, checkout):
    # At delivery time every dependency must already be public.
    live = inspect_step(job, step, {})
    if live["status"] == "already_published":
        return live
    require(checkout is not None, "previously published step is no longer current")
    origin, before = live["origin"], live["before"]
    hooks = checkout / "publication-hooks"
    hooks.mkdir()
    hook = hooks / "pre-push"
    hook.write_text(_push_guard_script(step, STAGED_REF), encoding="ascii")
    hook.chmod(0o700)
    git(checkout, "config", "core.hooksPath", str(hooks))
    if urlsplit(origin).scheme in ("http", "https"):
        # Smart HTTP can request a thin pack even with --no-thin. Skip delta
        # search in this temporary repo so replaced blobs stay on the server.
        git(checkout, "config", "pack.window", "0")
    # The final remote read and checkout setup can overlap a retention decision.
    _require_active_plan(job)
    push_error = None
    try:
        git(checkout, "push", "--no-thin", "--porcelain", "origin", f"{STAGED_REF}:refs/heads/main",
            allow_promisor=True)
    except PublicationError as error:
        push_error = str(error)
    after = remote_main(checkout, origin)
    require(after == step["commit"], push_error or "remote readback differs from the selected commit")
    return {"origin": origin, "before": before, "after": after,
            "status": "present_after_push_error" if push_error else "published"}


def publish_git(state, inspect, coordination_lock=None, local_ci_only=False):
    if inspect or coordination_lock is None:
        lock_context = nullcontext()
    else:
        try:
            lock_context = open_record(coordination_lock)
        except (OSError, PublicationError):
            return [{"status": "publication_lock_unavailable"}]
    with lock_context as lock:
        if lock is not None:
            try:
                fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
                if not os.path.samestat(os.fstat(lock.fileno()), coordination_lock.lstat()):
                    return [{"status": "publication_lock_unavailable"}]
            except BlockingIOError:
                return [{"status": "waiting_for_publication_owner"}]
            except OSError:
                return [{"status": "publication_lock_unavailable"}]
        return drain_git_queue(state, inspect, local_ci_only)


def _verify_review_transport(step, row):
    """Reconcile saved Git porcelain and the historical pre-push check offline."""
    error = "saved review transport differs from the selected step"
    ref, output = row["source_ref"], row["push"]
    require(row["status"] == "published" and type(output) is str and output.strip()
            and type(ref) is str and ref.isascii() and re.fullmatch(r"refs/heads/[^:\x00-\x20\x7f]+", ref)
            and type(row["advertised_tip_guard_sha256"]) is str
            and DIGEST.fullmatch(row["advertised_tip_guard_sha256"]), error)
    try:
        start, end = (datetime.fromisoformat(row[k]) for k in ("started", "verified_utc"))
    except (TypeError, ValueError) as cause:
        raise PublicationError(error) from cause
    require(start.tzinfo is not None and end.tzinfo is not None and start <= end, error)

    # Local transports retained a descriptive line. Every GitHub review
    # handoff records exactly one ordinary fast-forward to main.
    if not urlsplit(row["origin"]).hostname and output.isprintable():
        return
    lines = output.split("\n")
    require(len(lines) == 3 and lines[0].startswith("To ") and lines[2] == "Done"
            and github_origin(lines[0][3:]) == row["origin"], error)
    update = re.fullmatch(r" \t([^:\t]+):refs/heads/main\t([0-9a-f]{4,40})\.\.([0-9a-f]{4,40})", lines[1])
    require(update and update[1] == ref
            and step["base"].startswith(update[2]) and not step["commit"].startswith(update[2])
            and step["commit"].startswith(update[3]) and not step["base"].startswith(update[3]), error)

    # Earlier review hooks checked the advertised pair and rejected extra
    # updates. Later hooks also checked each child pin during the push.
    # Reconstruct these as bytes only. Never execute saved receipt text.
    scripts = (_push_guard_script(step, ref), _push_guard_header(step, ref) + "! IFS= read -r extra\n")
    require(any(hashlib.sha256(script.encode("ascii")).hexdigest() == row["advertised_tip_guard_sha256"]
                for script in scripts), error)


def verify_published(job, plan, result):
    """A saved readback closes only the exact ordered steps it records."""
    require(type(result) is dict and set(result) == {"job", "steps"} and result["job"] == job.name
            and type(result["steps"]) is list and len(result["steps"]) == len(plan["steps"]),
            "saved Git publication does not match the staged plan")
    required = {"origin", "before", "after", "status"}
    # Detailed transport logs from earlier publishers carry the same four authoritative fields.
    detailed = required | {"advertised_tip_guard_sha256", "source_ref", "push", "started", "verified_utc"}
    # The three-repository publisher records role and process outcome in
    # addition to the ordered old and new commits. Accept its exact wire.
    transport = required | {"role", "returncode", "normal_fast_forward"}
    roles = {
        "ipfs_datasets_py.git": "Datasets",
        "hallucinate_app.git": "Hallucinate",
        "lift_coding.git": "Workspace",
    }
    for step, row in zip(plan["steps"], result["steps"]):
        require(type(row) is dict and set(row) in (required, detailed, transport)
                and row["origin"] == github_origin(step["origin"]) and row["after"] == step["commit"]
                and row["status"] in ("published", "present_after_push_error", "already_published")
                and row["before"] == (step["commit"] if row["status"] == "already_published" else step["base"]),
                "saved Git readback differs from the selected step")
        if set(row) == detailed:
            _verify_review_transport(step, row)
        elif set(row) == transport:
            repository = urlsplit(row["origin"]).path.rsplit("/", 1)[-1].lower()
            require(repository in roles and row["role"] == roles[repository]
                    and row["normal_fast_forward"] is True
                    and type(row["returncode"]) is int and row["returncode"] == 0
                    and row["status"] == "published",
                    "saved Git transport differs from the selected step")


def _has_receipt(job, plan):
    try:
        saved = read_json(job / "published.json")
    except FileNotFoundError:
        return False
    verify_published(job, plan, saved)
    return True


def _delivery_order(pending):
    """Order exact staged dependencies. The live preflight still decides readiness."""
    providers = defaultdict(set)
    consumers = defaultdict(set)
    for job, (plan, _) in pending.items():
        for step in plan["steps"]:
            providers[github_origin(step["origin"]), step["commit"]].add(job)
            for link in step["links"]:
                consumers[github_origin(link["origin"]), link["commit"]].add(job)

    # Preserve arrival order among peers. A pin needs its exact child first,
    # and must itself land before the next step advances that child again.
    graph = TopologicalSorter()
    for job in pending:
        graph.add(job)
    for job, (plan, _) in pending.items():
        for step in plan["steps"]:
            base = github_origin(step["origin"]), step["base"]
            graph.add(job, *providers[base], *consumers[base])
            for link in step["links"]:
                key = github_origin(link["origin"]), link["commit"]
                graph.add(job, *(providers[key] - {job}))

    try:
        graph.prepare()
    except CycleError:
        # No ordering satisfies every pin. Drain the independent chains and
        # leave the remaining plans to their normal live checks in arrival order.
        pass
    remaining = {job: rank for rank, job in enumerate(pending)}
    available = []
    while graph.is_active():
        for job in graph.get_ready():
            heapq.heappush(available, (remaining[job], job))
        _, job = heapq.heappop(available)
        del remaining[job]
        yield job
        graph.done(job)
    yield from remaining


def drain_git_queue(state, inspect, local_ci_only):
    outcomes = []
    pending = {}
    jobs = (state / "git-ready").glob("[0-9a-f]*")
    for job in sorted(jobs, key=lambda path: (path.lstat().st_mtime_ns, path.name)):
        if not DIGEST.fullmatch(job.name):
            continue
        outcome = {"job": job.name, "steps": []}
        try:
            plan = read_staged_git_plan(job)
            # A remote receipt cannot attest to the current state of the local backup.
            # Report damaged recovery inputs even for a job we will never push again.
            pins = verify_staged_copy(job, plan)
            if _has_receipt(job, plan):
                continue
            _require_active_plan(job)
            pending[job] = (plan, pins)
        except (OSError, ValueError, TypeError, KeyError, PublicationError) as error:
            outcome["blocker"] = str(error) if isinstance(error, PublicationError) else type(error).__name__
            outcomes.append(outcome)

    unconfirmed = set()
    pending_parent_pins = set()
    for job in pending if inspect else _delivery_order(pending):
        plan, pins = pending[job]
        awaiting = {}
        outcome = {"job": job.name, "steps": []}
        try:
            # A prior handoff may have spent time restoring and publishing.
            require(verify_staged_copy(job, plan) == pins, "staged Git bundle pins changed")
            if _has_receipt(job, plan):
                continue
            _require_active_plan(job)
            steps = plan["steps"]
            for step in steps:
                base = github_origin(step["origin"]), step["base"]
                require(base not in pending_parent_pins,
                        "an earlier parent delivery still needs this child commit for readback")
                require(base not in unconfirmed,
                        "a previous delivery of the selected base has no completion receipt")
                for link in step["links"]:
                    require((github_origin(link["origin"]), link["commit"]) not in unconfirmed,
                            "a previous delivery of the selected child has no completion receipt")
            # Earlier passes may have landed a step without saving a receipt.
            # If the retry itself loses its first read, leave those exact
            # tips available. A successful read rules out unlanded steps.
            if not inspect:
                awaiting.update((github_origin(step["origin"]), step) for step in steps)
            preview = inspect_steps(job, steps, awaiting=awaiting)
            if inspect:
                outcome["steps"] = preview
            else:
                # A stale parent, broken bundle or missing marker must not leave
                # a child published when we can detect the problem up front.
                with ExitStack() as stack:
                    checkouts = [
                        restore_step(job, index, step, pins[index], stack, local_ci_only)
                        if preview[index]["status"] == "ready" else None
                        for index, step in enumerate(steps)
                    ]
                    if len(steps) > 1:
                        require(inspect_steps(job, steps) == preview, "publication heads changed during restore")
                    for step, checkout in zip(steps, checkouts):
                        require(verify_staged_copy(job, plan) == pins, "staged Git bundle pins changed")
                        _require_active_plan(job)
                        awaiting[github_origin(step["origin"])] = step
                        outcome["steps"].append(publish_step(job, step, checkout))
                verify_published(job, plan, outcome)
                check_publication_tips(job, plan["steps"])
                require(verify_staged_copy(job, plan) == pins, "staged Git bundle pins changed")
                write_report(job / "published.json", outcome)
        except (OSError, ValueError, TypeError, KeyError, PublicationError) as error:
            outcome["blocker"] = str(error) if isinstance(error, PublicationError) else type(error).__name__
            # A push can land even if its readback failed. Leave the head
            # available for recovery from the remote on the next cycle.
            for origin, step in awaiting.items():
                unconfirmed.add((origin, step["commit"]))
                # A separate job may already have confirmed this child. Other
                # parents can pin it, but advancing it would prevent readback.
                pending_parent_pins.update(
                    (github_origin(link["origin"]), link["commit"]) for link in step["links"]
                )
        outcomes.append(outcome)
    return outcomes


def inspect_retained_git(state):
    """Report local custody for shelved selections without contacting their origins."""
    retained = state / "git-retained"
    try:
        try:
            mode = retained.lstat().st_mode
        except FileNotFoundError:
            return []
        require(stat.S_ISDIR(mode), "expected a retained Git directory")
        jobs = sorted(retained.iterdir())
    except (OSError, PublicationError) as error:
        blocker = str(error) if isinstance(error, PublicationError) else type(error).__name__
        return [{"status": "inventory_unavailable", "blocker": blocker}]

    outcomes = []
    for job in jobs:
        if not DIGEST.fullmatch(job.name):
            continue
        row = {"job": job.name}
        try:
            plan = read_staged_git_plan(job)
            row["steps"] = [{"origin": github_origin(step["origin"]), "base": step["base"],
                             "commit": step["commit"]} for step in plan["steps"]]
            verify_staged_copy(job, plan)
            row["publication_receipt"] = "verified_saved" if _has_receipt(job, plan) else "not_present"
            row["status"] = "local_copy_verified"
        except OSError as error:
            row.update(status="unavailable", blocker=type(error).__name__)
        except (ValueError, TypeError, KeyError, PublicationError) as error:
            blocker = str(error) if isinstance(error, PublicationError) else type(error).__name__
            row.update(status="invalid", blocker=blocker)
        outcomes.append(row)
    return outcomes


def _inventory_registrations(path, status):
    try:
        mode = (path / ".gitmodules").lstat().st_mode
    except FileNotFoundError:
        # The checkout can omit a tracked file even with a clean status
        # (skip-worktree). A staged removal no longer appears in the index.
        if status is not None:
            removed = any(line[3:] == ".gitmodules" or line[3:].startswith(".gitmodules -> ")
                          for line in status)
            require(not removed and not git(path, "ls-files", "--", ".gitmodules"),
                    "missing tracked registration")
        return ()
    require(stat.S_ISREG(mode), "expected a regular submodule registration")
    config = git(path, "config", "--no-includes", "--null", "-f", ".gitmodules", "--list")
    return _registrations_by_path(config)


def _mark_submodules_unavailable(row, name=None):
    if "submodules" not in row.setdefault("unavailable", []):
        row["unavailable"].append("submodules")
    if name is not None:
        row.setdefault("unreadable_submodules", []).append(name)


def _linked_worktrees(workspace, common, checkout, fields, *, workspace_links, temporary_links):
    """Select allowed registrations from Git's NUL-framed records."""
    selected = {}
    for record in "\0".join(fields).split("\0\0"):
        first, *details = record.split("\0")
        if not first.startswith("worktree ") or "bare" in details:
            continue
        path = Path(first.removeprefix("worktree "))
        if path.is_relative_to(workspace):
            root = workspace if workspace_links else None
        elif temporary_links and path.is_relative_to(TEMPORARY_WORKTREE_ROOT):
            root = TEMPORARY_WORKTREE_ROOT
        else:
            root = None
        if (root is None or path in (root, common, checkout)
                or ".git" in path.relative_to(root).parts
                or any(line == "prunable" or line.startswith("prunable ") for line in details)):
            continue
        selected[path] = details
    return selected


def _linked_checkout_owner(path, common, *, temporary=False):
    """Check both directions of the worktree registration, including the private index."""
    require(path.resolve(strict=True) == path and stat.S_ISREG((path / ".git").lstat().st_mode),
            "linked checkout path changed")
    require(not temporary or path.lstat().st_uid == os.getuid(),
            "temporary linked checkout belongs to a different user")
    identity = git(path, "rev-parse", "--path-format=absolute", "--git-common-dir",
                   "--show-toplevel", "--absolute-git-dir", "--is-inside-work-tree")
    prefix = f"{common}\n{path}\n"
    require(identity.startswith(prefix) and identity.endswith("\ntrue"),
            "linked checkout belongs to another repository")
    admin = Path(identity.removeprefix(prefix).removesuffix("\ntrue"))
    require(admin.parent == common / "worktrees" and admin.resolve(strict=True) == admin,
            "expected a per-worktree Git directory")
    with open_record(admin / "gitdir") as stream:
        marker = os.fsdecode(stream.read().removesuffix(b"\n"))
    require(Path(os.path.normpath(admin / marker)) == path / ".git",
            "worktree index belongs to another checkout")
    return admin


def _indexed_gitlinks(path):
    """Read staged gitlinks even when the checkout omits .gitmodules."""
    entries = git(path, "-c", "core.fsmonitor=false", "ls-files", "--stage", "-z")
    return {entry.split("\t", 1)[1] for entry in entries.split("\0") if entry.startswith("160000 ")}


def _removed_gitlinks(path, owner):
    """Find submodule checkouts that may still exist after a staged deletion or type change."""
    try:
        # Inspect just the staged delta, even when the user hides submodule
        # changes. Disabling rename detection gives one NUL-framed path per row.
        raw = git(path, "-c", "core.fsmonitor=false", "diff", "--cached", "--raw", "-z",
                  "--no-renames", "--no-ext-diff", "--ignore-submodules=none", "--diff-filter=DT", "--")
        if not raw:
            return set()
        fields = raw.removesuffix("\0").split("\0")
        require(raw.endswith("\0") and len(fields) % 2 == 0, "incomplete staged deletion list")
        return {name for meta, name in zip(fields[::2], fields[1::2]) if meta.startswith(":160000 ")}
    except (OSError, PublicationError):
        _mark_submodules_unavailable(owner)
        return set()


def _index_version(admin):
    """Git can replace the index without changing the worktree HEAD or branch."""
    try:
        entry = (admin / "index").lstat()
    except FileNotFoundError:
        return None  # A new worktree can start without a populated index.
    require(stat.S_ISREG(entry.st_mode), "expected a regular checkout index")
    return entry.st_dev, entry.st_ino, entry.st_size, entry.st_mtime_ns, entry.st_ctime_ns


def _checkout_snapshot(path):
    # The first checkout of a store may itself use a per-worktree index.
    try:
        admin = Path(git(path, "rev-parse", "--absolute-git-dir"))
        index = _index_version(admin)
        # Updating a ref can change the base for status and staged removals
        # without touching the index. Read the commit and current branch.
        head = git(path, "rev-parse", "--revs-only", "HEAD", "--symbolic-full-name", "HEAD")
        if not head:
            # A new branch can have a name but no first commit.
            head = git(path, "symbolic-ref", "HEAD")
        return admin, index, head
    except (OSError, PublicationError):
        return None


def _linked_checkout_status(path, common, details, row, *, temporary=False):
    """Match the listed repository and HEAD before reporting any local edits."""
    owner = _linked_checkout_owner(path, common, temporary=temporary)
    version = _index_version(owner)
    links = [] if temporary else sorted(_indexed_gitlinks(path) | _removed_gitlinks(path, row))
    raw = git(path, "-c", "core.fsmonitor=false", "status", "--porcelain=v2", "--branch", "-z",
              "--no-ahead-behind", "--no-renames", "--ignore-submodules=dirty", "--untracked-files=normal")
    require(_linked_checkout_owner(path, common, temporary=temporary) == owner,
            "linked checkout changed during status")
    fields = raw.rstrip("\0").split("\0")
    head = next((line[5:] for line in details if line.startswith("HEAD ")), "")
    branch = next((line.removeprefix("branch refs/heads/") for line in details
                   if line.startswith("branch refs/heads/")), "(detached)")
    oid = "(initial)" if head and not head.strip("0") else head
    require(head and f"# branch.oid {oid}" in fields and f"# branch.head {branch}" in fields,
            "linked checkout revision changed")
    return [field for field in fields if not field.startswith("# ")], links, (owner, version)


_INVENTORY_COMMANDS = {
    "branches": ("for-each-ref", "--format=%(objectname) %(refname:lstrip=2)", "refs/heads"),
    "worktrees": ("worktree", "list", "--porcelain", "-z"),
    "local_status": ("status", "--porcelain", "--ignore-submodules=dirty", "--untracked-files=normal"),
}


def _inventory_records(path, field):
    try:
        raw = git(path, *_INVENTORY_COMMANDS[field])
    except (OSError, PublicationError):
        return None
    # Other Unicode line separators can appear inside a ref or a path.
    if field == "worktrees":
        return raw.rstrip("\0").split("\0") if raw else []
    return raw.split("\n") if raw else []


def _recheck_inventory_records(row, field):
    """Keep the opening observation and identify an unstable recovery list."""
    closing = _inventory_records(Path(row["checkout"]), field)
    if closing != row[field]:
        row.setdefault("unavailable", []).append(field)
        row["closing_" + field] = closing
    return closing


def _inventory_linked_status(workspace, common, row, *, workspace_links, temporary_links):
    """Save checkout observations and return gitlinks from confirmed indexes."""
    checkout = Path(row["checkout"])
    selected = {}
    if row["origin"]:
        selected = _linked_worktrees(workspace, common, checkout, row["worktrees"],
                                     workspace_links=workspace_links, temporary_links=temporary_links)
    if not selected:
        # The first registration can appear while the main checkout is read.
        _recheck_inventory_records(row, "worktrees")
        return []
    statuses = row["linked_status"] = {}
    children, indexes = {}, {}
    for path, details in selected.items():
        try:
            statuses[str(path)], children[path], indexes[path] = _linked_checkout_status(
                path, common, details, row, temporary=not path.is_relative_to(workspace))
        except (OSError, RuntimeError, PublicationError):
            statuses[str(path)] = None

    # An agent can advance a branch or detach the checkout during status.
    closing = _recheck_inventory_records(row, "worktrees")
    current = _linked_worktrees(workspace, common, checkout, closing or [],
                                workspace_links=workspace_links, temporary_links=temporary_links)
    for path, details in selected.items():
        if current.get(path) != details:
            statuses[str(path)] = None
        elif path in indexes:
            # The gitlink reads and status must describe the same staging area,
            # including when a peer stages another child during the final list.
            owner, version = indexes[path]
            try:
                if _index_version(owner) != version:
                    statuses[str(path)] = None
            except (OSError, PublicationError):
                statuses[str(path)] = None
    if current != selected or None in statuses.values():
        row.setdefault("unavailable", []).append("linked_status")
    return [path / name for path, names in children.items() if statuses[str(path)] is not None for name in names]


def inventory(workspace, *, include_registered_tmp_worktrees=False, include_nested_project_worktrees=False):
    """Keep independent observations even if one checkout has an unreadable index."""
    require(type(include_registered_tmp_worktrees) is bool, "include_registered_tmp_worktrees must be a boolean")
    require(type(include_nested_project_worktrees) is bool, "include_nested_project_worktrees must be a boolean")
    try:
        workspace = workspace.resolve(strict=True)
    except (OSError, RuntimeError) as error:
        raise PublicationError("cannot resolve the configured workspace") from error
    result, pending, seen = [], [(workspace, None, None)], set()
    # Visit the primary registrations first. A linked submodule can
    # share a Git directory with a primary checkout found later.
    indexed_modules = []
    while pending or indexed_modules:
        if pending:
            path, owner, registration = pending.pop()
        else:
            path, owner = indexed_modules.pop()
            registration = str(path.relative_to(workspace))
            try:
                if path.resolve(strict=True) != path:
                    continue
                (path / ".git").lstat()
            except (FileNotFoundError, NotADirectoryError):
                continue  # No checkout remains at this path.
            except (OSError, RuntimeError):
                _mark_submodules_unavailable(owner, registration)
                continue
        try:
            # A child without a Git marker can resolve to the enclosing
            # repository. An unreadable marker indicates a partial scan.
            if git(path, "rev-parse", "--is-inside-work-tree", "--show-prefix") != "true":
                if owner is not None:
                    try:
                        (path / ".git").lstat()
                    except FileNotFoundError:
                        continue
                raise PublicationError("expected a Git worktree root")
            common = Path(git(path, "rev-parse", "--path-format=absolute", "--git-common-dir"))
            common = common.resolve(strict=True)
        except (OSError, RuntimeError, PublicationError) as error:
            if owner is None:
                raise PublicationError("cannot read the configured Git workspace") from error
            _mark_submodules_unavailable(owner, registration)
            continue
        if common in seen:
            continue
        seen.add(common)
        row = {"checkout": str(path)}
        try:
            row["origin"] = github_origin(git(path, "remote", "get-url", "--push", "origin"))
        except (OSError, PublicationError):
            row["origin"] = None

        opening = _checkout_snapshot(path)
        for field in _INVENTORY_COMMANDS:
            row[field] = _inventory_records(path, field)
            if row[field] is None:
                row.setdefault("unavailable", []).append(field)
        try:
            registrations = _inventory_registrations(path, row["local_status"])
        except (OSError, PublicationError):
            _mark_submodules_unavailable(row)
            registrations = ()
        # Registration and index can change independently. Retain readable
        # stores from either source and flag the incomplete registration.
        unregistered = set()
        try:
            unregistered = _indexed_gitlinks(path).difference(registrations)
        except (OSError, PublicationError):
            _mark_submodules_unavailable(row)
        else:
            if unregistered:
                _mark_submodules_unavailable(row)
        removed = _removed_gitlinks(path, row).difference(registrations)
        if row["worktrees"] is not None:
            workspace_links = include_nested_project_worktrees or owner is None or owner["checkout"] == str(workspace)
            for child in _inventory_linked_status(workspace, common, row, workspace_links=workspace_links,
                                                  temporary_links=include_registered_tmp_worktrees):
                indexed_modules.append((child, row))
        if row["branches"] is not None:
            _recheck_inventory_records(row, "branches")
        if opening is None or _checkout_snapshot(path) != opening:
            # Preserve independent registrations and refs. Staged paths
            # and local status require a stable HEAD and index.
            if row["local_status"] is not None:
                row["local_status"] = None
                row.setdefault("unavailable", []).append("local_status")
            _mark_submodules_unavailable(row)
        else:
            indexed_modules.extend((path / name, row) for name in sorted(unregistered))
            indexed_modules.extend((path / name, row) for name in sorted(removed))
        for name in registrations:
            try:
                child = (path / name).resolve(strict=True)
            except FileNotFoundError:
                continue  # An uninitialized submodule need not have a directory.
            except (OSError, RuntimeError):  # Symlink loops on older Python.
                _mark_submodules_unavailable(row, name)
                continue
            if child.is_relative_to(workspace):
                pending.append((child, row, name))
        result.append(row)
    return result


def save_inventory(state, workspace, *, include_registered_tmp_worktrees=False,
                   include_nested_project_worktrees=False):
    repos = inventory(workspace, include_registered_tmp_worktrees=include_registered_tmp_worktrees,
                      include_nested_project_worktrees=include_nested_project_worktrees)
    raw = json_bytes(repos)
    sha256 = hashlib.sha256(raw).hexdigest()
    folder = state / "inventories"
    folder.mkdir(exist_ok=True)
    path = folder / f"{sha256}.json"
    if not path.exists():
        write_report(path, repos)
    require(digest(path) == sha256, "stored Git inventory differs from the observed snapshot")
    linked = [entries for repo in repos for entries in repo.get("linked_status", {}).values()]
    return {"path": str(path), "sha256": sha256, "repository_stores": len(repos),
            "linked_checkouts": len(linked),
            "linked_with_changes": sum(bool(entries) for entries in linked),
            "linked_unavailable": linked.count(None),
            "owned_origins": len({repo["origin"] for repo in repos if repo["origin"]}),
            "incomplete_stores": sum("unavailable" in repo for repo in repos),
            "branch_refs": sum(len(repo["branches"] or ()) for repo in repos),
            "worktree_entries": sum(line.startswith("worktree ") for repo in repos
                                    for line in repo["worktrees"] or ())}


def _configured_git_queue(state, config, inspect):
    git_lock = Path(config["git_publication_lock"]) if "git_publication_lock" in config else None
    require(git_lock is None or (git_lock.is_absolute() and not git_lock.is_relative_to("/tmp")),
            "the shared Git publication lock must use a durable absolute path")
    local_ci_only = config.get("local_ci_only", False)
    require(type(local_ci_only) is bool, "local_ci_only must be a boolean")
    try:
        queue = (state / "git-ready").lstat()
    except FileNotFoundError:
        pass  # A new installation has no Git queue until the first handoff.
    else:
        require(stat.S_ISDIR(queue.st_mode), "expected a Git staging directory")
    return publish_git(state, inspect, git_lock, local_ci_only=local_ci_only)


def _configured_hub_queue(state, config, inspect):
    from hf_publish import run_pending_hub

    publisher = Path(config["hub_publisher"])
    require(digest(publisher) == config["hub_publisher_sha256"], "maintained Hub publisher bytes changed")
    return run_pending_hub(Path(config["hub_state"]), publisher, inspect=inspect)


def main():
    os.umask(0o077)
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--state", type=Path, default=HOME / "state")
    parser.add_argument("--config", type=Path, default=CONFIG)
    commands = parser.add_subparsers(dest="command", required=True)
    commands.add_parser("stage-git").add_argument("manifest", type=Path)
    commands.add_parser("run").add_argument("--inspect", action="store_true")
    args = parser.parse_args()
    state = args.state.resolve()
    require(not state.is_relative_to("/tmp"), "publication state requires durable storage")
    state.mkdir(parents=True, exist_ok=True)
    if args.command == "stage-git":
        print(stage_git(state, args.manifest))
        return
    with (state / "publication.lock").open("a") as lock:
        try:
            fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        except BlockingIOError:
            print("The publication queue already has a running owner.")
            return
        config = read_json(args.config)
        shared = {"workspace", "hub_state", "hub_publisher", "hub_publisher_sha256"}
        require(type(config) is dict and shared <= config.keys(),
                "incomplete publication configuration")
        now = datetime.now(UTC).strftime("%Y%m%dT%H%M%S.%fZ")
        reports = state / "runs"
        reports.mkdir(exist_ok=True)
        report = {"time_utc": now, "inspect": args.inspect}
        # Preserve the independent destination and the inventory even if a
        # queue is unavailable. Keep the service failure visible after saving.
        failed = False
        for name, process in (("github", _configured_git_queue), ("huggingface", _configured_hub_queue)):
            try:
                report[name] = process(state, config, args.inspect)
            except (ImportError, OSError, KeyError, TypeError, ValueError, PublicationError) as error:
                reason = str(error) if isinstance(error, PublicationError) else type(error).__name__
                report[name] = [{"status": "queue_unavailable", "blocker": reason}]
                failed = True
        report["github_retained"] = inspect_retained_git(state)
        try:
            report["git_inventory"] = save_inventory(
                state, Path(config["workspace"]),
                include_registered_tmp_worktrees=config.get("include_registered_tmp_worktrees", False),
                include_nested_project_worktrees=config.get("include_nested_project_worktrees", False))
        except (OSError, KeyError, TypeError, ValueError, PublicationError) as error:
            report["git_inventory"] = {"blocker": str(error) if isinstance(error, PublicationError)
                                       else type(error).__name__}
        path = reports / f"{now}.json"
        write_report(path, report)
        print(path)
        if failed:
            raise SystemExit(1)


if __name__ == "__main__":
    main()
