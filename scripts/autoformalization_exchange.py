#!/usr/bin/env python3
"""Recover the IPFSLogic 0.24–0.26 archives and related model experiments."""

from __future__ import annotations

import argparse
import gzip
import io
import sys
import zlib
from pathlib import Path

if __package__:
    from . import autoformalization_bundle as bundle
    from . import autoformalization_civic as civic
    from . import autoformalization_coverage as coverage
    from . import autoformalization_dispatch as dispatch
    from . import autoformalization_library as library
    from . import autoformalization_lossless as lossless
    from . import autoformalization_stopping as stopping
else:
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    import autoformalization_bundle as bundle
    import autoformalization_civic as civic
    import autoformalization_coverage as coverage
    import autoformalization_dispatch as dispatch
    import autoformalization_library as library
    import autoformalization_lossless as lossless
    import autoformalization_stopping as stopping

av = bundle.av
catalog = bundle.catalog
require = av.require
same = bundle.same
DEFAULT = bundle.DEFAULT.with_name("autoformalization-exchange.json")
PACKED = ("packed1", "packed2")
SERIES = {
    **{f"lean{v}": f"logic-library-v{v}" for v in range(24, 27)},
    "inventory": "lean-source-inventory-v1",
    "split": bundle.SERIES["split"],
    "proofs": bundle.SERIES["proofs"],
    "ancestor": "logic-definition-cycles-gb10-v1",
    "prices": "logic-definition-prices-v1",
    "dispatch": "logic-definition-dispatch-v1",
    "dispatchmodel": "logic-definition-dispatch-gb10-v1",
    **{f"judgment{i}": f"constitution-byte-judgment-v{i}" for i in (1, 2)},
    **{f"packed{i}": f"packed-constitution-bytes-gb10-v{i}" for i in (1, 2)},
}
MODELS = {*PACKED, "dispatchmodel", "ancestor"}
PILOTS = {
    "stopping": "hub/dataset/archive-20261223-ipfslogic-stopping-model-438fcba5-8d24c2310a",
    "stoppingmodel": "hub/model/archive-20261223-ipfslogic-stopping-model-438fcba5-ce2fa7ffe6",
    "feedback": "hub/dataset/archive-20261226-ipfslogic-stopping-feedback-52440992-d34ed72720",
    "feedbackmodel": "hub/model/archive-20261226-ipfslogic-stopping-feedback-52440992-2357abc89e",
}
SCHEMAS = {
    **{f"lean{v}": bundle.SCHEMAS["lean24"] for v in range(24, 27)},
    "inventory": "ipfslogic-historical-lean-sources/v1",
    "split": bundle.SCHEMAS["split"],
    "proofs": bundle.SCHEMAS["proofs"],
    "ancestor": "definition-cycle-fit/v1",
    "prices": "definition-proof-payments/v1",
    "dispatch": "definition-multi-agent-returns/v1",
    "dispatchmodel": "definition-review-fit-archive/v1",
    **{k: "constitution-bytes-public/v1" for k in (*PACKED, "judgment1", "judgment2")},
}


def resolve(selection, releases):
    """Require the previous profile's edition, control split and shared archives."""
    require(
        set(selection) == {"schema", "roles", "predecessor", "source", "manifest"}
        and selection["schema"] == "autoformalization-exchange/v1"
        and set(selection["roles"]) == set(SERIES) | set(PILOTS),
        "incomplete or unknown exchange profile",
    )
    old = av.parse(bundle.DEFAULT.read_bytes())
    for field in ("source", "manifest"):
        same(selection[field], old[field], "GraphRAG edition changed")
    same(selection["predecessor"], old["roles"]["lean23"], "wrong 0.23 anchor")
    bundle._pin("lean23", "logic-library-v23", selection["predecessor"], releases)
    for role in ("lean24", "split", "proofs"):
        same(selection["roles"][role], old["roles"][role], f"different {role} control")
    expected = {
        role: f"hub/{'model' if role in MODELS else 'dataset'}/ipfs-uscode-{suffix}"
        for role, suffix in SERIES.items()
    } | PILOTS
    return {
        role: bundle._identity(role, name, selection["roles"][role], releases)
        for role, name in expected.items()
    }


class Contents(bundle.cohort.Contents):
    """Verify the two-file transports before exposing their logical members."""

    def __init__(self, releases, roles, folders):
        super().__init__(releases, roles, folders)
        self.pairs = {}
        for role in PACKED:
            pair = self.members[role]
            require(set(pair) == {"index.json", "payload.zip"}, "physical ZIP inventory")
            files = lossless.read_pair(
                self.folders[role], roles[role]["index"], pair["payload.zip"][1]
            )
            self.pairs[role] = files
            self.members[role] = {p: [len(b), av.sha(b)] for p, b in files.items()}

    def read(self, role, member):
        if role not in self.pairs:
            return super().read(role, member)
        raw = self.pairs[role][member]
        same(self.members[role][member], [len(raw), av.sha(raw)], "changed logical member")
        if member.endswith(".gz"):
            with gzip.GzipFile(fileobj=io.BytesIO(raw)) as stream:
                raw = stream.read(lossless.MAX_MEMBER + 1)
            require(len(raw) <= lossless.MAX_MEMBER, "logical expansion limit")
        return raw


def check(selection, roles, data, manifest, inventories):
    headers = {k: bundle._payloads(data, k, roles[k], schema=SCHEMAS[k]) for k in SERIES}
    return dict(
        packed={
            k: dict(
                files=len(data.pairs[k]),
                bytes=sum(map(len, data.pairs[k].values())),
                payload_sha256=av.sha(lossless.pack(data.pairs[k])),
            )
            for k in PACKED
        },
        libraries=library.check(selection, roles, headers, data, manifest, inventories),
        stopping=stopping.check(roles, data),
        constitution=civic.check(
            {k: roles[k] for k in civic.ROLES}, {k: headers[k] for k in civic.ROLES}, data
        ),
        definitions=dispatch.check(
            {k: roles[k] for k in dispatch.SERIES}, {k: headers[k] for k in dispatch.SERIES}, data
        ),
    )


def recover(selection, table, directory=None, *, download=False, datasets_source=None, out=None):
    releases = table["releases"]
    roles = resolve(selection, releases)
    if out is not None:
        coverage._outputs(roles, directory, None, out, datasets_source, None)
    manifest = av.parse(library.SOURCES.read_bytes())
    inventories = library.sources(manifest, roles, releases)
    report = bundle._report("autoformalization-exchange-report/v1", selection, table, roles)
    report["source_inventory"] = av.sha(av.encode(manifest))
    report["checkout_fixture_checked"] = False
    report["checkout_gitignore_checked"] = False
    if datasets_source is not None:
        version, count = library.checkout(datasets_source, inventories, manifest)
        report.update(
            checkout_version=f"0.{version}.0",
            checkout_files_checked=count,
            checkout_fixture_checked=version == "26",
            checkout_gitignore_checked=True,
        )
    if directory is None:
        require(not download, "pass a recovery directory with --fetch")
        return report
    data, totals = bundle._open(table, roles, directory, download, contents=Contents)
    checks = check(selection, roles, data, manifest, inventories)
    return dict(report, files_checked=True, checks=checks, transfers=totals)


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "directory", nargs="?", type=Path, help="Verify a recovery directory offline"
    )
    parser.add_argument("--fetch", action="store_true", help="Fetch missing members anonymously")
    parser.add_argument(
        "--datasets-source", type=Path, help="Compare a 0.24–0.26 ipfs_datasets_py tree"
    )
    parser.add_argument("--out", type=Path, help="Write a new JSON report")
    options = parser.parse_args(argv)
    try:
        report = recover(
            av.parse(DEFAULT.read_bytes()),
            catalog.load(),
            options.directory,
            download=options.fetch,
            datasets_source=options.datasets_source,
            out=options.out,
        )
        if options.out:
            av.write(options.out.expanduser(), av.encode(report))
        else:
            sys.stdout.buffer.write(av.encode(report))
    except (
        KeyError,
        ValueError,
        TypeError,
        IndexError,
        OSError,
        EOFError,
        RecursionError,
        OverflowError,
        zlib.error,
    ) as exc:
        parser.exit(1, f"exchange: {exc}\n")


if __name__ == "__main__":
    main()
