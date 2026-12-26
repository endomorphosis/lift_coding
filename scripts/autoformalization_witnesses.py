"""Bind the unchanged historical Lean jobs and reconstruct the missing inverse streams."""

from __future__ import annotations

import re
from collections import Counter

if __package__:
    from . import autoformalization_bundle as bundle
else:
    import autoformalization_bundle as bundle

av = bundle.av
require = av.require
same = bundle.same
IMPORT = re.compile(rb"^import (IPFSLogic(?:\.[a-zA-Z0-9_]+)*)$", re.MULTILINE)


def _inverse(term):
    """Return the represented source or the explicit refusal marker."""
    fields = term.split(b"\t")
    if fields[0] == b"MC1":
        require(len(fields) in range(7, 20, 2), "ordered marker arity")
        prefix = fields[1] + (fields[2] + b" " if fields[2] else b"")
        return prefix + b" ".join(fields[3:]) + b"."
    require(term in (b"open/quotationOrIdiom", b"open/structure"), "unknown open marker")
    return b"open/invalidTerm"


def _chains(meta, data, jobs):
    role = "lean24"
    basis = data.document(role, "chains/selection.json")
    result = data.document(role, "chains/results.json")
    rows = data.document(role, "chains/coordinates.json.gz")["records"]
    bundle._false(
        result,
        "formalized",
        "heldout_source",
        "inverse_supplied_source",
        "joint_actor_assumed",
        "legal_authority",
        "meaning_assigned",
        "reserve_scored",
        "semantic_acceptance",
        "training_selected",
    )
    require(
        result["basis"] == bundle._hash(meta, "chains/selection.json")
        and result["release"] == basis["release"]
        and "@" + meta["selection"] + "#" in result["release"]
        and result["geometry"] == basis["geometry"]
        and len(rows) == len({row["rank"] for row in rows}) == basis["rows"] == result["rows"]
        and set(basis["slices"]) == {f"c{i}" for i in range(10)},
        "ordered marker selection",
    )
    counts, accepted, refused = Counter(), Counter(), Counter()
    cursor = 0
    unique = set()
    total_bytes = 0
    products = {}
    for i in range(10):
        key = f"c{i}"
        piece = basis["slices"][key]
        raw = data.read(role, f"chains/{key}.bin.gz")
        terms = data.read(role, f"chains/parse{key}.bin.gz")
        require(
            piece["start"] == cursor
            and av.sha(raw) == piece["sha256"]
            and len(raw) == piece["bytes"],
            "ordered marker slice",
        )
        values = []
        for text, term in zip(raw.split(b"\0"), terms.split(b"\0"), strict=True):
            row = rows[cursor]
            cursor += 1
            require(
                row["selector"]["source_text_sha256"] == av.sha(text)
                and row["bytes"] == len(text)
                and row["characters"] == len(text.decode("utf-8"))
                and row["role"] in ("fit", "unassigned")
                and row["integrity"] in ("screened", "needs_review"),
                "source marker coordinate",
            )
            status = term.partition(b"\t")[0].decode("ascii")
            counts[status] += 1
            group = row["role"] + "/" + row["integrity"]
            decoded = _inverse(term)
            if status == "MC1":
                require(decoded == text, "inverse changes source")
                accepted[group] += 1
                total_bytes += len(text)
                unique.add(av.sha(text))
            else:
                refused[group] += 1
            values.append(decoded)
        same(piece["stop"], cursor, "slice end")
        for mode, source, output in (("parse", raw, terms), ("invert", terms, b"\0".join(values))):
            label = (mode + key).capitalize()
            product = f"{mode}{key}.bin"
            row = jobs[label]
            same(
                row["observation"]["command"],
                ["lean", "-j1", "--run", "InspectChains.lean", mode, "items.bin", product],
                "ordered marker command",
            )
            same(row["inputs"]["items.bin"], av.sha(source), "ordered marker input")
            same(row["products"], {product: av.sha(output)}, "ordered marker output")
            if mode == "invert":
                products[label] = av.sha(output)
    same(dict(counts), result["counts"], "ordered marker results")
    same(dict(accepted), result["split_matches"], "ordered marker matches by role")
    same(dict(refused), result["split_abstentions"], "ordered marker refusals by role")
    require(
        cursor == len(rows)
        and sum(accepted.values()) == result["matches"]
        and sum(refused.values()) == result["declined"]
        and len(unique) == result["unique_sources"]
        and total_bytes == result["successful_source_bytes"],
        "ordered marker totals",
    )
    return products, dict(
        rows=cursor,
        matched=sum(accepted.values()),
        open=sum(refused.values()),
        unique_matched_sources=len(unique),
        by_status=dict(counts),
    )


def _dependencies(tool, read):
    """Walk simple explicit IPFSLogic imports for this fixed tool set."""
    todo = [tool]
    visited = set()
    while todo:
        path = todo.pop()
        if path in visited:
            continue
        visited.add(path)
        source = read(path)
        imports = IMPORT.findall(source)
        require(
            len(imports) == len(re.findall(rb"^import IPFSLogic", source, re.MULTILINE)),
            "unrecognized IPFSLogic import",
        )
        todo.extend(p.decode("ascii").replace(".", "/") + ".lean" for p in imports)
    return {p.removesuffix(".lean") + ".olean" for p in visited if p != tool}


def check(data, headers, objects, reports):
    """Each reusable report must have exactly the same source and compiled imports."""
    jobs = {r["checked"]: r for r in reports}
    require(len(reports) == len(jobs) == 122, "historical witness count")
    inverted, chains = _chains(headers["lean24"], data, jobs)
    inputs = {}
    products = set()
    used = {}
    tools = {}
    for label, row in jobs.items():
        obs = row["observation"]
        cmd = obs["command"]
        require(
            cmd[:3] == ["lean", "-j1", "--run"]
            and len(cmd) > 3
            and re.fullmatch(r"[A-Za-z0-9]+\.lean", cmd[3])
            and obs["stdout"] == "complete\n",
            "historical witness command",
        )
        tool = "Tools/" + cmd[3]
        if tool not in tools:
            tools[tool] = _dependencies(tool, lambda p: data.read("lean24", p))
        imports = {p: v for p, v in row["inputs"].items() if p.endswith(".olean")}
        require(imports.keys() == tools[tool], "historical import closure")
        for path, value in imports.items():
            same(used.setdefault(path, value), value, "conflicting import")
        for path, digest in row["inputs"].items():
            if not path.endswith(".olean"):
                inputs[(label, path)] = digest
                require(path in cmd, "unreferenced witness input")
        for path, digest in row["products"].items():
            require(path in cmd, "unreferenced witness product")
            products.add((label, path, digest))
    require(len(products) == 127, "historical result coverage")
    for role, cache in objects.items():
        meta = headers[role]
        witness = meta["witness_cache"]
        require(
            len(used) == witness["unchanged_imports"]
            and len(jobs) == witness["reused"]
            and av.sha(av.encode(used)) == witness["import_sha256"],
            "historical import pin",
        )
        for path, digest in used.items():
            source = path.removesuffix(".olean") + ".lean"
            require(
                cache[path] == digest
                and bundle._hash(meta, source) == bundle._hash(headers["lean24"], source),
                "historical import changed",
            )
        for tool in tools:
            file = tool.removeprefix("Tools/")
            for label, r in jobs.items():
                if r["observation"]["command"][3] == file:
                    same(inputs[label, file], bundle._hash(meta, tool), "historical tool changed")
        available = {item["sha256"] for item in meta["files"].values()}
        require(set(inputs.values()) <= available, "historical witness input missing")
        require(
            all(
                v == (inverted[label]) if label in inverted else v in available
                for label, _, v in products
            ),
            "historical witness output missing",
        )
    return dict(
        jobs=len(jobs),
        tools=len(tools),
        unchanged_imports=len(used),
        products=len(products),
        reconstructed_products=len(inverted),
        ordered_markers=chains,
    )
