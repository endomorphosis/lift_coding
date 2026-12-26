"""Check Constitution byte studies using already verified logical archive members.

The caller owns publication identity, ZIP validation and inner inventories. This
module checks domain joins only. It never imports an archive member or loads weights.
"""

from __future__ import annotations

import hashlib
import struct
from collections import defaultdict

if __package__:
    from . import autoformalization_bundle as bundle
else:
    import autoformalization_bundle as bundle

require = bundle.require
same = bundle.same
av = bundle.av
ROLES = {
    "lean25": ("dataset", "logic-library-v25"),
    "proofs": ("dataset", "constitutional-proof-paths-v1"),
    **{f"judgment{v}": ("dataset", f"constitution-byte-judgment-v{v}") for v in (1, 2)},
    **{f"packed{v}": ("model", f"packed-constitution-bytes-gb10-v{v}") for v in (1, 2)},
}
SEEDS = (1729, 2718, 3141)
ARMS = ("supervised", "binary", "costed")
CAP = 1280
LIMIT = 8 * 1024 * 1024


def _false(doc, *fields):
    require(all(doc[k] is False for k in fields), "unsupported civic qualification")


def _hash(meta, member):
    desc = meta["files"][member]
    require(type(desc["bytes"]) is int and 0 <= desc["bytes"] <= LIMIT, "civic member bound")
    require(av.HASH.fullmatch(desc["sha256"]), "invalid civic member digest")
    return desc["sha256"]


def _read(data, role, member):
    value = data.read(role, member)
    require(type(value) is bytes and len(value) <= LIMIT, "civic member bound")
    return value


def _copy(headers, child, path, parent, other):
    require(_hash(headers[child], path) == _hash(headers[parent], other), "changed civic copy")


def _integer(value, minimum=0):
    return type(value) is int and value >= minimum


def _components(rows):
    """Keep entire paragraph components sharing exact wording or ordered rules together."""
    parents = {r["paragraph"]: r["paragraph"] for r in rows}

    def root(k):
        while parents[k] != k:
            parents[k] = parents[parents[k]]
            k = parents[k]
        return k

    for key in ("wording", "wire"):
        seen = {}
        for row in rows:
            first = seen.setdefault(row[key], row["paragraph"])
            a, b = sorted((root(first), root(row["paragraph"])))
            parents[b] = a
    groups = defaultdict(list)
    for paragraph in sorted(parents):
        groups[root(paragraph)].append(paragraph)
    result = {}
    for names in groups.values():
        digest = av.sha(("CR1/v1\0" + "\0".join(names)).encode())
        role = "internal" if int(digest, 16) % 5 == 0 else "fit"
        for name in names:
            result[name] = [role, digest]
    return result, len(groups)


def _source(headers, data):
    role = "judgment1"
    allocation = data.document(role, "source/allocation.json.gz")
    gate = data.document(role, "source/gate.json")
    lessons = {k: data.document(role, f"source/{k}.json.gz") for k in ("fit", "internal")}
    require(allocation["schema"] == "constitution-cr1-edition/v1", "wrong civic allocation")
    rows = allocation["rows"]
    require(len(rows) == 251 and len(allocation["paragraphs"]) == 139, "incomplete civic source")
    assigned, groups = _components(rows)
    same(assigned, allocation["paragraphs"], "changed civic paragraph components")
    _false(gate, "training_qualified", "legal_authority")
    require(
        gate["previously_observed_development"] is gate["synthetic_facts"] is True
        and gate["source_rows"] == _hash(headers[role], "source/allocation.json.gz")
        and gate["algorithm"] == _hash(headers[role], "source/split.py.txt")
        and gate["proof_index"] == av.sha(_read(data, "proofs", "index.json")),
        "wrong civic source gate",
    )
    slots = {}
    local = {}
    for part, count in (("fit", 206), ("internal", 45)):
        lesson = lessons[part]
        _false(
            lesson,
            "authenticated_case",
            "formalized",
            "legal_authority",
            "legal_equivalence",
            "training_qualified",
        )
        require(
            lesson["schema"] == "cr1-signed-lessons/v1"
            and lesson["role"] == part
            and len(lesson["rows"]) == count
            and gate["splits"][part] == _hash(headers[role], f"source/{part}.json.gz"),
            "wrong civic lesson split",
        )
        same(lesson["rows"], sorted(lesson["rows"]), "civic lesson order")
        for i, row in enumerate(lesson["rows"]):
            require(type(row) is list and len(row) == 4, "invalid civic lesson")
            key = av.encode(row)
            require(key not in slots, "duplicate civic lesson")
            slots[key] = (part, len(slots))
            local[key] = i
    targets = []
    lookup = []
    bodies = {}
    ledger = []
    used = set()
    previous = None
    for rank, row in enumerate(rows, 1):
        key = av.encode([row[k] for k in ("wording", "wire", "division", "utility")])
        require(key in slots and key not in used, "missing or repeated civic lesson")
        used.add(key)
        part, slot = slots[key]
        paragraph = row["paragraph"]
        require(
            _integer(row["rank"], 1)
            and row["rank"] == rank
            and assigned[paragraph][0] == part
            and paragraph.partition(".")[0] == row["division"],
            "misplaced civic interval",
        )
        words, wire = row["wording"].encode(), row["wire"].encode()
        require(max(len(words), len(wire)) < CAP, "civic reference exceeds horizon")
        if paragraph != previous:
            require(paragraph not in bodies, "noncontiguous civic paragraph")
            bodies[paragraph] = (row["body"], bytearray())
            previous = paragraph
        digest, body = bodies[paragraph]
        require(
            row["body"] == digest
            and _integer(row["begin"])
            and _integer(row["end"], 1)
            and row["begin"] == len(body)
            and row["end"] == len(body) + len(words),
            "civic paragraph byte mismatch",
        )
        body.extend(words)
        rules = row["wire"].split("\n")
        require(_integer(row["rules"], 1) and row["rules"] == len(rules), "missing civic rule")
        require(all(rule.count("\t") == 3 for rule in rules), "invalid civic rule fields")
        targets.append((part, slot, wire, words))
        for ordinal, rule in enumerate(rules, 1):
            lookup.append((part, local[key], ordinal - 1))
            ledger.append(
                "\t".join(
                    [
                        "CR1",
                        paragraph,
                        row["body"],
                        str(row["begin"]),
                        str(row["end"]),
                        str(ordinal),
                        ",".join(row["issues"]),
                        rule,
                        row["wording"],
                    ]
                )
            )
    require(len(used) == len(slots) == 251 and len(lookup) == 410, "civic register omission")
    require(
        "\0".join(ledger).encode() == _read(data, role, "native/CR1.bin.gz"), "civic ledger drift"
    )
    paragraphs = _read(data, role, "native/paragraphs.bin.gz").split(b"\0")
    require(len(paragraphs) == 278, "incomplete civic paragraph stream")
    for (digest, body), h, original in zip(
        bodies.values(), paragraphs[::2], paragraphs[1::2], strict=True
    ):
        require(
            bytes(body) == original and digest == h.decode() == av.sha(original), "civic body drift"
        )
    require(set(bodies) == set(assigned), "missing civic paragraph")
    native = headers["proofs"]
    same(
        gate["native"],
        {
            k: native["ids"][v]
            for k, v in {
                "compiled": "widepriceb",
                "first": "proofcasepanel",
                "rest": "proofcasepanels",
            }.items()
        },
        "wrong civic certificate receipts",
    )
    panels = [_read(data, role, f"native/examples/GatePanel{i}.tsv.gz") for i in range(9)]
    same(gate["products"], [av.sha(p) for p in panels], "changed civic certificate panels")
    certificates = {k: [] for k in lessons}
    for line in b"".join(panels).decode("ascii").splitlines():
        fields = line.split("\t")
        require(len(fields) >= 4, "incomplete civic certificate")
        index, case = int(fields[0]), int(fields[2])
        require(
            str(index) == fields[0]
            and 0 <= index < len(lookup)
            and str(case) == fields[2]
            and case >= 0
            and fields[1] in ("G", "C"),
            "invalid civic certificate coordinate",
        )
        part, position, ordinal = lookup[index]
        certificates[part].append([position, ordinal, fields[1], case, *fields[3:]])
    for part, cert in certificates.items():
        cert.sort(key=lambda r: (r[0], r[1], "GC".index(r[2]), r[3]))
        same(cert, lessons[part]["proofs"], "changed civic proof lessons")
    same([len(certificates[k]) for k in ("fit", "internal")], [8573, 2375], "civic proof omission")
    return (
        targets,
        gate,
        dict(
            paragraphs=139,
            intervals=251,
            proposals=410,
            fit=206,
            previously_inspected_internal=45,
            paragraph_components=groups,
            certificate_rows=dict(fit=8573, internal=2375),
        ),
    )


def _sequences(body, count=502):
    """Read generated bytes without repairing UTF-8 or inventing an end marker."""
    result = []
    offset = 0
    for _ in range(count):
        require(offset + 3 <= len(body), "short civic generation header")
        size, eos = struct.unpack_from("<HB", body, offset)
        offset += 3
        require(
            eos in (0, 1)
            and size + eos <= CAP
            and (eos or size == CAP)
            and offset + size <= len(body),
            "invalid civic generation length or EOS",
        )
        result.append((body[offset : offset + size], eos))
        offset += size
    require(offset == len(body), "extra civic generation bytes")
    return result


def _judgments(role, header, targets, data):
    verified = data.document(role, "results/verified.json")
    _false(verified, "authority", "heldout", "semantic_equivalence")
    same(verified["checkpoints"], header["checkpoints"], "changed civic score roster")
    output = []
    framed = hashlib.sha256()
    width = 0
    summaries = []
    for k, name in enumerate(header["checkpoints"], 1):
        generated = _sequences(_read(data, role, "samples/" + name[:-12] + "-direct.bin.gz"))
        result = {p: dict(rows=0, forward=0, reverse=0, both=0) for p in ("fit", "internal", "all")}
        for i, (part, slot, term, wording) in enumerate(targets, 1):
            (forward, fe), (reverse, re) = generated[2 * slot : 2 * slot + 2]
            frame = (
                struct.pack("<HHBBII", k, i, fe, re, len(forward), len(reverse)) + forward + reverse
            )
            framed.update(frame)
            width += len(frame)
            f, r = int(fe == 1 and forward == term), int(re == 1 and reverse == wording)
            output.append(f"{k}\t{i}\t{f}\t{r}\t{f * r}")
            for p in (part, "all"):
                for key, value in dict(rows=1, forward=f, reverse=r, both=f * r).items():
                    result[p][key] += value
        totals = result["all"]
        output.append(f"{k}\t0\t{totals['forward']}\t{totals['reverse']}\t{totals['both']}")
        summaries.append(result)
    raw = ("\n".join(output) + "\n").encode()
    require(raw == _read(data, role, "results/Read.tsv.gz"), "civic native score mismatch")
    same(summaries, verified["summaries"], "civic score summary mismatch")
    require(
        verified["generations"] == framed.hexdigest()
        and verified["scores"] == av.sha(raw)
        and verified["root"] == av.sha(_read(data, role, "tools/CheckGeneratedClause.lean"))
        and verified["challenge"] == av.sha(_read(data, role, "results/Challenge.tsv.gz")),
        "civic native input mismatch",
    )
    return verified, dict(
        individual_judgments=4518,
        checkpoint_totals=18,
        generated_sequences=9036,
        framed_bytes=width,
        fit_bilateral=[s["fit"]["both"] for s in summaries],
        internal_bilateral=[s["internal"]["both"] for s in summaries],
    )


def _native(role, header, verified, headers, data):
    bindings = data.document(role, "library/bindings.json.gz")
    objects = {}
    for group in bindings["objects"].values():
        for item in group:
            require(item["name"] not in objects, "duplicate civic compiled object")
            objects[item["name"]] = item["sha256"]
    lean = data.document(role, "results/lean.json.gz")
    require(
        len(objects) == lean["modules"] == len(bindings["config"]["sources"]) == 318,
        "incomplete civic library closure",
    )
    same(lean["library"], bindings["config"]["sources"], "changed civic library sources")
    same(lean["elf"], headers["lean25"]["elf"], "changed civic compiler executables")
    require(
        lean["compiler"] == headers["lean25"]["compiler"] == "leanprover/lean4:v4.34.1",
        "wrong civic compiler",
    )
    _false(
        lean,
        "admitted",
        "formalized",
        "heldout_source",
        "legal_authority",
        "model_execution",
        "model_inference",
        "proof_authority",
        "reserve_scored",
        "semantic_acceptance",
        "source_meaning_reviewed",
        "training_execution",
    )
    jobs = {r["checked"]: r for r in lean["reports"]}
    require(
        len(jobs) == len(lean["reports"]) == lean["tests"] == 3
        and set(jobs) == {"Read", "Challenge", "Reject"},
        "missing civic native receipt",
    )
    for name, job in jobs.items():
        same(
            {k: v for k, v in job["inputs"].items() if k.endswith(".olean")},
            objects,
            "changed civic compiled input",
        )
        observation = data.document(role, "observations/" + name + ".json")
        command = ["lean", "-j1", "--run", "CheckGeneratedClause.lean"]
        command += (
            ["--refusals", *[f"Neg{i}.bin" for i in range(10)]]
            if name == "Reject"
            else ["18" if name == "Read" else "2", "input.bin", name + ".tsv"]
        )
        same(observation["command"], command, "changed civic native command")
        require(
            job["receipt"] == observation["receipt"]
            and job["cleanup"] is True
            and type(job["exit"]) is int
            and job["exit"] == observation["returncode"] == 0
            and observation["termination_reason"] == "completed"
            and observation["stdout"].encode()
            and observation["stderr"] == observation["error"] == ""
            and job["stdout"] == av.sha(observation["stdout"].encode()),
            "unclosed civic native call",
        )
        _false(
            observation,
            "cancelled",
            "timed_out",
            "unavailable",
            "resource_exhausted",
            "output_truncated",
            "workspace_limit_exceeded",
            "process_tree_terminated",
        )
        lifecycle = observation["native_lifecycle"]
        require(
            observation["workspace_cleaned"] is lifecycle["cleanup_confirmed"] is True
            and lifecycle["ownership_is_sampled"] is True
            and lifecycle["kernel_containment_attested"] is False,
            "civic lifecycle scope",
        )
        require(
            job["inputs"]["CheckGeneratedClause.lean"] == verified["root"], "changed civic tool"
        )
    require(
        jobs["Read"]["inputs"]["input.bin"] == verified["generations"]
        and jobs["Read"]["products"] == {"Read.tsv": verified["scores"]}
        and jobs["Challenge"]["products"] == {"Challenge.tsv": verified["challenge"]}
        and not jobs["Reject"]["products"],
        "changed civic native products",
    )
    expected_refusals = (
        ["row order"] * 4 + ["EOS flag"] * 2 + ["payload length"] * 3 + ["trailing bytes"]
    )
    malformed = (
        "missing",
        "duplicate",
        "swapped",
        "checkpoint",
        "forward_flag",
        "reverse_flag",
        "forward_limit",
        "reverse_limit",
        "truncated",
        "trailing",
    )
    same(
        verified["malformed"],
        dict(zip(malformed, expected_refusals, strict=True)),
        "civic rejection coverage",
    )
    same(
        data.document(role, "observations/Reject.json")["stdout"],
        "\n".join(expected_refusals) + "\n",
        "changed civic rejection output",
    )
    return dict(compiled_objects=318, native_receipts=3, malformed_controls=10)


def _models(version, headers, data, gate, previous):
    role = f"packed{version}"
    meta = headers[role]
    fit, decode, numeric = [
        data.document(role, "results/" + k + ".json.gz") for k in ("train", "decode", "numeric")
    ]
    plan, replay = [data.document(role, k + "/plan.json") for k in ("fit", "decode")]
    for run in (fit, decode, numeric):
        _false(
            run,
            "admitted",
            "formalized",
            "heldout_source",
            "legal_authority",
            "proof_authority",
            "reserve_scored",
            "semantic_acceptance",
        )
        require(run["external_calls"] == 0, "external civic calls")
    require(
        plan["code"] == _hash(meta, "fit/experiment.py.txt")
        and replay["code"] == _hash(meta, "decode/experiment.py.txt")
        and plan["source"] == replay["source"] == fit["head"] == decode["head"] == numeric["head"]
        and fit["plan"] == _hash(meta, "fit/plan.json")
        and decode["plan"] == _hash(meta, "decode/plan.json"),
        "changed civic program lineage",
    )
    require(
        fit["proof"]
        == decode["proof"]
        == plan["evidence"]
        == replay["evidence"]
        == _hash(meta, "source/gate.json")
        and fit["panel"] == plan["panel"] == gate["splits"]["fit"],
        "changed civic training evidence",
    )
    same(decode["inputs_used"], gate["splits"], "changed civic evaluation inputs")
    require(
        replay["fitted"] == numeric["fit"] == meta["jobs"]["train"]["report"]
        and numeric["wide"] == meta["jobs"]["decode"]["report"],
        "changed civic numeric lineage",
    )
    require(
        fit["training_execution"] is fit["weights_modified"] is True
        and decode["training_execution"] is numeric["training_execution"] is False
        and decode["trained_weights_modified"] is False
        and decode["separate_copy_edited"] is True,
        "civic inference changed training parents",
    )
    _false(fit, "development_used_for_gradients")
    _false(decode, "development_used_for_gradients")
    require(
        fit["owner_closed"] is fit["model_execution"] is True
        and decode["owner_closed"] is decode["model_execution"] is True
        and numeric["model_execution"] is True
        and numeric["weights_modified"] is False,
        "unclosed civic model study",
    )
    steps = (512, 2048) if version == 1 else (4096, 8192)
    same(
        [plan["seeds"], plan["arms"], plan["snapshots"]],
        [list(SEEDS), list(ARMS), list(steps)],
        "changed civic training roster",
    )
    programs = {}
    parents = []
    checkpoints = {}
    start = 0 if version == 1 else 2048
    for group, seed in zip(fit["programs"], SEEDS, strict=True):
        for program, arm in zip(group, ARMS, strict=True):
            require(
                program["seed"] == seed
                and program["arm"] == arm
                and program["steps"] == steps[-1]
                and program["reward_steps"] == (0 if arm == "supervised" else steps[-1] - start),
                "changed civic training arm",
            )
            same(
                [p["step"] for p in program["checkpoints"]],
                list(steps),
                "changed civic snapshot stages",
            )
            for stage, desc in zip(steps, program["checkpoints"], strict=True):
                name = f"seed{seed}-{arm}-{stage}.safetensors"
                member = meta["files"]["checkpoints/" + name]
                require(
                    desc["path"] == name
                    and desc["optimizer"] is True
                    and _integer(desc["step"], 1)
                    and desc["step"] == stage
                    and desc["sha256"] == member["sha256"]
                    and desc["bytes"] == member["bytes"],
                    "changed civic checkpoint file",
                )
                checkpoints[name] = dict(desc, seed=seed, arm=arm)
            require(
                program["final"] == program["checkpoints"][-1]["weights"],
                "changed civic final state",
            )
            if version == 1:
                require(
                    program["initial"] == group[0]["initial"], "unmatched civic initial weights"
                )
            else:
                prior = previous[seed, arm]
                same(program["resume"], prior["checkpoints"][-1], "changed civic resume checkpoint")
                resume = program["resume"]
                require(
                    program["initial"] == prior["final"] == resume["weights"]
                    and program["anchor"] == prior["initial"]
                    and _hash(meta, "parents/" + resume["path"])
                    == _hash(headers["packed1"], "checkpoints/" + resume["path"]),
                    "changed civic parent",
                )
                parents.append(resume)
            programs[seed, arm] = program
    require(
        fit["optimizer_updates"] == 9 * (steps[-1] - start)
        and fit["reward_updates"] == 6 * (steps[-1] - start)
        and decode["optimizer_updates"] == decode["reward_updates"] == 0,
        "civic incremental update mismatch",
    )
    same(
        replay["files"],
        [checkpoints[name] for name in meta["checkpoints"]],
        "changed civic decode roster",
    )
    require(len(decode["programs"]) == 18, "incomplete civic decode programs")
    edits = set()
    for observed, name in zip(decode["programs"], meta["checkpoints"], strict=True):
        desc = checkpoints[name]
        same(
            [observed[k] for k in ("path", "seed", "arm", "step", "source", "weights")],
            [name, desc["seed"], desc["arm"], desc["step"], desc["sha256"], desc["weights"]],
            "changed civic decoded parent",
        )
        edited = observed["edit"]
        member = "policies/policy-" + name
        require(
            edited["path"] == "policy-" + name
            and edited["optimizer"] is False
            and edited["step"] == desc["step"]
            and edited["weights"] != desc["weights"]
            and edited["sha256"] == _hash(meta, member)
            and edited["bytes"] == meta["files"][member]["bytes"],
            "changed civic inference copy",
        )
        edits.add(member)
    require(
        {"checkpoints/" + name for name in checkpoints}
        == {name for name in meta["files"] if name.startswith("checkpoints/")}
        and edits == {name for name in meta["files"] if name.startswith("policies/")},
        "unexpected civic weight roster",
    )
    failed = dict(cuda_probes=0, refused_evaluations=0)
    if version == 2:
        require(
            _hash(meta, "previous/index.json.gz") == av.sha(_read(data, "packed1", "index.json"))
            and _hash(meta, "previous/fit-plan.json") == _hash(headers["packed1"], "fit/plan.json"),
            "changed civic predecessor",
        )
        same(plan["parents"], parents, "changed civic continuation roster")
        require(
            plan["resume"] == fit["resumed"] == headers["packed1"]["jobs"]["train"]["report"]
            and plan["initial_step"] == fit["initial_step"] == 2048,
            "changed civic initial step",
        )
        probe = data.document(role, "results/prior-attempt.json")
        refusal = data.document(role, "results/evaluation-refusal.json")
        for attempt in (probe, refusal):
            require(
                attempt["success"] is False
                and attempt["released"] is True
                and _integer(attempt["exit"], 1),
                "promoted failed civic attempt",
            )
        require(
            probe["snapshots"] == 0 and probe["reserved"] == refusal["status"] == "retained",
            "civic failed-probe scope",
        )
        earlier = data.document(role, "previous/decode-plan.json")
        addition = dict(initial_step=2048, resume=plan["resume"])
        same(refusal["addition"], addition, "changed civic refusal repair")
        require(
            set(earlier).isdisjoint(addition)
            and refusal["previous"] == _hash(meta, "previous/decode-plan.json"),
            "wrong civic refused plan",
        )
        same(replay, earlier | addition, "civic evaluation repair changed behavior")
        accepted = {
            p[len("samples/") : -3]: _hash(meta, p)
            for p in meta["files"]
            if p.startswith("samples/")
        }
        accepted.update(
            {
                p[len("policies/") :]: _hash(meta, p)
                for p in meta["files"]
                if p.startswith("policies/")
            }
        )
        require(len(accepted) == 72, "missing civic retained outputs")
        same(accepted, refusal["files"], "civic repair changed outputs")
        failed = dict(cuda_probes=1, refused_evaluations=1)
    return programs, dict(
        optimizer_snapshots=18,
        inference_copies=len(edits),
        resumed_parents=len(parents),
        additional_optimizer_updates=fit["optimizer_updates"],
        additional_reward_updates=fit["reward_updates"],
        failed_attempts=failed,
    )


def check(roles, headers, data):
    """Check six explicitly selected roles; return counts without wording or generated bytes."""
    require(set(roles) == set(headers) == set(ROLES), "incomplete civic bundle")
    for key, (kind, suffix) in ROLES.items():
        pin = roles[key]
        require(
            pin["name"] == f"hub/{kind}/ipfs-uscode-{suffix}"
            and pin["repo_type"] == kind
            and pin["repo_id"]
            == "Publicus/"
            + ("legal-ir-autoencoder" if kind == "model" else "autoformalization-artifacts"),
            "wrong civic release role",
        )
    _false(
        headers["proofs"],
        "facts_authenticated",
        "formalized",
        "heldout_evaluated",
        "legal_authority",
        "model_execution",
        "semantic_acceptance",
        "training",
        "training_authority",
    )
    require(headers["proofs"]["all_combinations_synthetic"] is True, "wrong civic case assumptions")
    require(
        headers["proofs"]["schema"] == "constitutional-proof-paths/v1"
        and headers["lean25"]["schema"] == "ipfslogic-published-native-proof-cache/v1",
        "wrong civic foundation schema",
    )
    _false(
        headers["lean25"],
        "formalized",
        "full_profile_parity",
        "heldout_evaluation",
        "legal_authority",
        "model_training",
        "semantic_acceptance",
    )
    require(headers["lean25"]["version"] == "0.25.0", "wrong civic library version")
    common = [
        "source/allocation.json.gz",
        "source/fit.json.gz",
        "source/internal.json.gz",
        "source/gate.json",
        "native/paragraphs.bin.gz",
        "native/CR1.bin.gz",
        *[f"native/examples/GatePanel{i}.tsv.gz" for i in range(9)],
    ]
    for version in (1, 2):
        judgment, packed = f"judgment{version}", f"packed{version}"
        for key, model in ((judgment, False), (packed, True)):
            meta = headers[key]
            _false(
                meta,
                "all_us_code",
                "heldout",
                "legal_authority",
                "semantic_acceptance",
                "training_qualification",
            )
            require(
                meta["schema"] == "constitution-bytes-public/v1"
                and meta["round"] == f"v{version}"
                and meta["model_archive"] is model
                and meta["previously_inspected"] is meta["synthetic_facts"] is True
                and (meta["fit"], meta["internal"]) == (206, 45),
                "wrong civic study scope",
            )
            same(
                meta["supervisor"],
                {
                    k: roles["proofs"][k]
                    for k in ("repo_id", "repo_type", "revision", "manifest_sha256")
                },
                "wrong civic supervisor",
            )
            require(
                meta["proof_index"] == roles["proofs"]["index"] == _hash(meta, "native/index.json"),
                "changed civic native index",
            )
            same(
                meta["library"],
                dict(index=roles["lean25"]["index"], revision=roles["lean25"]["revision"]),
                "wrong civic library release",
            )
            require(
                _hash(meta, "library/index.json.gz") == roles["lean25"]["index"],
                "changed civic library index",
            )
            _copy(headers, key, "library/bindings.json.gz", "lean25", "proofs/bindings.json.gz")
            for path in common:
                _copy(headers, key, path, "judgment1", path)
            for path in (
                "paragraphs.bin.gz",
                "CR1.bin.gz",
                *[f"examples/GatePanel{i}.tsv.gz" for i in range(9)],
            ):
                _copy(headers, key, "native/" + path, "proofs", path)
        model = headers[packed]
        same(
            headers[judgment]["jobs"],
            dict(lean=model["jobs"]["lean"]),
            "changed civic judgment receipt",
        )
        same(
            model["proof"],
            dict(
                index=roles[judgment]["index"],
                name=roles[judgment]["name"].split("/")[-1],
                repository=roles[judgment]["repo_id"],
                revision=roles[judgment]["revision"],
            ),
            "wrong civic judgment publication",
        )
        require(
            _hash(model, "proof/index.json.gz") == roles[judgment]["index"],
            "changed civic judgment index",
        )
        for path in headers[judgment]["files"]:
            if path != "verify.py.txt":
                _copy(headers, packed, path, judgment, path)
        names = [
            f"seed{seed}-{arm}-{step}.safetensors"
            for seed in SEEDS
            for arm in ARMS
            for step in ((512, 2048) if version == 1 else (4096, 8192))
        ]
        same(model["checkpoints"], names, "wrong civic checkpoint roster")
        same(headers[judgment]["checkpoints"], names, "wrong civic judgment roster")
    targets, gate, source = _source(headers, data)
    result = dict(
        schema="constitution-byte-study-check/v1",
        source=source,
        rounds={},
        model_loaded=False,
        lean_executed=False,
        legal_authority=False,
        semantic_acceptance=False,
        heldout_evaluated=False,
        training_authorized=False,
        lifecycle_evidence="sampled",
        canonical_cycles_replayed=False,
        tensor_numeric_replayed=False,
    )
    prior = None
    for version in (1, 2):
        role = f"packed{version}"
        meta = headers[role]
        for name, member in (
            ("train", "results/train.json.gz"),
            ("decode", "results/decode.json.gz"),
            ("numeric", "results/numeric.json.gz"),
            ("lean", "results/lean.json.gz"),
        ):
            job = meta["jobs"][name]
            require(
                job["success"] is job["released"] is job["source_unchanged"] is True
                and type(job["exit"]) is int
                and job["exit"] == 0
                and job["body"] == _hash(meta, member),
                "unclosed civic study job",
            )
        verified, judgments = _judgments(role, meta, targets, data)
        require(verified["run"] == meta["jobs"]["lean"]["report"], "wrong civic native run")
        native = _native(role, meta, verified, headers, data)
        prior, models = _models(version, headers, data, gate, prior)
        result["rounds"][str(version)] = dict(**judgments, **models, native=native)
    return result
