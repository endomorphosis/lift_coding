"""Real files, competing processes and interrupted writes. No network or ML runtime."""

import json
import os
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

from scripts import autoformalization_versions as av


class VersionTests(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.base = Path(temp.name).resolve()
        self.store = av.Versions(self.base / "shared")
        self.script = str(Path(av.__file__).resolve())
        self.argv = [sys.executable, "-BIS", self.script, "--store", str(self.store.root)]

    def add(self, key, value, inputs=()):
        ticket = self.store.ticket(inputs, [key], agent="agent-a")
        return self.store.publish(ticket, {key: av.describe("git", value * 40)})[key]

    def test_lineage_pins_past_inputs_across_two_updates(self):
        a = self.add("code", "a")
        b = self.add("weights", "b", ["code"])
        c = self.add("review", "c", ["weights"])
        first = self.store.snapshot()
        d = self.add("code", "d")
        e = self.add("weights", "e", ["code"])
        self.assertEqual(self.store.resolve("code")["id"], d)
        self.assertEqual(self.store.snapshot(first["id"]), first)
        self.assertEqual(self.store.resolve("weights", snapshot=first)["id"], b)
        self.assertEqual([r["id"] for r in self.store.history("weights")], [e, b])
        graph = self.store.trace("review", check=True)
        self.assertEqual(set(graph), {a, b, c})
        self.assertTrue(graph[c]["current"])
        self.assertFalse(graph[b]["current"])
        self.assertFalse(graph[a]["current"])
        self.assertEqual(graph[b]["inputs"], {"code": a})

    def test_stale_input_rejects_whole_write_set_even_after_aba(self):
        orig = self.add("source", "a")
        ticket = self.store.ticket(["source"], ["proof", "checkpoint"], agent="writer")
        self.add("source", "b")
        latest = self.add("source", "a")
        self.assertNotEqual(orig, latest)
        self.assertEqual(self.store.pinned(ticket)["source"]["id"], orig)
        before = self.store.snapshot()
        with self.assertRaisesRegex(av.Conflict, "source"):
            self.store.publish(ticket, {n: av.describe("git", "c" * 40) for n in ticket["outputs"]})
        self.assertEqual(self.store.snapshot(), before)

    def test_competing_processes_on_shared_and_distinct_names(self):
        self.add("source", "a")
        work = []
        for n in range(10):
            name = "shared" if n < 5 else f"trials/{n}"
            ticket = self.store.ticket(["source"], [name], agent=f"proc-{n}")
            path = self.base / f"task-{n}"
            av.write(path, av.encode(ticket))
            work.append([*self.argv, "publish", str(path), "--git", f"{name}={n:040x}"])
        processes = [
            subprocess.Popen(
                cmd,
                stdout=subprocess.PIPE,
                stderr=subprocess.PIPE,
                cwd=self.base,
                env={"HOME": str(self.base)},
                text=True,
            )
            for cmd in work
        ]
        outcomes = []
        for p in processes:
            with p:
                stdout, stderr = p.communicate(timeout=15)
                outcomes.append(p.returncode)
                if p.returncode:
                    self.assertEqual(stderr.strip(), "versions advanced: shared")
                else:
                    self.assertEqual(len(json.loads(stdout)), 1)
        self.assertEqual(outcomes[:5].count(0), 1)
        self.assertEqual(outcomes[5:], [0] * 5)
        self.assertEqual(len(self.store.snapshot()["heads"]), 7)
        self.assertEqual(len(list(self.store.history("shared"))), 1)

    def test_loss_before_commit_then_repeated_reply(self):
        self.add("m", "a")
        before = self.store.snapshot()
        ticket = self.store.ticket([], ["m", "proof"], agent="publisher")
        spec = {k: av.describe("git", "b" * 40) for k in ticket["outputs"]}
        with patch.object(os, "replace", side_effect=OSError("interrupted")):
            with self.assertRaisesRegex(OSError, "interrupted"):
                self.store.publish(ticket, spec)
        recovered = av.Versions(self.store.root)
        self.assertEqual(recovered.snapshot(), before)
        ids = recovered.publish(ticket, spec)
        self.add("unrelated", "c")
        tip = self.store.snapshot()
        self.assertEqual(recovered.publish(ticket, spec), ids)
        self.assertEqual(recovered.snapshot(), tip)
        self.assertEqual(len(list(recovered.history("m"))), 2)
        self.assertEqual(len(list(recovered.history("proof"))), 1)
        self.assertFalse(list(self.store.root.rglob(".pending-*")))

    def test_lost_reply_after_durable_pointer_change(self):
        ticket = self.store.ticket([], ["m"], agent="publisher")
        spec = {"m": av.describe("git", "b" * 40)}
        real = av.write

        def interrupt(*args, **kwargs):
            real(*args, **kwargs)
            if kwargs.get("replace"):
                raise OSError("lost reply")

        with patch.object(av, "write", interrupt), self.assertRaisesRegex(OSError, "lost reply"):
            self.store.publish(ticket, spec)
        tip = self.store.snapshot()
        self.assertEqual(self.store.publish(ticket, spec), tip["heads"])
        self.assertEqual(self.store.snapshot(), tip)

    def test_old_write_cannot_overwrite_even_a_single_new_output(self):
        ticket = self.store.ticket([], ["m", "proof"], agent="worker")
        self.add("m", "f")
        with self.assertRaisesRegex(av.Conflict, "m"):
            self.store.publish(ticket, {k: av.describe("git", "b" * 40) for k in ticket["outputs"]})
        self.assertNotIn("proof", self.store.snapshot()["heads"])

    def test_hash_drift_or_disappearance_detected_from_clean_shell(self):
        p = self.base / "data ; $HOME"
        p.write_bytes(b"left")
        first = self.store.ticket([], ["x"], agent="one")
        self.store.publish(first, {"x": av.describe("file", p)})
        ticket = self.store.ticket(["x"], ["y"], agent="two")
        q = self.base / "pin.json"
        av.write(q, av.encode(ticket))
        run = [*self.argv, "get", "x", "--ticket", str(q), "--field", "path"]
        obs = subprocess.run(run, cwd=self.base, env={}, capture_output=True, check=True, text=True)
        self.assertEqual(obs.stdout.strip(), str(p))
        with self.assertRaises(FileExistsError):
            av.write(q, b"replacement")
        p.write_bytes(b"lost")
        with self.assertRaisesRegex(ValueError, "artifact drift"):
            self.store.publish(ticket, {"y": av.describe("git", "a" * 40)})
        self.assertNotIn("y", self.store.snapshot()["heads"])
        p.unlink()
        self.assertNotEqual(subprocess.run(run, capture_output=True).returncode, 0)

    def test_corrupt_objects_and_malformed_names(self):
        ref = self.add("x", "f")
        for name in ("../bad", "/foo", "a//b", "a/./b", "$PATH", "", "name with spaces", "a\n"):
            with self.subTest(name=name), self.assertRaises(ValueError):
                self.store.ticket([], [name], agent="writer")
        with self.assertRaises(ValueError):
            self.store.ticket(["x", "x"], ["y"], agent="writer")
        with self.assertRaises(KeyError):
            self.store.ticket(["absent"], ["x"], agent="writer")
        with self.assertRaises(ValueError):
            av.parse(b'{"x":0,"x":1}')
        with self.assertRaises(ValueError):
            av.describe("git", "main")
        (self.store.objects / ref).write_bytes(b"{}")
        with self.assertRaisesRegex(ValueError, "damaged"):
            self.store.resolve("x")
        self.store.current.write_text("../../x")
        with self.assertRaisesRegex(ValueError, "invalid version"):
            self.store.snapshot()

    def test_edited_ticket_or_output_roster_is_refused(self):
        self.add("x", "a")
        ticket = self.store.ticket(["x"], ["y"], agent="peer")
        with self.assertRaisesRegex(ValueError, "outputs differ"):
            self.store.publish(ticket, {"other": av.describe("git", "a" * 40)})
        ticket["inputs"] = {}
        with self.assertRaisesRegex(ValueError, "ticket changed"):
            self.store.publish(ticket, {"y": av.describe("git", "a" * 40)})

    def test_resume_previous_output_as_an_input(self):
        original = self.add("weights", "a")
        nxt = self.add("weights", "b", ["weights"])
        rec = self.store.version("weights", nxt)
        self.assertEqual(rec["previous"], original)
        self.assertEqual(rec["inputs"]["weights"], original)
        self.assertEqual(set(self.store.trace("weights")), {nxt, original})

    def test_consistent_backup_and_non_destructive_restore(self):
        first = self.add("x", "a")
        old = self.store.snapshot()
        self.add("y", "c", ["x"])
        self.add("x", "b")
        path = self.base / "backup.json"
        report = self.store.backup(path)
        tip = self.store.snapshot()
        self.add("other", "f")
        target = av.Versions(self.base / "target")
        with self.assertRaisesRegex(ValueError, "checksum"):
            target.restore(path, "e" * 64)
        target.restore(path, report["sha256"])
        self.assertEqual(target.snapshot(), tip)
        self.assertEqual(target.snapshot(old["id"]), old)
        self.assertIn(first, target.trace("y"))
        with self.assertRaisesRegex(ValueError, "unused"):
            target.restore(path, report["sha256"])
        contents = av.parse(path.read_bytes())
        contents["objects"][first]["name"] = "forged"
        modified = av.encode(contents)
        path.write_bytes(modified)
        invalid = av.Versions(self.base / "invalid")
        with self.assertRaisesRegex(ValueError, "invalid backup"):
            invalid.restore(path, av.sha(modified))
        self.assertIsNone(invalid.snapshot()["id"])

    def test_closed_run_and_exact_results(self):
        folder = self.base / "work"
        d = folder / "results"
        d.mkdir(parents=True)
        r = {"job": "fit", "network_guard": {"socket_denial_verified": True}}
        c = dict(
            job="fit",
            child_returncode=0,
            success=True,
            source_unchanged=True,
            reservation=dict(
                status="released",
                cleanup_error=None,
                record=dict(attempt_exceeded_reservation=False),
                resource_lease=dict(released=True),
            ),
        )

        def put():
            data = av.encode(r)
            (d / "result.json").write_bytes(data)
            c["result_sha256"] = av.sha(data)
            (folder / "closeout.json").write_bytes(av.encode(c))

        put()
        obj = av.describe("run", folder)
        self.assertEqual(obj["result_sha256"], c["result_sha256"])
        for k, v in [("success", 1), ("child_returncode", False), ("lean_workspace_empty", "true")]:
            before = c.copy()
            c[k] = v
            put()
            with self.assertRaises(ValueError):
                av.describe("run", folder)
            c = before
        put()
        (d / "result.json").write_bytes(b"{}")
        with self.assertRaises(ValueError):
            av.describe("run", folder)
        (d / "report.xml").write_bytes(b"ok")
        r.update(
            rc=1,
            count=1,
            roster=["test"],
            broken=dict(error=0, failure=1, skipped=0),
            report=av.sha(b"ok"),
        )
        put()
        with self.assertRaises(ValueError):
            av.describe("run", folder)
        r.update(rc=0, broken=dict(error=0, failure=0, skipped=0))
        put()
        self.assertEqual(av.describe("run", folder)["job"], "fit")
        (d / "report.xml").write_bytes(b"bad")
        with self.assertRaises(ValueError):
            av.describe("run", folder)

    def test_hub_readback_requires_all_files(self):
        receipt = self.base / "receipt.json"
        entry = dict(path="index.json", bytes=12, sha256="b" * 64, anonymous_bytes_verified=True)
        body = dict(
            anonymous_verification=True,
            files=[entry],
            repo_type="dataset",
            repo_id="demo/data",
            manifest_sha256="1" * 64,
            revision="a" * 40,
            verified_bytes=12,
        )
        receipt.write_bytes(av.encode(body))
        self.assertEqual(av.describe("hub", receipt)["revision"], body["revision"])
        for change in [
            dict(files=[entry, entry], verified_bytes=24),
            dict(anonymous_verification=1),
            dict(verified_bytes=11),
            dict(files=[dict(entry, anonymous_bytes_verified="true")]),
        ]:
            receipt.write_bytes(av.encode(body | change))
            with self.assertRaises(ValueError):
                av.describe("hub", receipt)


if __name__ == "__main__":
    unittest.main()
