#!/usr/bin/env python3
"""Recover a reviewed pair of model studies and verify their source and proof lineage."""

from __future__ import annotations

import argparse
import gzip
import io
import json
import sys
from pathlib import Path

if __package__:
    from . import autoformalization_catalog as catalog
else:
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    import autoformalization_catalog as catalog

av = catalog.av
require = av.require
DEFAULT = catalog.DEFAULT_CATALOG.with_name("autoformalization-cohort.json")
TASKS = ("classes", "passive")
EVIDENCE = ("classes", "passive", "contrast", "lookup", "map")
ROLES = (*EVIDENCE, "spans", "current", *("model_" + task for task in TASKS))
SCHEMA = "uscode-conditional-study/v1"
LIMIT = 48 * 1024 * 1024


def _canonical(value):
    return json.dumps(
        value, sort_keys=True, ensure_ascii=False, separators=(",", ":"), allow_nan=False
    ).encode()


def _same(a, b, message):
    require(_canonical(a) == _canonical(b), message)


def resolve(selection, releases):
    """Join explicit catalog records. Never choose a release by sorting names or dates."""
    require(
        selection["schema"] == SCHEMA
        and set(selection) == {"schema", "roles", "source", "manifest", "split", "version"},
        "unexpected study fields",
    )
    for k in ("manifest", "split"):
        require(av.HASH.fullmatch(selection[k]), "invalid digest")
    require(av.OID.fullmatch(selection["source"]), "invalid source")
    require(
        type(selection["version"]) is int and selection["version"] >= 10,
        "unsupported study version",
    )
    roles = selection["roles"]
    require(set(roles) == set(ROLES), "incomplete study")
    require(len({r["name"] for r in roles.values()}) == len(roles), "reused release")
    result = {}
    for role in ROLES:
        pin = roles[role]
        name = pin["name"]
        member = releases[name]
        receipt = catalog._receipt(name, member)
        model = role.startswith("model_")
        kind, repo = (
            ("model", "Publicus/legal-ir-autoencoder")
            if model
            else ("dataset", "Publicus/autoformalization-artifacts")
        )
        require((member["repo_type"], member["repo_id"]) == (kind, repo), "repository mismatch")
        if model:
            task = role.removeprefix("model_")
            require(
                name == f"hub/model/ipfs-uscode-{task}-gb10-split-v{selection['version']}",
                "wrong model series",
            )
        if role == "current":
            require(
                name == f"hub/dataset/ipfs-uscode-training-cache-map-v{selection['version']}",
                "wrong map series",
            )
        require(
            set(pin) == {"name", "receipt", "index"} and pin["receipt"] == member["receipt_sha256"],
            "receipt mismatch",
        )
        hashes = [x[2] for x in member["files"] if x[0] == "index.json"]
        require(hashes == [pin["index"]], "ambiguous or missing archive index")
        result[role] = dict(
            **pin,
            revision=member["revision"],
            repo=repo,
            path=member["prefix"] + "/index.json",
            link=catalog.url(member),
            files=len(receipt["files"]),
            bytes=receipt["verified_bytes"],
        )
    return result


class Contents:
    """Read only files described by verified public receipts, with bounded expansion."""

    def __init__(self, releases, roles, folders):
        self.folders = folders
        self.members = {
            k: {v[0]: v[1:3] for v in releases[m["name"]]["files"]} for k, m in roles.items()
        }

    def read(self, role, member):
        n, h = self.members[role][member]
        p = self.folders[role] / member
        require(
            p.resolve(strict=True) == p and p.is_file() and n == p.stat().st_size <= LIMIT,
            "unexpected study file",
        )
        with p.open("rb") as stream:
            b = stream.read(n + 1)
        require(len(b) == n and av.sha(b) == h, "study file changed")
        if member.endswith((".gz", ".gzip")):
            with gzip.GzipFile(fileobj=io.BytesIO(b)) as stream:
                b = stream.read(LIMIT + 1)
            require(len(b) <= LIMIT, "oversized member")
        return b

    def document(self, role, name):
        return av.parse(self.read(role, name))

    def rows(self, role, member):
        return av.parse(b'{"rows":' + self.read(role, member) + b"}")["rows"]


def validate_release(selection, roles, idx):
    """Validate the release chain and the distinct role of the preceding map."""
    src = selection["source"]
    release = "hf:justicedao/ipfs_uscode@" + src + "#manifest-sha256:" + selection["manifest"]
    version = "v" + str(selection["version"])
    current = idx["current"]
    for role, x in idx.items():
        require(
            x["formalized"] is False and x["semantic_acceptance"] is False,
            "unsupported authority claim",
        )
        key = "release" if role in ("classes", "passive", "contrast") else "source"
        require(x[key] == (release if role in EVIDENCE else src), "source revision mismatch")
    require(
        current["schema"] == "ipfs-uscode-training-cache-map/" + version
        and current["split"] == selection["split"]
        and current["previous"] == roles["map"]["index"]
        and current["span_archive"] == roles["spans"]["index"]
        and current["revisions"]
        == dict(map=roles["map"]["revision"], evidence=roles["spans"]["revision"]),
        "map versions do not join",
    )
    for flag in (
        "role_reassignment",
        "automatic_admission",
        "training_qualified",
        "graph_text_replaced",
    ):
        require(current[flag] is False, "unsupported map policy")
    old = idx["map"]
    require(
        old["corpus_revision"] == src and old["training_authorized"] is False,
        "previous map revision mismatch",
    )
    for role in EVIDENCE:
        require(idx[role]["partition"] == old["partition"], "different corpus split")
        if role in ("passive", "contrast"):
            require(
                idx[role]["lookup"] == roles["lookup"]["index"]
                and idx[role]["inventory"] == idx["lookup"]["inventory"]
                and idx[role]["manifest"] == selection["manifest"],
                "passive lookup mismatch",
            )
    _same(
        idx["spans"]["previous"],
        {
            k: {field: roles[k][field] for field in ("repo", "revision", "path", "index")}
            for k in EVIDENCE
        },
        "span dependencies changed",
    )
    for task in TASKS:
        m = idx["model_" + task]
        require(
            m["schema"] == "ipfs-uscode-paired-decoder-snapshots/v2"
            and m["profile"] == version + "-" + task
            and m["review_hold"] is False
            and m["proof_revision"] == roles["current"]["revision"]
            and m["proof_index"] == roles["current"]["index"]
            and m["split"] == selection["split"],
            "incompatible or quarantined model",
        )
        for flag in (
            "permission_to_deploy",
            "legal_authority",
            "reserve_scored",
            "heldout_evaluated",
            "source_complete",
            "full_legal_text_decoded",
        ):
            require(m[flag] is False, "unexpected model claim")


def check_split(partition):
    require(set(partition) == set(TASKS), "unexpected tasks")
    seen = set()
    for task in TASKS:
        require(set(partition[task]) == {"fit", "development", "reserved"}, "unexpected partition")
        for group in partition[task].values():
            require(
                type(group) is list
                and group
                and all(type(i) is int and i >= 0 for i in group)
                and sorted(set(group)) == group
                and not seen.intersection(group),
                "rank overlap",
            )
            seen.update(group)


def _unique(rows, key):
    result = {}
    for r in rows:
        i = key(r)
        require(type(i) is int and i >= 0 and i not in result, "invalid or duplicate source rank")
        result[i] = r
    return result


def _proofs(data):
    out = {}
    for role in ("classes", "passive", "contrast"):
        members = [n for n in data.members[role] if n.endswith("/checked.jsonl.gz")]
        require(members, "missing proof record list")
        for member in members:
            for b in data.read(role, member).splitlines():
                r = av.parse(b)
                i = r["rank"]
                require(type(i) is int and i >= 0 and i not in out, "duplicate proof rank")
                out[i] = (role, r)
    return out


def _fit_row(task, pos, old, group, span, proof, pairs):
    i = pos["rank"]
    co = old["coordinate"]
    require(
        type(i) is type(co["rank"]) is type(span["rank"]) is type(group) is int
        and type(old["has_scope_prefix"]) is bool
        and old["task"] == span["task"] == task
        and co["rank"] == i == span["rank"]
        and span["role"] == old["role"] == "fit"
        and group >= 0,
        "wrong fit role",
    )
    require(
        span["coordinate_sha256"] == av.sha(_canonical(old) + b"\n")
        and span["entry_cid"] == co["entry_cid"]
        and span["source_text_sha256"] == co["source_text_sha256"]
        and span["has_scope_prefix"] is old["has_scope_prefix"],
        "source mismatch",
    )
    _same(old["span"], span["span"], "passage changed")
    role, checked = proof
    require(
        role == old["evidence"] == ("classes" if task == "classes" else "passive")
        and old["proof_record"] == av.sha(_canonical(checked))
        and checked["role"] == "fit"
        and i == checked["rank"]
        and old["binding"] == span["binding"] == checked["binding"],
        "proof does not cover fit position",
    )
    if task == "classes":
        require(checked["source_span_id"] == co["source_span_id"], "different span")
    key = "text_sha256" if task == "classes" else "source_sha256"
    require(checked[key] == co["source_text_sha256"], "different source digest")
    goals = checked["goals"]
    require(
        type(goals) is list
        and goals
        and all(type(g) is str and g for g in goals)
        and len(set(goals)) == len(goals)
        and goals == old["goals"],
        "different proof targets",
    )
    _same(
        pos["row"],
        dict(old, component=group, previous_component=old["component"]),
        "source coordinates changed during regrouping",
    )
    for d, r in zip(("encode", "decode"), pairs, strict=True):
        require(
            r["id"] == co["source_span_id"] + "/" + d + ("/0" if task == "passive" else "")
            and r["direction"] == d,
            "training directions detached from source",
        )
    return goals


def _action(spec, text, forward):
    """Decode fixed ternary output tokens as data. No execution of an archive's codec."""
    fields = text.split(" ")
    prefix, key, n = ("label", "relations", 6) if forward else ("cue", "cues", 5)
    require(len(fields) == n and fields[0] == prefix, "wrong passive action")
    digits = fields[1:4]
    require(all(x in ("code0", "code1", "code2") for x in digits), "unknown trit")
    i = int("".join(x[-1] for x in digits), 3)
    require(i < len(spec[key]), "unknown code")
    sign = "sign" if forward else "quant"
    require(fields[4] in [sign + x for x in spec["polarities"]], "unknown sign")
    if forward:
        require(fields[5] in ["proof" + k for k in spec["terms"]], "unknown style")
    return " ".join([prefix + spec[key][i], *fields[4:]])


def _validate_choices(task, rows, opt, spec, claim, feature_pin):
    """Bind the training pair and both negative actions to the original proof-cache records."""
    first, second = rows
    target = first["target"]
    require(
        opt["id"] == first["id"]
        and opt["target"] == target
        and type(opt["reward"]) is float
        and opt["reward"] == 1.0
        and type(opt["rejected"]) is list
        and len(opt["rejected"]) == 2
        and len({target, *opt["rejected"]}) == 3,
        "changed training choices",
    )
    if task == "classes":
        neg = {
            "allIn": "allOut",
            "allOut": "allIn",
            "inPossible": "outPossible",
            "outPossible": "inPossible",
        }
        other = {
            "allIn": "inPossible",
            "allOut": "outPossible",
            "inPossible": "allIn",
            "outPossible": "allOut",
        }
        choice = claim["choice"]
        body, space, tag = target.rpartition(" ")
        require(
            space
            and tag == "read" + choice
            and opt["rejected"] == [body + " read" + alt[choice] for alt in (neg, other)],
            "changed class alternatives",
        )
        plain = rows
    else:
        decoded = _action(spec, target, True)
        back = _action(spec, second["target"], False)
        plain = [dict(first, target=decoded), dict(second, target=back)]
        suffix = decoded.split(" ")[-1]

        def reading(info):
            return "label" + info["relation"] + " sign" + info["polarity"] + " " + suffix

        original = claim["mention"]
        require(
            decoded == reading(original) and original["key"] + "/encode/0" == first["id"],
            "detached mention",
        )
        for j, (other, encoded) in enumerate(zip(claim["rivals"], opt["rejected"], strict=True)):
            goal = f"IndexedPowers.Rank{claim['rank']}.separation{j}"
            changed = [k for k in ("relation", "polarity") if original[k] != other[k]]
            require(
                other["lemma"] == goal
                and goal in claim["goals"]
                and changed == [other["changed"]]
                and _action(spec, encoded, True) == reading(other),
                "unmatched separation",
            )
    require(av.sha(_canonical(plain)) == feature_pin, "training features differ from source")


def check_study(selection, roles, data):
    idx = {role: data.document(role, "index.json") for role in ROLES}
    validate_release(selection, roles, idx)
    split = data.read("current", "split.json")
    require(av.sha(split) == selection["split"], "different split")
    partition = av.parse(split)
    check_split(partition)
    book = data.document("current", "assignment.json")
    _same(book["split"], partition, "inconsistent assignments")
    remap = {}
    for a, b in book["remap"]:
        require(
            type(a) is type(b) is int and 0 <= a and 0 <= b and a not in remap, "invalid regrouping"
        )
        remap[a] = b
    spans = _unique(
        (av.parse(x) for x in data.read("spans", "spans.gzip").splitlines()), lambda x: x["rank"]
    )
    alphabet = data.document("spans", "alphabet.json")
    proof = _proofs(data)
    goals = set()
    components = {}
    span_ids = set()
    result = {}
    for task in TASKS:
        model = "model_" + task
        archive = idx[model]
        old = {}
        for stage in ("fit", "development"):
            prior = _unique(
                data.rows("spans", task + "/" + stage + ".json.gz"),
                lambda z: z["coordinate"]["rank"],
            )
            require(not set(prior).intersection(old), "ambiguous old role")
            old.update(prior)
            for rank in partition[task][stage]:
                row = prior[rank]
                group = remap[row["component"]]
                require(
                    row["role"] == components.setdefault(group, stage) == stage,
                    "component spans different roles",
                )

        def member(name, task_model=model, current_archive=archive):
            key = name + ".json.gzip"
            record = current_archive["files"][key]
            b = data.read(task_model, key)
            require(
                record["path"] == key
                and record["sha256"] == av.sha(b)
                and type(record["bytes"]) is int
                and record["bytes"] == len(b),
                "model member mismatch",
            )
            return b

        rows = av.parse(b'{"rows":' + member("role") + b"}")["rows"]
        pairs = av.parse(b'{"rows":' + member("pairs") + b"}")["rows"]
        choices = av.parse(b'{"rows":' + member("choices") + b"}")["rows"]
        plan = av.parse(member("plan"))
        fit = partition[task]["fit"]
        require(
            plan["task"] == task
            and plan["source"] == selection["source"]
            and plan["training"] == av.sha(member("pairs"))
            and plan["choices"] == av.sha(member("choices"))
            and plan["split"] == selection["split"]
            and plan["hub"] == roles["current"]["revision"]
            and plan["evidence"] == roles["current"]["index"] == plan["map"]
            and plan["prior_checkpoint_reuse"] is False
            and plan["parent_checkpoint"] is None
            and plan["reserved_used"] is False
            and type(plan["fit_positions"]) is int
            and plan["fit_positions"] == len(fit) == len(rows) == len(choices)
            and len(pairs) == len(fit) * 2,
            "model plan mismatch",
        )
        n = len(goals)
        for j, (rank, row) in enumerate(zip(fit, rows, strict=True)):
            g = _fit_row(
                task,
                dict(row=row, rank=rank),
                old[rank],
                remap[old[rank]["component"]],
                spans[rank],
                proof[rank],
                pairs[2 * j : 2 * j + 2],
            )
            _validate_choices(
                task,
                pairs[2 * j : 2 * j + 2],
                choices[j],
                alphabet,
                proof[rank][1],
                row["features"],
            )
            ident = row["coordinate"]["source_span_id"]
            require(ident not in span_ids and not goals.intersection(g), "duplicate span or goal")
            span_ids.add(ident)
            goals.update(g)
        result[task] = dict(
            positions=len(fit), directions=len(pairs), conditional_goals=len(goals) - n
        )
    return dict(
        fit=result,
        source_spans=len(span_ids),
        conditional_goals=len(goals),
        checked_cached_records=len(proof),
        fit_and_development_groups=len(components),
    )


def recover(selection, table, destination=None, *, download=False):
    releases = table["releases"]
    roles = resolve(selection, releases)
    out = dict(
        selection=av.sha(av.encode(selection)),
        snapshot=table["snapshot"],
        roles=roles,
        source=selection["source"],
        split=selection["split"],
        files_checked=False,
        model_loaded=False,
        training_authorized=False,
        lean_executed=False,
        legal_authority=False,
    )
    if destination is None:
        require(not download, "explicit directory required")
        return out
    folders = {}
    for role, meta in roles.items():
        info = catalog.fetch(table, meta["name"], destination, verify_only=not download)
        folders[role] = Path(info["directory"])
    report = check_study(selection, roles, Contents(releases, roles, folders))
    return dict(
        out, checks=report, files_checked=True, directories={k: str(p) for k, p in folders.items()}
    )


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "directory", nargs="?", type=Path, help="Check the files in this recovery directory"
    )
    parser.add_argument("--fetch", action="store_true", help="Download missing files anonymously")
    parser.add_argument("--out", type=Path, help="Save the report to a new file")
    args = parser.parse_args()
    try:
        result = recover(
            av.parse(DEFAULT.read_bytes()), catalog.load(), args.directory, download=args.fetch
        )
        if args.out:
            av.write(args.out, av.encode(result))
        else:
            sys.stdout.buffer.write(av.encode(result))
    except (ValueError, TypeError, OSError, KeyError, IndexError, RecursionError, EOFError) as exc:
        parser.exit(1, f"cohort: {exc}\n")


if __name__ == "__main__":
    main()
