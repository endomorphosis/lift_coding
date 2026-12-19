"""Exercise reusable role maps and the real filesystem registry with no network access."""

import json
import os
import shutil
import subprocess
import sys
import tempfile
import unittest
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

from scripts import autoformalization_handoff as jobs
from scripts import autoformalization_versions as av


class HandoffTests(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.root = Path(temp.name).resolve()
        self.store = av.Versions(self.root / "registry")
        self.script = Path(jobs.__file__).resolve()
        self.recipe = {
            "inputs": {
                "corpus": {"name": "project/source", "kind": "file"},
                "trainer": {"name": "project/trainer", "kind": "git"},
            },
            "outputs": {
                "weights": {
                    "name": "models/{shard}/weights",
                    "kind": "file",
                    "path": "weights.json",
                },
                "metrics": {
                    "name": "models/{shard}/metrics",
                    "kind": "file",
                    "path": "logs/stats.json",
                },
            },
        }
        self.source = self.root / "spaces $ and 'characters.txt"
        self.source.write_text("revision one\n")
        self.install("project/source", "file", self.source)
        self.install("project/trainer", "git", "a" * 40)

    def install(self, name, kind, value):
        ticket = self.store.ticket([], [name], agent="upstream")
        self.store.publish(ticket, {name: av.describe(kind, value)})

    def prepare(self, directory, shard="17"):
        return jobs.prepare(
            self.store, self.recipe, self.root / directory, agent="worker", shard=shard
        )

    @staticmethod
    def finish(directory, payload):
        (directory / "weights.json").write_text(payload)
        (directory / "logs").mkdir()
        (directory / "logs/stats.json").write_text("{}")

    def test_clean_shell_handoff_with_pinned_input_roles(self):
        spec = self.root / "roles.json"
        spec.write_bytes(av.encode(self.recipe))
        cli = [sys.executable, "-BIS", str(self.script), "--store", str(self.store.root)]
        dest = self.root / "run with spaces"
        subprocess.run(
            cli + ["prepare", str(spec), str(dest), "--agent", "first", "--shard", "17"],
            cwd=self.root,
            env={},
            check=True,
            capture_output=True,
        )
        handoff = dest / "handoff.json"
        # The consumer needs only a JSON reader and the path to its own handoff.
        packet = json.loads(handoff.read_bytes())
        self.assertEqual(
            Path(packet["inputs"]["corpus"]["path"]).read_bytes(), self.source.read_bytes()
        )
        self.assertEqual(packet["inputs"]["trainer"]["commit"], "a" * 40)
        self.assertEqual(packet["outputs"]["metrics"]["path"], str(dest / "logs/stats.json"))
        self.assertNotIn("environ", packet)
        self.finish(dest, "model")
        result = subprocess.run(
            cli + ["publish", str(handoff)], cwd=self.root, env={}, capture_output=True, check=True
        )
        wanted = {"models/17/weights", "models/17/metrics"}
        self.assertEqual(set(json.loads(result.stdout)), wanted)
        self.assertEqual(self.store.snapshot()["updated"], sorted(wanted))
        for name in wanted:
            self.assertEqual(self.store.resolve(name)["inputs"], packet["ticket"]["inputs"])

    def test_disjoint_workers_and_conflicting_writers(self):
        a = self.prepare("a")
        b = self.prepare("b", "18")
        conflict = self.prepare("other")
        for path in (a, b, conflict):
            self.finish(path.parent, path.parent.name)
        versions = jobs.publish(self.store, b)
        jobs.publish(self.store, a)
        tip = self.store.snapshot()
        self.assertEqual(jobs.publish(self.store, b), versions)
        self.assertEqual(tip, self.store.snapshot())
        with self.assertRaises(av.Conflict):
            jobs.publish(self.store, conflict)
        self.assertEqual(tip, self.store.snapshot())

    def test_independent_processes_publish_in_parallel(self):
        work = [self.prepare("worker-" + key, key) for key in ("a", "a2", "b", "c", "d")]
        work.append(self.prepare("racing-b", "b"))
        for path in work:
            self.finish(path.parent, path.parent.name)

        def publish(path):
            return subprocess.run(
                [sys.executable, "-BIS", self.script, "--store", self.store.root, "publish", path],
                cwd=self.root,
                env={},
                capture_output=True,
                timeout=30,
            )

        with ThreadPoolExecutor(max_workers=6) as pool:
            results = list(pool.map(publish, work))
        self.assertEqual(sum(r.returncode == 0 for r in results), 5)
        (failure,) = [r for r in results if r.returncode]
        self.assertIn(b"versions advanced", failure.stderr)
        for shard in ("a", "a2", "b", "c", "d"):
            base = "models/" + shard
            left, right = [self.store.resolve(base + "/" + role) for role in ("weights", "metrics")]
            self.assertEqual(left["inputs"], right["inputs"])
            root = Path(left["artifact"]["path"]).parent
            self.assertEqual(Path(right["artifact"]["path"]).parents[1], root)

    def test_job_survives_registry_restore_without_rebinding(self):
        p = self.prepare("working")
        checkpoint = self.root / "archive.json"
        receipt = self.store.backup(checkpoint)
        restored = av.Versions(self.root / "restored")
        restored.restore(checkpoint, receipt["sha256"])
        self.finish(p.parent, "new")
        one = jobs.publish(restored, p)
        self.assertEqual(jobs.publish(restored, p), one)
        self.assertEqual(
            set(jobs.status(restored, p)["changed_outputs"]),
            {"models/17/weights", "models/17/metrics"},
        )
        self.assertEqual(jobs.status(self.store, p)["changed_outputs"], [])

    def test_previous_checkpoint_can_be_an_input_and_an_output(self):
        self.recipe["inputs"]["parent"] = dict(name="models/{shard}/weights", kind="file")
        self.install("models/17/weights", "file", self.source)
        prior = self.store.resolve("models/17/weights")
        path = self.prepare("next")
        self.finish(path.parent, "next")
        jobs.publish(self.store, path)
        latest = self.store.resolve("models/17/weights")
        self.assertEqual(latest["previous"], prior["id"])
        self.assertEqual(latest["inputs"]["models/17/weights"], prior["id"])
        self.assertEqual(jobs.open_handoff(self.store, path)["inputs"]["parent"], prior["artifact"])

    def test_new_input_blocks_stale_result_but_preserves_pinned_bytes(self):
        path = self.prepare("first")
        self.finish(path.parent, "weights")
        other = self.root / "other"
        other.write_text("two")
        self.install("project/source", "file", other)
        packet = jobs.open_handoff(self.store, path)
        self.assertEqual(packet["inputs"]["corpus"]["path"], str(self.source))
        self.assertEqual(jobs.status(self.store, path)["changed_inputs"], ["project/source"])
        with self.assertRaises(av.Conflict):
            jobs.publish(self.store, path)
        self.assertNotIn("models/17/weights", self.store.snapshot()["heads"])
        second = self.prepare("second")
        self.assertEqual(
            jobs.open_handoff(self.store, second)["inputs"]["corpus"]["path"], str(other)
        )

    def test_incomplete_outputs_and_source_drift_are_atomic(self):
        p = self.prepare("run")
        (p.parent / "weights.json").write_text("one")
        old = self.store.snapshot()
        with self.assertRaises(FileNotFoundError):
            jobs.publish(self.store, p)
        self.assertEqual(self.store.snapshot(), old)
        self.finish(p.parent, "one")
        self.source.write_text("mutated in place")
        with self.assertRaisesRegex(ValueError, "drift"):
            jobs.publish(self.store, p)
        self.assertEqual(self.store.snapshot(), old)

    def test_wrong_kind_and_invalid_recipe_leave_no_directory(self):
        self.recipe["inputs"]["corpus"]["kind"] = "git"
        with self.assertRaisesRegex(ValueError, "kind"):
            self.prepare("a")
        self.assertFalse((self.root / "a").exists())
        self.recipe["inputs"]["corpus"]["kind"] = "file"
        for bad in ("", "x/y", ".", "..", "$HOME", "{shard}", "a;true", "x "):
            with self.subTest(bad=bad), self.assertRaises(ValueError):
                self.prepare("a", bad)
        for bad in (
            "/etc/passwd",
            ".",
            "a/../../a",
            "a/.",
            "a//b",
            "handoff.json",
            "logs/stats.json",
        ):
            self.recipe["outputs"]["weights"]["path"] = bad
            with self.subTest(bad=bad), self.assertRaises(ValueError):
                self.prepare("a")
        self.assertFalse((self.root / "a").exists())

    def test_no_output_redirection_or_directory_reuse(self):
        p = self.prepare("run")
        with self.assertRaises(FileExistsError):
            self.prepare("run")
        self.finish(p.parent, "model")
        (p.parent / "weights.json").unlink()
        (p.parent / "weights.json").symlink_to(self.source)
        with self.assertRaisesRegex(ValueError, "redirect"):
            jobs.publish(self.store, p)
        moved = self.root / "moved"
        p.parent.rename(moved)
        shutil.copytree(moved, p.parent)
        with self.assertRaisesRegex(ValueError, "directory"):
            jobs.open_handoff(self.store, p)

    def test_edited_roles_and_rehashed_input_substitution_are_rejected(self):
        p = self.prepare("run")
        doc = json.loads(p.read_bytes())
        doc["inputs"]["corpus"]["path"] = "/wrong"
        p.write_bytes(av.encode(doc))
        with self.assertRaisesRegex(ValueError, "changed"):
            jobs.open_handoff(self.store, p)
        doc.pop("sha256")
        doc["sha256"] = av.sha(av.encode(doc))
        p.write_bytes(av.encode(doc))
        with self.assertRaisesRegex(ValueError, "bindings"):
            jobs.open_handoff(self.store, p)

    def test_recipe_without_shard_and_git_output(self):
        recipe = {
            "inputs": {},
            "outputs": {"commit": {"name": "project/checked", "kind": "git", "path": "tip.txt"}},
        }
        p = jobs.prepare(self.store, recipe, self.root / "git", agent="publisher")
        (p.parent / "tip.txt").write_text("short")
        with self.assertRaises(ValueError):
            jobs.publish(self.store, p)
        (p.parent / "tip.txt").write_text("9" * 40 + "\n")
        jobs.publish(self.store, p)
        self.assertEqual(self.store.resolve("project/checked")["artifact"]["commit"], "9" * 40)
        with self.assertRaises(ValueError):
            jobs.prepare(self.store, recipe, self.root / "again", agent="publisher", shard="extra")

    def test_no_shell_interpolation_or_duplicate_field_coercion(self):
        recipe = self.root / "bad.json"
        recipe.write_text('{"inputs":{},"outputs":{},"outputs":{}}')
        env = dict(os.environ, HOME=str(self.root))
        cli = [
            sys.executable,
            "-BIS",
            str(self.script),
            "prepare",
            str(recipe),
            "job",
            "--agent",
            "a",
        ]
        result = subprocess.run(cli, cwd=self.root, env=env, capture_output=True)
        self.assertNotEqual(result.returncode, 0)
        self.assertIn(b"duplicate JSON field", result.stderr)
        self.assertFalse((self.root / "job").exists())
        self.recipe["outputs"]["weights"]["name"] = "a/{shard}/$(whoami)"
        with self.assertRaises(ValueError):
            self.prepare("unsafe")
