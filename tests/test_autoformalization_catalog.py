"""Offline catalog recovery, interrupted downloads and conflicting writer controls."""

import copy
import hashlib
import io
import json
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch
from urllib.error import URLError
from urllib.request import Request

from scripts import autoformalization_catalog as cat
from scripts import autoformalization_versions as av


class Response(io.BytesIO):
    status = 200


def entry(path, body):
    git = hashlib.sha1(f"blob {len(body)}\0".encode() + body, usedforsecurity=False).hexdigest()
    return dict(
        path=path,
        bytes=len(body),
        sha256=av.sha(body),
        git_blob_sha1=git,
        anonymous_bytes_verified=True,
    )


class CatalogTests(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.root = Path(temp.name)
        self.store = av.Versions(self.root / "source")
        self.dest = av.Versions(self.root / "offline")
        self.key = "hub/dataset/small"
        self.hub = "Example/public-cache"
        self.record(self.store, self.key)
        self.index = cat.build(self.store, [self.hub])
        self.release = self.index["releases"][self.key]

    def record(
        self, store, name, *, revision="a", kind="dataset", members=None, repo=None, extra=None
    ):
        if members is None:
            members = [("experiments/v1/checked.lean", b"sample")]
        files = [entry(k, data) for k, data in members]
        receipt = dict(
            repo_type=kind,
            repo_id=repo or self.hub,
            revision=revision * 40,
            manifest_sha256=av.sha(av.encode({"files": files})),
            files=files,
            anonymous_verification=True,
            verified_bytes=sum(a["bytes"] for a in files),
        )
        if extra:
            receipt.update(extra)
        raw = cat._receipt_bytes(receipt)
        path = store.root / (av.sha(raw) + ".json")
        if not path.exists():
            av.write(path, raw)
        t = store.ticket([], [name], agent="private-reviewer")
        store.publish(t, {name: av.describe("hub", path)})
        return path

    def check_bad(self, value):
        data = av.encode(value)
        path = self.root / av.sha(data)
        av.write(path, data)
        with self.assertRaises((ValueError, TypeError)):
            cat.load(path, av.sha(data))

    def test_distributed_catalog_reconstructs_every_public_receipt(self):
        doc = cat.load()
        self.assertTrue(doc["releases"])
        for name, v in doc["releases"].items():
            q = cat._receipt(name, v)
            self.assertTrue(q["anonymous_verification"])
            self.assertTrue(all(x["anonymous_bytes_verified"] for x in q["files"]))
        raw = av.encode(doc)
        self.assertNotIn(b"/home/", raw)
        self.assertNotIn(b"/tmp/", raw)

    def test_historical_version_uses_exact_earlier_receipt(self):
        self.record(self.store, self.key, revision="b")
        self.assertEqual(self.index, cat.build(self.store, [self.hub], at=self.index["snapshot"]))
        self.assertNotEqual(self.index, cat.build(self.store, [self.hub]))

    def test_public_projection_omits_private_paths_and_unselected_repositories(self):
        self.record(self.store, "hub/dataset/other", repo="Example/other")
        self.record(self.store, "internal/readback", extra={"private": str(self.root)})
        made = cat.build(self.store, [self.hub])
        self.assertEqual(made["releases"], self.index["releases"])
        self.assertNotIn(str(self.root), json.dumps(made))
        self.assertNotIn("private-reviewer", json.dumps(made))
        self.assertNotIn("Example/other", json.dumps(made))

    def test_nonportable_selected_receipt_fails_closed(self):
        self.record(self.store, self.key, extra={"payload_path": str(self.root)})
        with self.assertRaises(ValueError):
            cat.build(self.store, [self.hub])

    def test_distinct_explicit_repositories_required(self):
        for requested in ([], [self.hub, self.hub], ["Example/missing"]):
            with self.assertRaises(ValueError):
                cat.build(self.store, requested)

    def test_revision_spanning_two_subfolders_and_recovery_areas(self):
        self.record(
            self.store,
            self.key,
            members=[
                ("experiments/foo/index.json", b"foo"),
                ("experiments/bar/index.json", b"bar"),
            ],
        )
        self.record(
            self.store,
            "hub/dataset/recovered",
            revision="c",
            members=[("recovery/weights/table", b"abc")],
        )
        self.record(
            self.store,
            "hub/model/weights",
            revision="d",
            kind="model",
            repo="Example/model",
            members=[("releases/v9/model.bin", b"weights")],
        )
        made = cat.build(self.store, [self.hub, "Example/model"])
        self.assertEqual(made["releases"][self.key]["prefix"], "experiments")
        self.assertTrue(
            cat.url(made["releases"]["hub/model/weights"]).startswith(
                "https://huggingface.co/Example/model/tree/"
            )
        )
        self.assertEqual(cat.restore(self.dest, made)["restored"], 3)

    def test_mixed_namespaces_do_not_expand_to_repo_root(self):
        self.record(
            self.store, self.key, members=[("experiments/a/b", b"a"), ("releases/a/b", b"b")]
        )
        with self.assertRaisesRegex(ValueError, "shared public"):
            cat.build(self.store, [self.hub])

    def test_unchanged_restore_is_idempotent_offline(self):
        with patch.object(cat, "build_opener", side_effect=AssertionError):
            result = cat.restore(self.dest, self.index)
            self.assertEqual(result, dict(restored=1, already_present=0, payloads_fetched=0))
            before = self.dest.snapshot()
            original = self.store.resolve(self.key)["artifact"]
            restored = self.dest.resolve(self.key)["artifact"]
            self.assertNotEqual(restored["path"], original["path"])
            self.assertEqual(
                Path(restored["path"]).read_bytes(), Path(original["path"]).read_bytes()
            )
            self.assertEqual(cat.restore(self.dest, self.index)["already_present"], 1)
            self.assertEqual(self.dest.snapshot(), before)

    def test_existing_conflict_never_partially_restores_other_release(self):
        self.record(self.store, "hub/dataset/first", revision="e")
        made = cat.build(self.store, [self.hub])
        self.record(self.dest, self.key, revision="c")
        before = self.dest.snapshot()
        with self.assertRaisesRegex(ValueError, "conflicting"):
            cat.restore(self.dest, made)
        self.assertEqual(before, self.dest.snapshot())
        self.assertFalse((self.dest.root / "catalog-receipts").exists())

    def test_collision_between_ticket_and_write(self):
        original = self.dest.ticket

        def changed(inputs, outputs, **kw):
            result = original(inputs, outputs, **kw)
            if (
                kw.get("agent", "").startswith("catalog-recovery/")
                and self.key not in self.dest.snapshot()["heads"]
            ):
                self.record(self.dest, self.key, revision="f")
            return result

        with patch.object(self.dest, "ticket", side_effect=changed):
            with self.assertRaisesRegex(ValueError, "changed during"):
                cat.restore(self.dest, self.index)
        self.assertEqual(self.dest.resolve(self.key)["artifact"]["revision"], "f" * 40)

    def test_conflicting_receipt_bytes_or_link_preserved(self):
        base = self.dest.root / "catalog-receipts"
        base.mkdir()
        f = base / (self.release["receipt_sha256"] + ".json")
        f.write_bytes(b"competitor")
        with self.assertRaises(ValueError):
            cat.restore(self.dest, self.index)
        self.assertEqual(f.read_bytes(), b"competitor")
        f.unlink()
        f.symlink_to(self.store.resolve(self.key)["artifact"]["path"])
        with self.assertRaises(ValueError):
            cat.restore(self.dest, self.index)
        self.assertFalse(self.dest.snapshot()["heads"])

    def test_explicit_alternate_pin_and_duplicate_field(self):
        data = av.encode(self.index)
        file = self.root / "local.json"
        file.write_bytes(data)
        with self.assertRaises(ValueError):
            cat.load(file)
        with self.assertRaises(ValueError):
            cat.load(file, "0" * 64)
        self.assertEqual(cat.load(file, av.sha(data)), self.index)
        bad = b'{"schema":"other",' + data[1:]
        file.write_bytes(bad)
        with self.assertRaisesRegex(ValueError, "duplicate"):
            cat.load(file, av.sha(bad))

    def test_closed_schema_and_typed_members(self):
        for col, corrupt in [
            (0, "../file"),
            (0, "a//b"),
            (0, "./w"),
            (0, "foo\\bar"),
            (0, "/abs"),
            (0, "a%2fb"),
            (1, True),
            (1, -1),
            (1, 6.0),
            (2, "a" * 63),
            (3, "X" * 40),
        ]:
            q = copy.deepcopy(self.index)
            q["releases"][self.key]["files"][0][col] = corrupt
            self.check_bad(q)
        for key, val in [
            ("record", "0"),
            ("prefix", "private/foo"),
            ("revision", "main"),
            ("path", "/secret"),
            ("repo_id", "a/x/y"),
            ("prefix", 3),
        ]:
            q = copy.deepcopy(self.index)
            q["releases"][self.key][key] = val
            self.check_bad(q)

    def test_kind_mismatch_and_conflicting_paths(self):
        bad = copy.deepcopy(self.index)
        bad["releases"]["hub/model/bad"] = bad["releases"].pop(self.key)
        self.check_bad(bad)
        self.record(
            self.store,
            "hub/dataset/conflict",
            members=[("experiments/v1/checked.lean", b"changed")],
        )
        with self.assertRaisesRegex(ValueError, "different bytes"):
            cat.build(self.store, [self.hub])
        self.record(
            self.store,
            "hub/dataset/conflict",
            members=[("experiments/v1/checked.lean/child", b"nested")],
        )
        with self.assertRaisesRegex(ValueError, "as folder"):
            cat.build(self.store, [self.hub])

    def test_no_fallback_to_latest_if_digest_or_size_differs(self):
        for body in (b"", b"xxxxxx", b"longer!"):
            with patch.object(cat, "build_opener") as fake:
                fake.return_value.open.return_value = Response(body)
                with self.assertRaises(ValueError):
                    cat.fetch(self.index, self.key, self.root / "out")
                self.assertEqual(fake.return_value.open.call_count, 1)
                self.assertIn(
                    "/resolve/" + "a" * 40 + "/", fake.return_value.open.call_args.args[0]
                )
            self.assertFalse([p for p in (self.root / "out").rglob("*") if p.is_file()])

    def test_git_blob_identity_checked_even_when_sha256_matches(self):
        ref = entry("a", b"test")
        ref["git_blob_sha1"] = "0" * 40
        with self.assertRaises(ValueError):
            cat._transfer(Response(b"test"), ref)

    def test_redirect_and_port_restrictions(self):
        handler = cat._Redirect()
        req = Request("https://huggingface.co/Example/test")
        for value in [
            "http://huggingface.co/a",
            "https://huggingface.co.other.test/a",
            "https://hf.co:444/a",
            "https://x@hf.co/a",
        ]:
            with self.assertRaises(ValueError):
                handler.redirect_request(req, None, 302, "Found", {}, value)
        self.assertEqual(
            handler.redirect_request(req, None, 302, "Found", {}, "https://cdn.hf.co/file").host,
            "cdn.hf.co",
        )

    def test_recovery_after_interruption_reuses_only_intact_files(self):
        self.record(
            self.store,
            self.key,
            members=[("experiments/v1/ok.lean", b"ok"), ("experiments/v1/term.lean", b"proof")],
        )
        q = cat.build(self.store, [self.hub])
        out = self.root / "out"
        with patch.object(cat, "build_opener") as fake:
            fake.return_value.open.side_effect = [Response(b"ok"), Response(b"bad")]
            with self.assertRaises(ValueError):
                cat.fetch(q, self.key, out)
            fake.return_value.open.side_effect = [Response(b"proof")]
            z = cat.fetch(q, self.key, out)
            self.assertEqual((z["files"], z["downloaded"], z["bytes"]), (2, 1, 7))
        with patch.object(cat, "build_opener", side_effect=AssertionError):
            self.assertEqual(cat.fetch(q, self.key, out, verify_only=True)["downloaded"], 0)
            p = Path(z["directory"]) / "term.lean"
            p.write_bytes(b"other")
            with self.assertRaises(ValueError):
                cat.fetch(q, self.key, out)
            self.assertEqual(p.read_bytes(), b"other")

    def two_releases(self):
        other = "hub/dataset/continued"
        self.record(
            self.store,
            other,
            revision="b",
            members=[
                ("experiments/v2/shared.lean", b"sample"),
                ("experiments/v2/checked.lean", b"second"),
            ],
        )
        return cat.build(self.store, [self.hub]), [self.key, other]

    def test_shared_transfer_preserves_both_revisions_and_independent_copies(self):
        table, names = self.two_releases()
        out = self.root / "out"
        with patch.object(cat, "build_opener") as fake:
            fake.return_value.open.side_effect = [Response(b"sample"), Response(b"second")]
            a, b = cat.fetch_many(table, names, out).values()
            self.assertEqual(fake.return_value.open.call_count, 2)
        self.assertEqual((a["downloaded"], b["downloaded"], b["copied"]), (1, 1, 1))
        self.assertEqual((b["downloaded_bytes"], b["copied_bytes"]), (6, 6))
        first = Path(a["directory"]) / "checked.lean"
        shared = Path(b["directory"]) / "shared.lean"
        self.assertFalse(first.samefile(shared))
        self.assertEqual(first.read_bytes(), shared.read_bytes())
        self.assertEqual((Path(b["directory"]) / "checked.lean").read_bytes(), b"second")
        with patch.object(cat, "build_opener", side_effect=AssertionError):
            verified = cat.fetch_many(table, names, out, verify_only=True)
            self.assertTrue(all(not r["copied"] and not r["downloaded"] for r in verified.values()))
            first.unlink()
            with self.assertRaises(ValueError):
                cat.fetch_many(table, names, out, verify_only=True)
            self.assertFalse(first.exists())
            resumed = cat.fetch_many(table, names, out)
            self.assertEqual(resumed[self.key]["copied"], 1)
            first.write_bytes(b"broken")
            self.assertEqual(shared.read_bytes(), b"sample")
            with self.assertRaises(ValueError):
                cat.fetch_many(table, names, out)
            self.assertEqual(first.read_bytes(), b"broken")

    def test_group_rejects_duplicates_conflicts_and_changed_source_before_copy(self):
        table, names = self.two_releases()
        out = self.root / "out"
        with patch.object(cat, "build_opener", side_effect=AssertionError):
            for bad in ([], names * 2):
                with self.assertRaises(ValueError):
                    cat.fetch_many(table, bad, out)
            wrong = copy.deepcopy(table)
            wrong["releases"][names[-1]]["files"][0][3] = "0" * 40
            with self.assertRaises(ValueError):
                cat.fetch_many(wrong, names, out)
            self.assertFalse(out.exists())
        with patch.object(cat, "build_opener") as fake:
            fake.return_value.open.return_value = Response(b"sample")
            report = cat.fetch(table, self.key, out)
        first = Path(report["directory"]) / "checked.lean"
        original = cat._save

        def changing(stream, path, expected):
            first.write_bytes(b"broken")
            original(stream, path, expected)

        with patch.object(cat, "_save", changing), self.assertRaises(ValueError):
            cat.fetch_many(table, names, out)
        self.assertEqual([f for f in out.rglob("*") if f.is_file()], [first])

    def test_transient_downloads_are_bounded_and_partial_http_refused(self):
        out = self.root / "cache"
        with patch.object(cat, "build_opener") as fake, patch.object(cat.time, "sleep"):
            fake.return_value.open.side_effect = [URLError("missing")] * 3
            with self.assertRaisesRegex(ValueError, "download failed"):
                cat.fetch(self.index, self.key, out)
            self.assertEqual(fake.return_value.open.call_count, 3)
            reply = Response(b"sample")
            reply.status = 206
            fake.return_value.open.side_effect = [reply]
            with self.assertRaises(ValueError):
                cat.fetch(self.index, self.key, out)

    def test_offline_missing_payload_and_redirected_destination(self):
        out = self.root / "cache"
        with patch.object(cat, "build_opener", side_effect=AssertionError):
            with self.assertRaises(ValueError):
                cat.fetch(self.index, self.key, out, verify_only=True)
            self.assertFalse(out.exists())
            out.symlink_to(self.store.root, target_is_directory=True)
            with self.assertRaises(ValueError):
                cat.fetch(self.index, self.key, out)

    def test_cli_quiet_restore_and_list_in_clean_shell(self):
        path = self.root / "small.json"
        raw = av.encode(self.index)
        path.write_bytes(raw)

        def cli(*args):
            report = subprocess.run(
                [
                    sys.executable,
                    "-BIS",
                    cat.__file__,
                    "--catalog",
                    path,
                    "--sha256",
                    av.sha(raw),
                    *args,
                ],
                cwd=self.root,
                env={},
                capture_output=True,
                timeout=12,
            )
            self.assertEqual(report.returncode, 0, report.stderr)
            return report.stdout

        self.assertIn(cat.url(self.release).encode(), cli("list", self.key))
        self.assertEqual(av.parse(cli("restore", "--store", self.root / "new"))["restored"], 1)
