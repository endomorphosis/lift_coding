"""Synthetic, in-memory controls for the lossless archive contract."""

import gzip
import json
import tempfile
import unittest
import warnings
import zipfile
from hashlib import sha256
from io import BytesIO
from pathlib import Path

from scripts import autoformalization_lossless as m

STAMP = (1980, 1, 1, 0, 0, 0)
ITEM = "Sources-1/Sub_2/Proof.v1.lean"
VERIFY = "verify.py.txt"
DOC = "USAGE.md"
INDEX = "index.json"


def digest(data):
    return sha256(data).hexdigest()


def encode(value):
    return json.dumps(value, sort_keys=True, separators=(",", ":")).encode()


def descriptor(name, body):
    return dict(
        path=name,
        bytes=len(body),
        sha256=digest(body),
        stored_bytes=len(body),
        stored_sha256=digest(body),
    )


def fixture(name=ITEM):
    # Both mandatory files have length one, so True compares equal to their lengths.
    files = {DOC: b"u", VERIFY: b"#", name: b"\x00\xff\r\nunique binary fixture"}
    rows = {k: descriptor(k, v) for k, v in files.items()}
    doc = dict(SCHEMA="fixture/v1", documentation=rows.pop(DOC), files=rows)
    files[INDEX] = encode(doc) + b"\n"
    return files


def archive(
    files, *, duplicate=None, mode=0o100600, stamp=STAMP, method=zipfile.ZIP_STORED, reverse=False
):
    # Construct invalid containers independently of the production packer's checks.
    out = BytesIO()
    names = sorted([*files] + ([] if duplicate is None else [duplicate]), reverse=reverse)
    with zipfile.ZipFile(out, "w") as z, warnings.catch_warnings():
        warnings.filterwarnings("ignore", message="Duplicate name:.*", category=UserWarning)
        for name in names:
            info = zipfile.ZipInfo(name, stamp if name == ITEM else STAMP)
            info.create_system = 3
            info.external_attr = (mode if name == ITEM else 0o100600) << 16
            info.compress_type = method if name == ITEM else zipfile.ZIP_STORED
            z.writestr(info, files[name])
    return out.getvalue()


class LosslessBundleTests(unittest.TestCase):
    def test_pair_requires_the_two_physical_files_and_an_exact_new_destination(self):
        files = fixture()
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp).resolve()
            folder = root / "public"
            folder.mkdir()
            blob = m.pack(files)
            (folder / INDEX).write_bytes(files[INDEX])
            (folder / m.BODY).write_bytes(blob)
            pins = digest(files[INDEX]), digest(blob)
            restored = m.read_pair(folder, *pins)
            self.assertEqual(restored, files)
            out = m.write_new(root / "saved", restored)
            self.assertEqual(out.stat().st_mode & 0o077, 0)
            for name, b in files.items():
                self.assertEqual((out / name).read_bytes(), b)
                self.assertEqual((out / name).stat().st_mode & 0o077, 0)
            with self.assertRaises(FileExistsError):
                m.write_new(out, restored)
            link = root / "redirect"
            link.symlink_to(folder)
            with self.assertRaisesRegex(ValueError, "redirected"):
                m.read_pair(link, *pins)
            with self.assertRaisesRegex(ValueError, "parent"):
                m.write_new(link / "copy", restored)
            (folder / "extra").touch()
            with self.assertRaisesRegex(ValueError, "inventory"):
                m.read_pair(folder, *pins)

    def test_gzip_claim_is_checked_against_expanded_bytes(self):
        name = "samples/x.gz"
        files = fixture(name)
        inner = json.loads(files[INDEX])
        files[name] = gzip.compress(files[name], mtime=0)
        meta = inner["files"][name]
        meta.update(stored_sha256=digest(files[name]), stored_bytes=len(files[name]))
        files[INDEX] = encode(inner)
        self.assertEqual(self.unpack(files[INDEX], m.pack(files)), files)
        meta["bytes"] -= 1
        files[INDEX] = encode(inner)
        with self.assertRaisesRegex(ValueError, "member content"):
            m.pack(files)

    def unpack(self, index, payload, **changes):
        pins = dict(index_sha256=digest(index), payload_sha256=digest(payload))
        return m.unpack(index, payload, **(pins | changes))

    def reject(self, files, **options):
        self.assertRaises(ValueError, self.unpack, files[INDEX], archive(files, **options))

    def test_exact_bytes_order_metadata_and_roundtrip(self):
        files = fixture()
        payload = m.pack(files)
        self.assertIs(type(payload), bytes)
        self.assertEqual(payload, m.pack(dict(reversed(list(files.items())))))
        with zipfile.ZipFile(BytesIO(payload)) as z:
            self.assertEqual(z.namelist(), sorted(files))
            for item in z.infolist():
                self.assertEqual(item.date_time, STAMP)
                self.assertEqual(item.external_attr >> 16, 0o100600)
                self.assertEqual(item.compress_type, zipfile.ZIP_STORED)
                self.assertEqual(z.read(item), files[item.filename])
        for data in (payload, archive(files)):
            self.assertEqual(self.unpack(files[INDEX], data), files)

    def test_independent_pins_and_index_copies(self):
        files = fixture()
        index, payload = files[INDEX], m.pack(files)
        for field in ("index_sha256", "payload_sha256"):
            with self.subTest(field=field):
                self.assertRaises(ValueError, self.unpack, index, payload, **{field: "0" * 64})
        # Each supplied digest now matches. Even equivalent JSON must be byte-identical.
        self.assertRaises(ValueError, self.unpack, index + b" ", payload)
        self.assertRaises(ValueError, self.unpack, index, archive(files | {INDEX: index + b" "}))

    def test_unsafe_names_declared_in_both_copies(self):
        for name in (
            "../x",
            "/x",
            "a/../b",
            "a/./b",
            "a//b",
            "a..b",
            "a/b/",
            "a\\b",
            "C:/x",
            "a/.hidden",
            "_x",
            "a/-b",
            "a/b c",
            "a/é",
        ):
            files = fixture(name)
            with self.subTest(name=name, operation="pack"):
                self.assertRaises(ValueError, m.pack, files)
            with self.subTest(name=name, operation="unpack"):
                self.reject(files)

    def test_member_roster_and_payload_integrity(self):
        files = fixture()
        for name in files:
            with self.subTest(missing=name):
                stripped = {k: v for k, v in files.items() if k != name}
                self.assertRaises(ValueError, self.unpack, files[INDEX], archive(stripped))
            with self.subTest(duplicate=name):
                self.reject(files, duplicate=name)
        self.reject(files | {"other.bin": b"x"})
        for name in (DOC, VERIFY, ITEM):
            for body in (b"!" + files[name][1:], files[name] + b"!"):
                with self.subTest(name=name, length=len(body)):
                    self.reject(files | {name: body})
        doc = json.loads(files[INDEX])
        del doc["files"][VERIFY]
        del files[VERIFY]
        self.reject(files | {INDEX: encode(doc) + b"\n"})

    def test_descriptor_fields_in_manifest_and_documentation(self):
        files = fixture()
        edits = {
            "bytes": True,
            "stored_bytes": True,
            "sha256": "0" * 64,
            "stored_sha256": "0" * 64,
            "path": ITEM,
            "extra": 1,
        }
        for name in (VERIFY, DOC):
            for field, value in [*edits.items(), ("bytes", 2), ("stored_bytes", 2)]:
                with self.subTest(name=name, field=field, value=value):
                    doc = json.loads(files[INDEX])
                    row = doc["documentation"] if name == DOC else doc["files"][name]
                    row[field] = value
                    self.reject(files | {INDEX: encode(doc) + b"\n"})
            for field in descriptor(name, files[name]):
                with self.subTest(name=name, missing=field):
                    doc = json.loads(files[INDEX])
                    row = doc["documentation"] if name == DOC else doc["files"][name]
                    del row[field]
                    self.reject(files | {INDEX: encode(doc) + b"\n"})

    def test_duplicate_json_members_and_missing_sections(self):
        files = fixture()
        index = files[INDEX]
        doc = json.loads(index)
        for key, value in ((ITEM, doc["files"][ITEM]), ("documentation", doc["documentation"])):
            token = encode(key) + b":" + encode(value)
            self.assertEqual(index.count(token), 1)
            self.reject(files | {INDEX: index.replace(token, token + b"," + token)})
        for key in ("files", "documentation"):
            self.reject(files | {INDEX: encode({k: v for k, v in doc.items() if k != key}) + b"\n"})

    def test_noncanonical_zip_metadata(self):
        for options in (
            dict(mode=0o120777),
            dict(mode=0o100644),
            dict(reverse=True),
            dict(stamp=(2001, 2, 3, 0, 0, 0)),
            dict(method=zipfile.ZIP_DEFLATED),
        ):
            with self.subTest(**options):
                self.reject(fixture(), **options)

    def test_rehashed_corruption_and_surplus_bytes(self):
        files = fixture()
        payload = m.pack(files)
        bad_crc = payload.replace(files[ITEM], b"!" + files[ITEM][1:], 1)
        bad_local_name = payload.replace(ITEM.encode(), ITEM.lower().encode(), 1)
        for raw in (
            bad_crc,
            bad_local_name,
            b"x" + payload,
            payload + b"x",
            payload + payload,
            payload[:-1],
            b"not a zip",
        ):
            with self.subTest(digest=digest(raw)):
                self.assertNotEqual(raw, payload)
                self.assertRaises(ValueError, self.unpack, files[INDEX], raw)
