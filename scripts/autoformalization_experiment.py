#!/usr/bin/env python3
"""Resolve a paired proof, checkpoint and development study. Download only with --fetch."""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

if __package__:
    from . import autoformalization_cohort as cohorts
else:
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    import autoformalization_cohort as cohorts

catalog = cohorts.catalog
av = cohorts.av
require = av.require
DEFAULT = cohorts.DEFAULT.with_name("autoformalization-experiment.json")
PROFILE = "mention-conjunction/v1"
SCHEMA = "uscode-paired-study-recovery/v1"
PACKAGES = {
    "fit": "uscode-paired-supported-conjunctions/v1",
    "model": "ipfs-uscode-conjunction-decoder-snapshots/v1",
    "development": "ipfs-uscode-mention-development-lean/v1",
}
FALSE = ("formalized", "semantic_acceptance", "reserve_scored")
SERIES = {
    "fit": "hub/dataset/ipfs-uscode-conjunction-proofs-v1",
    "model": "hub/model/ipfs-uscode-conjunction-gb10-v1",
    "development": "hub/dataset/ipfs-uscode-conjunction-development-lean-v1",
}


def resolve(study, cohort, items):
    """Bind the source cohort and every public observation without inferring a new default."""
    require(
        set(study)
        == {"schema", "profile", "roles", "split", "source", "cohort", "parent", "promotable"}
        and study["schema"] == SCHEMA
        and study["profile"] == PROFILE
        and study["promotable"] is False,
        "unknown or promoted experiment",
    )
    history = cohorts.resolve(cohort, items)
    require(
        study["cohort"] == av.sha(av.encode(cohort))
        and study["source"] == cohort["source"]
        and study["split"] == cohort["split"]
        and av.OID.fullmatch(study["parent"]),
        "cohort drift",
    )
    roles = study["roles"]
    require(
        set(roles) == set(PACKAGES) and len({r["name"] for r in roles.values()}) == len(PACKAGES),
        "wrong study roles",
    )
    out = {}
    for role, ref in roles.items():
        name = ref["name"]
        require(name == SERIES[role], "wrong role or study generation")
        entry = items[name]
        receipt = catalog._receipt(name, entry)
        target = (
            ("model", "Publicus/legal-ir-autoencoder")
            if role == "model"
            else ("dataset", "Publicus/autoformalization-artifacts")
        )
        require((entry["repo_type"], entry["repo_id"]) == target, "unexpected repository")
        indices = [v[2] for v in entry["files"] if v[0] == "index.json"]
        require(
            set(ref) == {"name", "revision", "index", "receipt"}
            and indices == [ref["index"]]
            and ref["revision"] == entry["revision"]
            and ref["receipt"] == entry["receipt_sha256"],
            "wrong recovery input",
        )
        out[role] = dict(
            ref, link=catalog.url(entry), files=len(receipt["files"]), bytes=receipt["verified_bytes"]
        )
    return history, out


def check_headers(study, history, roles, headers):
    require(set(headers) == set(PACKAGES), "role count")
    for k, header in headers.items():
        require(
            header["schema"] == PACKAGES[k]
            and header["split"] == study["split"]
            and all(header[f] is False for f in FALSE),
            "scope mismatch",
        )
    fit, model, dev = (headers[k] for k in ("fit", "model", "development"))
    require(
        fit["admitted"]
        is fit["legal_authority"]
        is fit["normative_truth"]
        is fit["heldout_source"]
        is False,
        "unsupported proof claim",
    )
    require(
        model["source"] == study["source"]
        and model["production_candidate"]
        is model["permission_to_deploy"]
        is model["legal_authority"]
        is False
        and model["proof_revision"] == roles["fit"]["revision"]
        and model["proof_index"] == roles["fit"]["index"],
        "model requires the chosen proof cache",
    )
    require(
        dev["admitted"]
        is dev["model_updated"]
        is dev["legal_acceptance"]
        is dev["permission_to_deploy"]
        is False
        and dev["role"] == "development"
        and dev["model_revision"] == roles["model"]["revision"]
        and dev["model_index"] == roles["model"]["index"]
        and dev["proof_revision"] == history["contrast"]["revision"]
        and dev["compiler"] == fit["compiler"],
        "development requires the chosen model and contrast inputs",
    )


def separation(fit, development):
    """Reject shared source identities or a connected component split across roles."""
    seen = set()
    groups = set()
    for role, positions in (("fit", fit), ("development", development)):
        require(type(positions) is list and positions, "empty observation group")
        now = set()
        for r in positions:
            x = r["coordinate"]
            require(
                r["role"] == role
                and r["task"] == "passive"
                and type(r["component"]) is int
                and r["component"] >= 0
                and type(x["rank"]) is int
                and x["rank"] >= 0
                and type(x["source_span_id"]) is str
                and x["source_span_id"].startswith("uscode-span-")
                and av.HASH.fullmatch(x["source_span_id"].removeprefix("uscode-span-"))
                and r["component"] not in groups,
                "overlapping groups or roles",
            )
            now.add(r["component"])
            for field in ("rank", "source_span_id"):
                identity = field, x[field]
                require(identity not in seen, "repeated passage")
                seen.add(identity)
        groups.update(now)
    return len(groups)


def match_weights(training, observed):
    """Compare ordered final tensors and inference files, with no weights deserialized."""
    expected = []
    for group, seed in zip(training["training_receipts"], (1729, 2718, 3141), strict=True):
        require(type(group["seed"]) is int and group["seed"] == seed, "wrong seed")
        for model, arm in zip(group["models"], ("control", "support", "compact"), strict=True):
            require(
                model["arm"] == arm
                and all(av.HASH.fullmatch(model[k]) for k in ("final_state", "weight_file")),
                "wrong model roster",
            )
            expected.append([seed, arm, model["final_state"], model["weight_file"]])
    require(len({x[2] for x in expected}) == len({x[3] for x in expected}) == 9, "model reused")
    observed = [[s["seed"], s["arm"], s["final"], s["weight_file"]] for s in observed]
    cohorts._same(expected, observed, "inference ran on different weights")
    return expected


def check_state(name, state, weights, plan, read):
    """Read data only. Confirm exact epoch boundaries, file hashes and final tensors."""
    model = av.parse(weights)
    training = model["training"]
    fingerprint = lambda value: av.sha(av.encode(value)[:-1])
    require(
        training["schema"] == "paired-copy-initialized-cuda/v1"
        and state == training["final_state_sha256"] == fingerprint(model["weights"])
        and training["evidence_sha256"] == plan["evidence"]
        and training["choices_sha256"] == plan["choices"]
        and training["training_pairs_sha256"] == plan["training"]
        and training["evaluation_used_for_updates"] is training["authority"] is False,
        "checkpoint lineage",
    )
    epochs = training["epoch_checkpoints"]
    contract = None
    for e, desc in zip((16, 32), epochs, strict=True):
        body = read("model", f"{name}-epoch-{e}.json.gzip")
        h = av.sha(body)
        cohorts._same(
            desc,
            dict(epoch=e, bytes=len(body), sha256=h, file=f"epoch-{e:03d}-{h}.json"),
            "epoch bytes",
        )
        record = av.parse(body)
        require(
            record["schema"] == "paired-copy-checked-epoch/cuda-v1"
            and type(record["epoch"]) is int
            and record["epoch"] == e
            and type(record["updates"]) is int
            and record["updates"] * 32 == e * plan["updates"]
            and av.HASH.fullmatch(record["contract"])
            and (contract is None or contract == record["contract"]),
            "epoch identity",
        )
        contract = record["contract"]
        if e == 32:
            require(fingerprint(record["weights"]) == state, "restart tensor mismatch")


def check_study(study, history, roles, data):
    home = {k: data.document(k, "index.json") for k in roles}
    check_headers(study, history, roles, home)

    # Recompute each link from the checked member bytes, including compressed members.
    def join(a, source, b, copy):
        payload = data.read(a, source)
        require(payload == data.read(b, copy), "changed copy of " + source)
        return av.sha(payload)

    require(
        join("model", "index.json", "development", "archive.json.gz") == roles["model"]["index"],
        "model index",
    )
    gate = join("fit", "prior/receipt.json.gz", "development", "gate.json.gz")
    membership = data.document("development", "gate.json.gz")
    require(
        membership["train_only"] is True
        and membership["prior_checkpoint_reuse"] is membership["heldout_source"] is False
        and membership["index"] == history["current"]["index"]
        and membership["revision"] == history["current"]["revision"]
        and membership["split"] == study["split"]
        and gate == home["fit"]["prior_gate"],
        "membership drift",
    )
    for label in ("lookup", "passive", "contrast"):
        parent = {k: history[label][k] for k in ("receipt", "index", "revision")}
        require(membership["caches"][label] == parent, "prior evidence changed")
        if label != "contrast":
            require(home["fit"]["input_sources"][label] == parent, "proof lineage changed")
    plan = data.document("model", "plan.json.gzip")
    require(
        plan["split"] == study["split"]
        and plan["source"] == study["source"]
        and plan["inputs"]["gate"] == gate
        and plan["evidence"] == roles["fit"]["index"]
        and plan["proof_revision"] == roles["fit"]["revision"]
        and plan["training"] == join("fit", "training.json.gz", "model", "pairs.json.gzip")
        and plan["choices"] == join("fit", "actions.json.gz", "model", "choices.json.gzip"),
        "training inputs",
    )
    groups = []
    for site, role, name in [
        ("fit", "model", "role.json.gzip"),
        ("development", "development", "coords.json.gz"),
    ]:
        raw = data.read(role, name)
        meta = membership["members"]["passive/" + site + "/coordinates"]
        require(
            meta["sha256"] == av.sha(raw) and meta["bytes"] == len(raw), "wrong coordinate roster"
        )
        coords = data.rows(role, name)
        require(type(meta["count"]) is int and meta["count"] == len(coords), "membership count")
        groups.append(coords)
    total = separation(*groups)
    training = data.document("model", "report.json")
    outcome = data.document("development", "outcome.json.gz")
    require(
        training["production_candidate"]
        is outcome["training_execution"]
        is outcome["reserve_scored"]
        is False
        and outcome["updates"] == 0
        and type(outcome["updates"]) is int
        and outcome["evaluation_only"] is True
        and outcome["plan"] == av.sha(data.read("model", "plan.json.gzip"))
        and av.sha(data.read("development", "outcome.json.gz"))
        == home["development"]["inference_result"],
        "evaluation scope",
    )
    weights = match_weights(training, outcome["records"])
    results = []
    for (seed, arm, state, file_hash), record in zip(weights, outcome["records"], strict=True):
        name = str(seed) + "-" + arm
        require(
            av.sha(data.read("model", name + "-weights.json.gzip")) == file_hash
            and av.sha(data.read("development", "predictions/" + name + ".json.gz"))
            == record["predictions"]["plain_sha256"],
            "checkpoint or trace changed",
        )
        check_state(name, state, data.read("model", name + "-weights.json.gzip"), plan, data.read)
        c = record["channels"]["greedy"]
        require(c["counts"]["rows"] == len(groups[1]), "scoring denominator")
        results.append(
            dict(
                seed=seed,
                arm=arm,
                weights=file_hash,
                tensors=state,
                both=c["counts"]["both"],
                negated=c["strata"]["polarity"]["negated"]["both"],
            )
        )
    items = home["fit"]["checks"]
    dev = data.document("development", "native.json.gz")
    require(
        items["positions"] == len(groups[0]) == training["positions"]
        and dev["checked"] == len(groups[1]),
        "position count",
    )
    return dict(
        fit=len(groups[0]),
        development=len(groups[1]),
        components=total,
        models=results,
        training_source=plan["source_commit"],
        published_source=study["parent"],
        checked_fit_statements=items["named"],
        checked_development_statements=dev["reports"],
    )


def recover(study, cohort, table, directory=None, *, download=False):
    history, roles = resolve(study, cohort, table["releases"])
    summary = dict(
        study=av.sha(av.encode(study)),
        profile=study["profile"],
        split=study["split"],
        roles=roles,
        cohort=study["cohort"],
        source=study["source"],
        files_checked=False,
        model_loaded=False,
        legal_authority=False,
        lean_executed=False,
        training_authorized=False,
        promoted=False,
    )
    if directory is None:
        require(not download, "specify a recovery directory")
        return summary
    folders = {
        k: Path(catalog.fetch(table, m["name"], directory, verify_only=not download)["directory"])
        for k, m in roles.items()
    }
    report = check_study(study, history, roles, cohorts.Contents(table["releases"], roles, folders))
    return dict(
        summary,
        files_checked=True,
        checks=report,
        directories={k: str(v) for k, v in folders.items()},
    )


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "directory", nargs="?", type=Path, help="Read a previously recovered experiment"
    )
    parser.add_argument(
        "--fetch", action="store_true", help="Fetch and verify missing files anonymously"
    )
    parser.add_argument(
        "--selection", type=Path, default=DEFAULT, help="Reviewed inputs from a trusted checkout"
    )
    args = parser.parse_args()
    try:
        answer = recover(
            av.parse(args.selection.read_bytes()),
            av.parse(cohorts.DEFAULT.read_bytes()),
            catalog.load(),
            args.directory,
            download=args.fetch,
        )
        sys.stdout.buffer.write(av.encode(answer))
    except (ValueError, OSError, TypeError, KeyError, IndexError, RecursionError, EOFError) as exc:
        parser.exit(1, f"experiment: {exc}\n")


if __name__ == "__main__":
    main()
