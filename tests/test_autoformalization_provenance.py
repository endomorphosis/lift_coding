"""Focused provenance, concurrent publication, payload drift and recovery controls."""

import subprocess
import sys
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

from scripts import autoformalization_provenance as pv
from scripts import autoformalization_versions as av


class ProvenanceTests(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.root = Path(tmp.name)
        self.store = av.Versions(self.root / "store")

    def publish(self, key, artifact, *parents):
        ticket = self.store.ticket(list(parents), [key], agent="agent-private")
        return self.store.publish(ticket, {key: artifact})[key]

    def commit(self, key, value, *parents):
        return self.publish(key, av.describe("git", value * 40), *parents)

    def test_two_versions_of_one_input_across_workers(self):
        first = self.commit("data", "a")
        left = self.commit("left", "b", "data")
        second = self.commit("data", "c")
        right = self.commit("right", "d", "data")
        view = pv.provenance(self.store, ["right", "left"])
        self.assertEqual(view, pv.provenance(self.store, ["left", "right"]))
        self.assertEqual(view["targets"], {"right": right, "left": left})
        self.assertEqual(view["newer_at_snapshot"], {"data": second})
        self.assertEqual(view["records"][left]["inputs"], {"data": first})
        self.assertEqual(view["records"][right]["inputs"], {"data": second})
        self.assertEqual(set(view["records"]), {first, left, second, right})

    def test_indirect_drift_and_return_to_same_bytes(self):
        earlier = self.commit("index", "a")
        self.commit("model", "b", "index")
        self.commit("checks", "c", "model")
        old = self.store.snapshot()["id"]
        self.commit("index", "d")
        current = self.commit("index", "a")
        self.assertNotEqual(current, earlier)
        with self.assertRaisesRegex(av.Conflict, "index"):
            pv.provenance(self.store, ["checks"], require_current=True)
        previous = pv.provenance(self.store, ["checks"], at=old, require_current=True)
        self.assertEqual(previous["newer_at_snapshot"], {})
        self.assertIn(earlier, previous["records"])
        self.assertNotIn(current, previous["records"])

    def test_no_agent_paths_or_unrelated_records(self):
        src = self.root / "sensitive-local-name"
        src.write_bytes(b"private-body")
        self.commit("unrelated", "a")
        self.publish("root", av.describe("directory", self.root))
        self.publish("fit", av.describe("file", src), "root")
        self.commit("sibling", "b", "fit")
        data = av.encode(pv.provenance(self.store, ["fit"]))
        for word in (
            b"private",
            b"sensitive-local-name",
            b"inode",
            b"device",
            b"sibling",
            b"unrelated",
            b"path",
            str(self.root).encode(),
        ):
            self.assertNotIn(word, data)
        self.assertIn(av.sha(src.read_bytes()).encode(), data)

    def test_no_implied_history_edge(self):
        old = self.commit("old-input", "1")
        old_result = self.commit("result", "2", "old-input")
        latest = self.commit("result", "3")
        data = pv.provenance(self.store, ["result"])
        self.assertEqual(set(data["records"]), {latest})
        self.assertNotIn(old, data["records"])
        self.assertNotIn(old_result, data["records"])

    def test_snapshot_read_once_during_publication(self):
        before = self.commit("choices", "a")
        self.commit("checked", "b", "choices")
        snapshot = self.store.snapshot()["id"]
        original = self.store.version

        def advance(name, ref):
            if name == "checked":
                self.commit("choices", "c")
            return original(name, ref)

        with patch.object(self.store, "version", side_effect=advance):
            data = pv.provenance(self.store, ["checked"], require_current=True)
        self.assertEqual(data["snapshot"], snapshot)
        self.assertIn(before, data["records"])
        self.assertNotEqual(self.store.snapshot()["id"], snapshot)

    def test_edited_source_fails_closed_only_when_checking_artifacts(self):
        path = self.root / "input"
        path.write_bytes(b"original")
        self.publish("data", av.describe("file", path))
        self.commit("task", "c", "data")
        view = pv.provenance(self.store, ["task"], check=True)
        path.write_bytes(b"modified")
        self.assertEqual(view, pv.provenance(self.store, ["task"]))
        with self.assertRaisesRegex(ValueError, "drift"):
            pv.verify(self.store, av.encode(view), av.sha(av.encode(view)), check=True)

    def test_recovery_from_saved_snapshot_after_new_commits(self):
        self.commit("map", "1")
        self.commit("output", "2", "map")
        data = av.encode(pv.provenance(self.store, ["output"]))
        self.commit("output", "3")
        backup = self.root / "registry.json"
        self.store.backup(backup)
        copy = av.Versions(self.root / "reopened")
        copy.restore(backup, av.sha(backup.read_bytes()))
        self.assertEqual(av.encode(pv.verify(copy, data, av.sha(data))), data)

    def test_modified_history_and_false_hash_refused(self):
        self.commit("train", "a")
        latest = self.commit("run", "b", "train")
        view = pv.provenance(self.store, ["run"])
        correct = av.sha(av.encode(view))
        view["records"][latest]["inputs"].clear()
        data = av.encode(view)
        with self.assertRaisesRegex(ValueError, "digest"):
            pv.verify(self.store, data, correct)
        with self.assertRaisesRegex(ValueError, "dependencies"):
            pv.verify(self.store, data, av.sha(data))

    def test_invalid_targets_and_missing_snapshot(self):
        self.commit("map", "d")
        for args in ([], ["map", "map"], ["bogus"], ["../tmp"]):
            with self.subTest(args=args), self.assertRaises((ValueError, KeyError)):
                pv.provenance(self.store, args)
        data = av.encode(dict(pv.provenance(self.store, ["map"]), snapshot=None))
        with self.assertRaisesRegex(ValueError, "snapshot"):
            pv.verify(self.store, data, av.sha(data))

    def test_bad_public_fields_refused(self):
        for artifact in [
            {"kind": "file", "sha256": "/private/path", "bytes": 0},
            {"kind": "file", "sha256": "a" * 64, "bytes": True},
            {"kind": "git", "commit": "/private/path"},
        ]:
            with self.assertRaises(ValueError):
                pv._public(artifact)

    def test_diamond_payload_checked_once(self):
        self.commit("shared", "a")
        self.commit("left", "b", "shared")
        self.commit("right", "c", "shared")
        with patch.object(av, "check_artifact", wraps=av.check_artifact) as checker:
            pv.provenance(self.store, ["left", "right"], check=True)
        self.assertEqual(checker.call_count, 3)

    def test_cli_create_verify_and_no_clobber(self):
        self.commit("selected", "a")
        dest = self.root / "result.json"

        def cli(*args):
            return subprocess.run(
                [sys.executable, "-BIS", pv.__file__, "--store", self.store.root, *args],
                env={"HOME": str(self.root)},
                cwd=self.root,
                capture_output=True,
                timeout=15,
            )

        made = cli("selected", "--out", dest, "--check")
        self.assertEqual(made.returncode, 0, made.stderr)
        initial = dest.read_bytes()
        self.assertEqual(made.stdout.decode().strip(), av.sha(initial))
        self.assertNotEqual(cli("selected", "--out", dest).returncode, 0)
        self.assertEqual(dest.read_bytes(), initial)
        self.assertNotEqual(cli("--verify", dest).returncode, 0)
        ok = cli("--verify", dest, "--sha256", av.sha(initial))
        self.assertEqual(ok.returncode, 0, ok.stderr)
        self.assertEqual(ok.stdout.decode().strip(), self.store.snapshot()["id"])
