#!/usr/bin/env python3
"""Resolve a reusable job recipe once and publish its local results together.

Workers read plain JSON. This module never launches a worker, changes Git refs or
contacts a remote service. See docs/autoformalization-handoff.md.
"""

from __future__ import annotations

import argparse
import json
import re
import sys
from pathlib import Path

if __package__:
    from . import autoformalization_versions as av
else:
    # A direct invocation also works in isolated Python mode, outside a checkout.
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    import autoformalization_versions as av


SCHEMA = "autoformalization-handoff/v1"
FILE = "handoff.json"
SLOT = "{shard}"
SEGMENT = re.compile(r"[A-Za-z0-9][A-Za-z0-9_.-]*")


def _segment(text):
    av.require(isinstance(text, str) and SEGMENT.fullmatch(text), f"invalid role or shard {text!r}")
    return text


def _recipe(recipe, shard):
    """Substitute a single literal name segment. Never evaluate text or paths."""
    av.require(
        type(recipe) is dict and recipe.keys() == {"inputs", "outputs"},
        "expected inputs and outputs",
    )
    result = {}
    uses_shard = False
    paths = set()
    for side, fields in (("inputs", {"kind", "name"}), ("outputs", {"kind", "name", "path"})):
        rows = recipe[side]
        av.require(type(rows) is dict, f"expected {side} object")
        names = set()
        result[side] = {}
        for role, row in rows.items():
            _segment(role)
            av.require(
                type(row) is dict and row.keys() == fields and row["kind"] in av.KINDS,
                f"invalid {side} role {role}",
            )
            name = row["name"]
            av.require(isinstance(name, str), "expected version name")
            if SLOT in name.split("/"):
                uses_shard = True
                name = "/".join(_segment(shard) if bit == SLOT else bit for bit in name.split("/"))
            av.require(av.key(name) not in names, f"duplicate {side} name {name}")
            names.add(name)
            if side == "outputs":
                rel = row["path"]
                av.require(
                    isinstance(rel, str)
                    and rel not in paths
                    and rel.split("/")[0] != FILE
                    and all(SEGMENT.fullmatch(bit) for bit in rel.split("/")),
                    f"invalid output path {rel!r}",
                )
                paths.add(rel)
            result[side][role] = dict(row, name=name)
    av.require(uses_shard == (shard is not None), "supply a shard exactly when the recipe uses one")
    av.require(result["outputs"], "expected at least one output")
    return result


def _names(items):
    return [row["name"] for row in items.values()]


def _inputs(roles, ticket, records):
    av.require(
        sorted(_names(roles["inputs"])) == sorted(ticket["inputs"])
        and sorted(_names(roles["outputs"])) == sorted(ticket["outputs"]),
        "ticket roles changed",
    )
    inputs = {}
    for role, row in roles["inputs"].items():
        artifact = records[row["name"]]["artifact"]
        av.require(artifact["kind"] == row["kind"], f"input kind changed for {role}")
        inputs[role] = artifact
    return inputs


def _packet(spec, shard, directory, ticket, roles, inputs):
    outputs = {
        role: dict(row, path=str(directory / row["path"])) for role, row in roles["outputs"].items()
    }
    body = dict(
        schema=SCHEMA,
        directory=av.describe("directory", directory),
        recipe=spec,
        shard=shard,
        ticket=ticket,
        inputs=inputs,
        outputs=outputs,
    )
    return dict(body, sha256=av.sha(av.encode(body)))


def prepare(store, recipe, directory, *, agent, shard=None):
    """Bind a recipe to one snapshot and a newly created attempt directory."""
    roles = _recipe(recipe, shard)
    ticket = store.ticket(_names(roles["inputs"]), _names(roles["outputs"]), agent=agent)
    location = Path(directory).expanduser().absolute()
    root = location.parent.resolve(strict=True) / location.name
    # ticket() already read and checked each input. Use those exact version IDs
    # to render roles without hashing large checkpoints a second time.
    records = {name: store.version(name, ref) for name, ref in ticket["inputs"].items()}
    inputs = _inputs(roles, ticket, records)
    root.mkdir(mode=0o700)
    packet = _packet(recipe, shard, root, ticket, roles, inputs)
    path = root / FILE
    av.write(path, av.encode(packet))
    return path


def open_handoff(store, path):
    """Recheck the immutable version IDs and the current bytes of their artifacts."""
    path = Path(path).expanduser().absolute()
    av.require(path.name == FILE and path.resolve(strict=True) == path, "redirected handoff")
    doc = av.parse(path.read_bytes())
    body = {k: v for k, v in doc.items() if k != "sha256"}
    av.require(doc["sha256"] == av.sha(av.encode(body)), "handoff changed")
    av.require(doc["directory"] == av.describe("directory", path.parent), "work directory changed")
    roles = _recipe(doc["recipe"], doc["shard"])
    inputs = _inputs(roles, doc["ticket"], store.pinned(doc["ticket"]))
    expected = _packet(doc["recipe"], doc["shard"], path.parent, doc["ticket"], roles, inputs)
    av.require(av.encode(doc) == av.encode(expected), "handoff bindings differ")
    return doc


def status(store, path):
    """Preview direct version changes since preparation, without checking output existence."""
    ticket = open_handoff(store, path)["ticket"]
    head = store.snapshot()

    def changed(side):
        return sorted(k for k, v in ticket[side].items() if head["heads"].get(k) != v)

    return dict(
        snapshot=head["id"],
        base=ticket["base"],
        agent=ticket["agent"],
        changed_inputs=changed("inputs"),
        changed_outputs=changed("outputs"),
    )


def publish(store, path):
    """Collect the fixed output set after its owner closes, with the original ticket."""
    doc = open_handoff(store, path)
    results = {}
    for row in doc["outputs"].values():
        target = Path(row["path"])
        av.require(target.resolve(strict=True) == target, "redirected output")
        if row["kind"] == "git":
            av.require(
                target.is_file() and target.stat().st_size in (40, 41), "expected Git ID file"
            )
            value = target.read_bytes().removesuffix(b"\n").decode("ascii")
        else:
            value = target
        results[row["name"]] = av.describe(row["kind"], value)
    return store.publish(doc["ticket"], results)


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--store", type=Path, default=av.DEFAULT)
    commands = parser.add_subparsers(dest="action", required=True)
    create = commands.add_parser("prepare", help="resolve roles into a new private work directory")
    create.add_argument("recipe", type=Path)
    create.add_argument("directory", type=Path)
    create.add_argument("--agent", required=True)
    create.add_argument("--shard", help="one name segment for a recipe with {shard}")
    for command in ("status", "publish"):
        commands.add_parser(command).add_argument("handoff", type=Path)
    args = parser.parse_args(argv)
    store = av.Versions(args.store)
    if args.action == "prepare":
        recipe = av.parse(args.recipe.read_bytes())
        path = prepare(store, recipe, args.directory, agent=args.agent, shard=args.shard)
        result = {"handoff": str(path)}
    elif args.action == "status":
        result = status(store, args.handoff)
    else:
        result = publish(store, args.handoff)
    print(json.dumps(result, sort_keys=True, indent=2))


if __name__ == "__main__":
    try:
        main()
    except (ValueError, KeyError, OSError, TypeError, RecursionError) as error:
        sys.exit(f"handoff failed: {error}")
