"""Offline lineage controls with real snapshots and no Hub or model access."""

import json
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

from scripts import autoformalization_lineage as view
from scripts import autoformalization_versions as av


class LineageTests(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.root = Path(tmp.name)
        self.store = av.Versions(self.root / "versions")

    def commit(self, name, letter, *inputs):
        ticket = self.store.ticket(inputs, [name], agent="worker")
        return self.store.publish(ticket, {name: av.describe("git", letter * 40)})[name]

    def test_first_and_empty(self):
        with self.assertRaisesRegex(ValueError, "empty registry"):
            view.report(self.store)
        a = self.commit("code", "a")
        result = view.report(self.store)
        self.assertIsNone(result["since"])
        self.assertEqual(result["added"], ["code"])
        self.assertEqual(result["heads"], {"code": a})
        self.assertEqual(result["records"][a]["artifact"]["commit"], "a" * 40)

    def test_pinned_inputs_and_consumers_are_version_specific(self):
        first = self.commit("code", "a")
        old = self.commit("weights", "b", "code")
        review = self.commit("review", "c", "weights")
        second = self.commit("code", "d")
        current = self.commit("weights", "e", "code")
        graph = view.report(self.store)["records"]
        self.assertEqual(graph[first]["used_by"], [old])
        self.assertEqual(graph[second]["used_by"], [current])
        self.assertEqual(graph[old]["used_by"], [review])
        self.assertEqual(graph[review]["inputs"], {"weights": old})
        self.assertEqual(graph[review]["earlier_inputs"], ["weights"])
        self.assertEqual(graph[current]["previous"], old)
        self.assertEqual(graph[current]["earlier_inputs"], [])

    def test_compare_multiple_changes_even_if_bytes_revert(self):
        old = self.commit("checkpoint", "a")
        start = self.store.snapshot()["id"]
        middle = self.commit("checkpoint", "b", "checkpoint")
        new = self.commit("checkpoint", "a", "checkpoint")
        self.commit("new", "c", "checkpoint")
        result = view.report(self.store, since=start)
        self.assertEqual(result["updated"], ["checkpoint"])
        self.assertEqual(result["added"], ["new"])
        self.assertEqual(result["before"], {"checkpoint": old})
        self.assertNotEqual(old, new)
        self.assertEqual(result["records"][new]["previous"], middle)
        self.assertEqual(result["records"][new]["inputs"]["checkpoint"], middle)
        self.assertEqual(view.report(self.store, at=start)["heads"], {"checkpoint": old})
        self.assertEqual(view.report(self.store, at=start, since=start)["added"], [])
        with self.assertRaisesRegex(ValueError, "outside this history"):
            view.report(self.store, at=start, since=result["snapshot"])

    def test_reader_keeps_one_snapshot_during_peer_publication(self):
        self.commit("model", "a")
        saved = self.store.snapshot()
        original = self.store.version

        def advance(name, identity):
            self.commit("peer", "c")
            return original(name, identity)

        with patch.object(self.store, "version", side_effect=advance):
            graph = view.report(self.store)
        self.assertEqual(graph["snapshot"], saved["id"])
        self.assertEqual(graph["heads"], saved["heads"])
        self.assertIn("peer", self.store.snapshot()["heads"])

    def test_no_payload_reads_or_local_paths(self):
        path = self.root / "private-job"
        path.write_bytes(b"keep-private")
        outputs = {"out": av.describe("file", path), "where": av.describe("directory", self.root)}
        ticket = self.store.ticket([], outputs, agent="local")
        ids = self.store.publish(ticket, outputs)
        path.unlink()
        result = view.report(self.store)
        self.assertEqual(result["records"][ids["where"]]["artifact"], {"kind": "directory"})
        self.assertEqual(result["records"][ids["out"]]["artifact"]["bytes"], 12)
        for data in av.encode(result), view.render(result):
            for absent in b"private-job", str(self.root).encode(), b"keep-private", b'"inode"':
                self.assertNotIn(absent, data)

    def test_offline_document_roundtrips_without_markup_injection(self):
        sample = {"demo": "</script><script>\u2028 & <!--LINEAGE_DATA-->"}
        html = view.render(sample)
        data = html.split(b'application/json">', 1)[1].split(b"</script>", 1)[0]
        self.assertEqual(json.loads(data), sample)
        self.assertNotIn(b"<", data)
        self.assertNotIn(b".innerHTML", html)

    def test_invalid_old_record_is_not_silently_omitted(self):
        old = self.commit("a", "a")
        self.commit("a", "b")
        (self.store.objects / old).write_bytes(b"{}")
        with self.assertRaisesRegex(ValueError, "object damaged"):
            view.report(self.store)

    def test_cli_offline_new_file_and_no_overwrite(self):
        self.commit("history", "c")
        cmd = [sys.executable, "-BIS", view.__file__, "--store", str(self.store.root)]
        args = dict(cwd=self.root, timeout=15, capture_output=True)
        data = subprocess.run(cmd, check=True, **args).stdout
        self.assertEqual(json.loads(data), view.report(self.store))
        page = self.root / "snapshot.html"
        cmd.extend(["--html", str(page)])
        subprocess.run(cmd, check=True, **args)
        self.assertIn(data, page.read_bytes())
        original = page.read_bytes()
        self.commit("new", "b")
        self.assertNotEqual(subprocess.run(cmd, **args).returncode, 0)
        self.assertEqual(page.read_bytes(), original)


if __name__ == "__main__":
    unittest.main()
