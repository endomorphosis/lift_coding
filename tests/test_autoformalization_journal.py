"""Compare compact and original metadata across real concurrent updates and restarts."""

import copy
import os
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

from scripts import autoformalization_journal as journal
from scripts import autoformalization_versions as av


class JournalTests(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.loc = Path(tmp.name).resolve()
        self.store = av.Versions(self.loc / "store")
        self.target = self.loc / "restore"
        self.token = self.add("text", "a")
        first = self.store.ticket(["text"], ["lean", "trace"], agent="kernel")
        self.base = self.store.snapshot()["id"]
        self.before = self.write("before")
        self.add("independent", "b")
        self.store.publish(first, {"lean": self.git("c"), "trace": self.git("d")})
        self.add("text", "e", ["text", "trace"])
        self.tip = self.store.snapshot()["id"]
        self.delta = self.write("delta", after=self.base)
        self.whole = self.write("whole")
        self.parts = [self.before, self.delta]

    def add(self, label, value, inputs=()):
        ticket = self.store.ticket(inputs, [label], agent="author")
        return self.store.publish(ticket, {label: self.git(value)})[label]

    @staticmethod
    def git(v):
        return av.describe("git", v * 40)

    def write(self, name, **kwargs):
        path = self.loc / name
        result = journal.export(self.store, path, **kwargs)
        self.assertEqual(result["sha256"], av.sha(path.read_bytes()))
        self.assertEqual(result["bytes"], path.stat().st_size)
        self.assertEqual(path.stat().st_mode & 0o077, 0)
        return path, result["sha256"]

    def segment(self, body):
        f = self.loc / "altered"
        f.write_bytes(body)
        return f, av.sha(body)

    def rejected(self, parts, expected=None):
        with self.assertRaises(ValueError):
            journal.restore(self.target, parts, expected or self.tip)
        self.assertFalse(self.target.exists())

    def test_full_and_delta_rebuild_every_object_identity(self):
        full = journal.verify([self.whole], self.tip)
        self.assertEqual(full, journal.verify(self.parts, self.tip))
        self.assertEqual(full, dict(snapshot=self.tip, heads=4, snapshots=4, records=5))
        self.assertEqual(journal.restore(self.target, self.parts, self.tip), full)
        replay = av.Versions(self.target)
        self.assertEqual(replay.snapshot(), self.store.snapshot())
        self.assertEqual(replay.trace("text"), self.store.trace("text"))
        self.assertEqual(replay.resolve("lean")["inputs"]["text"], self.token)
        self.assertEqual(replay.resolve("trace")["inputs"]["text"], self.token)
        self.assertEqual(replay.snapshot(self.base), self.store.snapshot(self.base))
        self.store.backup(self.loc / "old.json")
        replay.backup(self.loc / "new.json")
        self.assertEqual((self.loc / "new.json").read_bytes(), (self.loc / "old.json").read_bytes())

    def test_repeatable_including_later_snapshot(self):
        self.add("next", "f")
        self.assertEqual(self.write("other", at=self.tip)[1], self.whole[1])
        self.assertEqual(self.write("part", at=self.tip, after=self.base)[1], self.delta[1])
        self.assertEqual(self.write("old", at=self.base)[1], self.before[1])

    def test_another_writer_cannot_change_selected_tip(self):
        previous = journal._event
        first = True

        def concurrent(*args):
            nonlocal first
            if first:
                first = False
                self.add("concurrent", "9")
            return previous(*args)

        with patch.object(journal, "_event", side_effect=concurrent):
            result = self.write("raced")
        self.assertEqual(result[1], self.whole[1])
        self.assertNotEqual(self.store.snapshot()["id"], self.tip)

    def test_uncommitted_objects_are_ignored(self):
        (self.store.objects / ("0" * 64)).write_bytes(b"unfinished")
        self.assertEqual(self.write("again")[1], self.whole[1])

    def test_missing_payload_is_never_opened(self):
        payload = self.loc / "snapshot.bin"
        body = b"retained only at another location"
        payload.write_bytes(body)
        ticket = self.store.ticket(["text"], ["payload"], agent="trainer")
        self.store.publish(ticket, {"payload": av.describe("file", payload)})
        pin = self.store.snapshot()["id"]
        payload.unlink()
        part = self.write("latest", after=self.tip)
        self.assertNotIn(b"retained only", part[0].read_bytes())
        journal.restore(self.target, self.parts + [part], pin)
        reconstructed = av.Versions(self.target)
        descriptor = reconstructed.resolve("payload", check=False)["artifact"]
        self.assertEqual(
            descriptor,
            {"path": str(payload), "kind": "file", "bytes": len(body), "sha256": av.sha(body)},
        )
        with self.assertRaises(FileNotFoundError):
            reconstructed.resolve("payload")

    def test_bad_base_and_empty_range(self):
        for at, after in [(self.tip, self.tip), (self.tip, "1" * 64), (self.base, self.tip)]:
            with self.assertRaises(ValueError):
                journal.export(self.store, self.loc / "wrong", at=at, after=after)
            self.assertFalse((self.loc / "wrong").exists())

    def test_order_duplication_and_truncation(self):
        for parts in ([], self.parts[::-1], [self.delta], [self.before], self.parts * 2):
            self.rejected(parts)
        self.rejected(self.parts, self.base)
        self.rejected([self.whole, self.delta])

    def test_anchored_checksum_and_canonical_encoding(self):
        raw = self.whole[0].read_bytes()
        self.rejected([(self.whole[0], "8" * 64)])
        self.rejected([(self.whole[0], True)])
        for body in (raw + b"\n", raw.rstrip(), b'{"head":"x",' + raw[1:], b'{"x":NaN}', b"[]"):
            self.rejected([self.segment(body)])

    def test_chain_changes_refused_even_with_new_checksum(self):
        original = av.parse(self.whole[0].read_bytes())
        for key, value in [
            ("reads", []),
            ("agent", "other"),
            ("utc", "2010-12-12T10:50:21+00:00"),
            ("snapshot", self.tip),
            ("extra", 42),
            ("writes", {}),
            ("reads", ["text", "text"]),
            ("reads", ["absent"]),
        ]:
            obj = copy.deepcopy(original)
            obj["events"][2][key] = value
            self.rejected([self.segment(av.encode(obj))])
        for key, value in [("commit", "f" * 40), ("kind", "invalid"), ("commit", 3)]:
            obj = copy.deepcopy(original)
            obj["events"][2]["writes"]["trace"][key] = value
            self.rejected([self.segment(av.encode(obj))])

    def test_changed_ancestor_is_refused(self):
        (self.store.objects / self.token).write_bytes(b"[]")
        with self.assertRaisesRegex(ValueError, "damaged"):
            self.write("invalid")
        self.assertFalse((self.loc / "invalid").exists())

    def test_missing_snapshot_or_record(self):
        (self.store.objects / self.base).unlink()
        with self.assertRaises(FileNotFoundError):
            self.write("invalid")
        self.assertFalse((self.loc / "invalid").exists())

    def test_existing_files_and_stores_survive(self):
        with self.assertRaises(FileExistsError):
            self.write("before")
        self.assertEqual(av.sha(self.before[0].read_bytes()), self.before[1])
        with self.assertRaises(ValueError):
            journal.restore(self.store.root, self.parts, self.tip)
        self.assertEqual(self.store.snapshot()["id"], self.tip)
        for file in ("CURRENT", "journal.json", "objects/journal.json"):
            with self.assertRaises(ValueError):
                journal.export(self.store, self.store.root / file)

    def test_interrupt_then_retry_same_immutable_objects(self):
        real = av.write

        def fault(path, data, **kwargs):
            if Path(path).name == "CURRENT":
                raise OSError("interrupted before publish")
            return real(path, data, **kwargs)

        with patch.object(av, "write", side_effect=fault), self.assertRaises(OSError):
            journal.restore(self.target, self.parts, self.tip)
        self.assertFalse((self.target / "CURRENT").exists())
        self.assertEqual(len(list((self.target / "objects").iterdir())), 9)
        journal.restore(self.target, self.parts, self.tip)
        self.assertEqual(av.Versions(self.target).snapshot()["id"], self.tip)

    def test_changed_partial_store_refuses_without_current(self):
        store = av.Versions(self.target)
        (store.objects / self.token).write_bytes(b"bad")
        with self.assertRaisesRegex(ValueError, "damaged"):
            journal.restore(self.target, self.parts, self.tip)
        self.assertFalse(store.current.exists())

    def test_refuse_dangling_pointer(self):
        store = av.Versions(self.target)
        store.current.symlink_to(self.loc / "absent")
        with self.assertRaises(ValueError):
            journal.restore(self.target, self.parts, self.tip)
        self.assertTrue(store.current.is_symlink())

    def test_incremental_size_depends_on_changes(self):
        labels = ["edition/row/" + str(i) for i in range(501)]
        ticket = self.store.ticket([], labels, agent="ingest")
        self.store.publish(ticket, {k: self.git("6") for k in labels})
        checkpoint = self.store.snapshot()["id"]
        self.add("current", "f", ["text"])
        segment = self.write("small", after=checkpoint)
        self.assertLess(segment[0].stat().st_size, 1024)
        self.assertNotIn(b"edition/row/", segment[0].read_bytes())

    def test_cli_segments_and_independent_tip(self):
        cmd = [sys.executable, "-BIS", str(Path(journal.__file__).resolve())]

        def run(*args, code=0):
            p = subprocess.run(
                [*cmd, *args],
                cwd=self.loc,
                env={"PATH": os.defpath},
                capture_output=True,
                timeout=15,
            )
            self.assertEqual(p.returncode, code, p.stderr)
            if not code:
                return av.parse(p.stdout)

        saved = run("export", "cli", "--store", self.store.root, "--after", self.base)
        self.assertEqual(saved["sha256"], self.delta[1])
        args = [
            "--segment",
            *self.before,
            "--segment",
            "cli",
            saved["sha256"],
            "--expect",
            self.tip,
        ]
        check = run("verify", *args)
        self.assertEqual(run("restore", "--store", self.target, *args), check)
        run("restore", "--store", self.target, *args, code=2)
        run("export", "ignored", "--store", self.loc / "missing", code=2)
        self.assertFalse((self.loc / "missing").exists())


if __name__ == "__main__":
    unittest.main()
