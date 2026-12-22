"""Byte identity across real interrupted maintenance, native CLI readers and competing publishers."""

import os
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

from scripts import autoformalization_journal as journal
from scripts import autoformalization_storage as storage
from scripts import autoformalization_versions as av


class StorageTests(unittest.TestCase):
    def setUp(self):
        where = tempfile.TemporaryDirectory()
        self.addCleanup(where.cleanup)
        self.folder = Path(where.name).resolve()
        self.v = av.Versions(self.folder / "db")
        self.packed = self.v.root / "packed-snapshots-v1"
        self.env = dict(HOME=str(self.folder), PATH=os.defpath)
        self.seed = {f"unrelated/k{i:03}": str(i % 10) * 40 for i in range(40)}
        self.update(self.seed)
        self.start = self.v.snapshot()
        self.before = self.update({"x": "e" * 40})
        self.frozen = self.v.ticket(["x"], ["candidate"], agent="slow")
        self.extra = self.v.ticket([], ["other"], agent="other")
        self.mid = self.update({"x": "c" * 40, "q": "d" * 40})
        self.end = self.update({"q": "a" * 40, "other": "6" * 40})
        self.head = self.update({"tip": "f" * 40})
        self.blobs = {p.name: p.read_bytes() for p in self.v.objects.iterdir()}
        self.segments = [
            self.save("base", self.before["id"]),
            self.save("later", self.end["id"], self.before["id"]),
        ]
        self.path = self.packed / self.before["id"]
        self.raw = self.v.objects / self.path.name
        self.script = str(Path(storage.__file__).resolve())

    def update(self, mapping):
        t = self.v.ticket([], mapping, agent="worker")
        self.v.publish(t, {n: av.describe("git", v) for n, v in mapping.items()})
        return self.v.snapshot()

    def save(self, name, at, after=None):
        path = self.folder / name
        return path, journal.export(self.v, path, at=at, after=after)["sha256"]

    def run_action(self, action="compact"):
        return storage.maintain(self.v, self.segments, self.end["id"], action)

    def full(self):
        self.assertEqual(self.blobs, {p.name: p.read_bytes() for p in self.v.objects.iterdir()})

    def test_inspection_keeps_objects(self):
        report = self.run_action("inspect")
        self.assertEqual(report["candidates"], 3)
        self.assertLess(report["delta_bytes"], report["raw_bytes"])
        self.assertFalse(self.packed.exists())
        self.full()

    def test_reopen_old_ticket_history_and_backup(self):
        before = self.v.backup(self.folder / "before")
        report = self.run_action()
        self.assertEqual(report["converted"], 3)
        self.assertEqual(self.run_action()["converted"], 0)
        self.assertFalse(self.raw.exists())
        self.assertEqual(self.v.backup(self.folder / "after"), before)
        fresh = av.Versions(self.v.root)
        self.assertEqual(self.head, fresh.snapshot())
        self.assertEqual(self.before, fresh.snapshot(self.before["id"]))
        self.assertEqual(fresh.pinned(self.frozen)["x"]["artifact"]["commit"], "e" * 40)
        self.assertEqual(len(list(fresh.history("x"))), 2)
        self.assertEqual(len(fresh.trace("q", snapshot=self.end)), 1)
        self.assertEqual(journal.verify(self.segments, self.end["id"])["snapshots"], 4)
        self.assertEqual(
            self.save("repeated", self.end["id"], self.before["id"])[1], self.segments[1][1]
        )
        self.assertEqual(self.run_action("expand")["converted"], 3)
        self.full()
        self.assertEqual(self.run_action("expand")["converted"], 0)
        self.assertEqual(self.run_action()["converted"], 3)

    def test_compare_and_swap_still_rejects_stale_workers(self):
        self.run_action()
        for ticket, name in [(self.frozen, "candidate"), (self.extra, "other")]:
            with self.assertRaises(av.Conflict):
                self.v.publish(ticket, {name: av.describe("git", "7" * 40)})
        self.assertEqual(self.head, self.v.snapshot())

    def test_cli_old_ticket_and_current_without_new_configuration(self):
        args = [
            sys.executable,
            "-BIS",
            self.script,
            "compact",
            "--through",
            self.end["id"],
            "--store",
            str(self.v.root),
        ]
        for p, digest in self.segments:
            args.extend(["--segment", str(p), digest])
        report = subprocess.check_output(args, cwd=self.folder, env=self.env, timeout=20)
        self.assertEqual(av.parse(report)["converted"], 3)
        cmd = [
            sys.executable,
            "-BIS",
            str(Path(av.__file__).resolve()),
            "--store",
            str(self.v.root),
            "get",
            "x",
            "--field",
            "commit",
        ]
        self.assertEqual(
            subprocess.check_output(cmd, cwd=self.folder, env=self.env, timeout=20),
            b"c" * 40 + b"\n",
        )
        pin = self.folder / "ticket"
        av.write(pin, av.encode(self.frozen))
        for selector in (["--ticket", str(pin)], ["--at", self.before["id"]]):
            self.assertEqual(
                subprocess.check_output(cmd + selector, cwd=self.folder, env=self.env, timeout=20),
                b"e" * 40 + b"\n",
            )

    def test_newer_agent_can_finish_during_archive(self):
        task = self.v.ticket(["tip"], ["separate"], agent="fast")
        path = self.folder / "concurrent"
        av.write(path, av.encode(task))
        first = True
        original = storage._apply

        def compete(*args):
            nonlocal first
            if first:
                first = False
                cmd = [
                    sys.executable,
                    "-BIS",
                    str(Path(av.__file__).resolve()),
                    "--store",
                    str(self.v.root),
                    "publish",
                    str(path),
                    "--git",
                    "separate=" + "8" * 40,
                ]
                subprocess.run(
                    cmd, cwd=self.folder, env=self.env, capture_output=True, timeout=20, check=True
                )
            original(*args)

        with patch.object(storage, "_apply", compete):
            self.assertEqual(self.run_action()["converted"], 3)
        after = self.v.snapshot()
        self.assertEqual(after["previous"], self.head["id"])
        self.assertEqual(self.v.resolve("separate")["artifact"]["commit"], "8" * 40)
        self.assertEqual(self.before, self.v.snapshot(self.before["id"]))

    def test_anchor_interval_bounds_read_depth(self):
        snaps = [self.update({"x": str(i % 10) * 40}) for i in range(storage.INTERVAL * 2)]
        self.end = snaps[-1]
        self.segments.append(self.save("long", self.end["id"], self.segments_end()))
        self.update({"tip": "1" * 40})
        total = len(snaps) + 5
        self.assertEqual(
            self.run_action()["converted"],
            total - (total + storage.INTERVAL - 1) // storage.INTERVAL,
        )
        for s in snaps:
            self.assertEqual(s, self.v.snapshot(s["id"]))

    def segments_end(self):
        return av.parse(self.segments[-1][0].read_bytes())["head"]

    def test_refuse_request_on_current_or_other_history(self):
        current = self.head["id"]
        with self.assertRaises(ValueError):
            storage.maintain(self.v, [self.save("all", current)], current, "compact")
        with self.assertRaises(ValueError):
            storage.maintain(self.v, self.segments, "5" * 64, "compact")
        self.full()

    def test_bad_or_missing_backup_stops_before_write(self):
        end = self.end["id"]
        wrong = self.segments[:1] + [(self.segments[1][0], "0" * 64)]
        for parts in (wrong, self.segments[1:], self.segments[:1], [], self.segments[::-1]):
            with self.assertRaises(ValueError):
                storage.maintain(self.v, parts, end, "compact")
            self.full()

    def test_on_disk_record_discrepancy_stops_entire_batch(self):
        path = self.v.objects / self.end["heads"]["q"]
        path.write_bytes(path.read_bytes() + b" ")
        with self.assertRaises(ValueError):
            self.run_action()
        self.assertTrue(self.raw.is_file())
        self.assertFalse(self.path.exists())

    def test_lost_reply_after_delta_is_durable(self):
        original = av.write

        def broken(path, data, **kwargs):
            original(path, data, **kwargs)
            raise OSError("lost")

        with patch.object(av, "write", broken), self.assertRaises(OSError):
            self.run_action()
        self.full()
        self.assertTrue(self.path.exists())
        self.assertEqual(self.run_action()["converted"], 3)
        self.assertEqual(self.v.snapshot(self.before["id"]), self.before)

    def test_interrupted_after_first_reclamation(self):
        original = storage._sync

        def fail(where):
            if where == self.v.objects:
                raise OSError("simulated interruption")
            original(where)

        with patch.object(storage, "_sync", fail), self.assertRaises(OSError):
            self.run_action()
        self.assertFalse(self.raw.exists())
        self.assertEqual(self.v.snapshot(self.before["id"]), self.before)
        self.assertEqual(self.run_action()["converted"], 2)
        self.assertEqual(self.run_action("expand")["converted"], 3)
        self.full()

    def test_bad_data_never_falls_back_to_another_version(self):
        self.run_action()
        original = self.path.read_bytes()
        for replace in (
            {"schema": "other"},
            {"anchor": self.path.name},
            {"anchor": "../outside"},
            {"anchor": self.end["id"]},
            {"anchor": self.head["heads"]["tip"]},
            {"changed": {}},
            {"extra": False},
            {"fields": {}},
        ):
            body = av.parse(original)
            body.update(replace)
            self.path.write_bytes(av.encode(body))
            with self.assertRaises((ValueError, FileNotFoundError)):
                self.v.snapshot(self.path.name)
            with self.assertRaises(ValueError):
                self.run_action("expand")
        self.path.write_bytes(original[:-2] + b',"schema":"other"}\n')
        with self.assertRaises(ValueError):
            self.v.snapshot(self.path.name)
        self.assertFalse(self.raw.exists())
        self.assertEqual(self.v.snapshot(), self.head)

    def test_detect_modified_anchor_and_modified_original(self):
        self.run_action()
        base = self.v.objects / self.start["id"]
        anchor = base.read_bytes()
        base.write_bytes(anchor + b" ")
        with self.assertRaisesRegex(ValueError, "anchor damaged"):
            self.v.snapshot(self.path.name)
        base.write_bytes(anchor)
        self.run_action("expand")
        self.raw.write_bytes(self.blobs[self.path.name] + b" ")
        with self.assertRaisesRegex(ValueError, "object damaged"):
            self.v.snapshot(self.path.name)

    def test_ignore_pack_for_non_snapshot_request(self):
        self.run_action()
        with self.assertRaises(FileNotFoundError):
            self.v._read(self.path.name, "record")
        with self.assertRaises(ValueError):
            self.v.snapshot("../../other")

    def test_refuse_indirect_target_or_alias(self):
        foreign = self.folder / "foreign"
        foreign.mkdir()
        self.packed.symlink_to(foreign, target_is_directory=True)
        with self.assertRaises(ValueError):
            self.run_action()
        self.full()
        self.assertEqual(list(foreign.iterdir()), [])
        self.packed.unlink()
        os.link(self.raw, foreign / "alias")
        with self.assertRaises(ValueError):
            self.run_action()
        self.full()

    def test_short_history_can_be_restored_by_ordinary_journal(self):
        self.run_action()
        dest = self.folder / "restore"
        journal.restore(dest, self.segments, self.end["id"])
        normal = av.Versions(dest)
        self.assertEqual(normal.snapshot(), self.end)
        self.assertEqual(normal.pinned(self.frozen), self.v.pinned(self.frozen))
        self.assertEqual((normal.objects / self.path.name).read_bytes(), self.blobs[self.path.name])
        self.assertFalse((dest / self.packed.name).exists())

    def test_packed_anchors_never_follow_symlinks(self):
        self.run_action()
        old = self.folder / "lookalike"
        self.path.rename(old)
        self.path.symlink_to(old)
        with self.assertRaises(ValueError):
            self.v.snapshot(self.path.name)
        self.assertEqual(self.v.snapshot(), self.head)
