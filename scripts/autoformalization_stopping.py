"""Check pinned stopping pilots as data, without loading models or running Lean."""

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
ROLES = ("stopping", "stoppingmodel", "feedback", "feedbackmodel")
ARMS = tuple(f"{arm}-{step}" for arm in ("mapped", "plain") for step in (0, 96, 192))
STOP_FAMILY = "IPFSLogic.USCode.TrailingCondition.Controlled.Names.Family.Stop"
METRICS = (
    "eligible_input",
    "generated",
    "returned",
    "exact_program",
    "exact_reverse",
    "inverse_projected",
    "reverse_recovered",
    "verified_pair",
    "wrong_despite_reverse",
)
COUNTS = {"authored": 432, "extended": 36, "USLM": 349, "conditional": 312}
HEX = re.compile(r"[0-9a-f]{64}")


def _descriptor(value):
    require(
        type(value) is dict
        and set(value) == {"bytes", "sha256"}
        and type(value["bytes"]) is int
        and value["bytes"] >= 0
        and isinstance(value["sha256"], str)
        and HEX.fullmatch(value["sha256"]),
        "invalid byte identity",
    )
    return value


def _name(value):
    require(
        isinstance(value, str)
        and all(
            re.fullmatch(r"[A-Za-z0-9][A-Za-z0-9._-]*", part) and part not in (".", "..")
            for part in value.split("/")
        ),
        "invalid pilot member name",
    )
    return value


def _body(data, role, name):
    _name(name)
    raw = data.read(role, name)
    size, digest = data.members[role][name]
    require(
        type(size) is int and len(raw) == size and av.sha(raw) == digest,
        "pilot stored-byte identity differs",
    )
    return raw


def _document(data, role, name):
    return av.parse(_body(data, role, name))


def _rows(data, role, name):
    raw = _body(data, role, name)
    require(raw.endswith(b"\n"), "unterminated pilot JSONL")
    return [av.parse(line) for line in raw.splitlines()]


def _pin(data, role, name):
    size, digest = data.members[role][_name(name)]
    return _descriptor(dict(bytes=size, sha256=digest))


def _false(value, *names):
    require(all(value[name] is False for name in names), "pilot authority exclusion differs")


def _projection(value):
    require(
        type(value) is dict
        and set(value) == {"admission", "full_receipt", "projection_of", "summary"},
        "unsupported projected receipt",
    )
    _false(value, "admission", "full_receipt")
    _descriptor(value["projection_of"])
    require(type(value["summary"]) is dict, "missing projected summary")
    return value["summary"]


def _pilot(role, pin, data):
    members = data.members[role]
    bundle._inventory(data.folders[role], members)
    raw = _body(data, role, "index.json")
    require(av.sha(raw) == pin["index"], "pilot index pin differs")
    meta = av.parse(raw)
    require(
        set(meta)
        == {"schema", "release", "repository", "scope", "inventory", "bytes", "prior_parts"}
        and meta["schema"] == "uslm-pilot-file-inventory/v1",
        "unsupported pilot inventory",
    )
    kind = "model" if role.endswith("model") else "dataset"
    repo = (
        "Publicus/legal-ir-autoencoder"
        if kind == "model"
        else "Publicus/autoformalization-artifacts"
    )
    require(
        pin["repo_type"] == kind
        and pin["repo_id"] == meta["repository"] == repo
        and pin["prefix"] == "releases/" + meta["release"],
        "pilot release or repository differs",
    )
    inventory = meta["inventory"]
    require(
        type(inventory) is dict and inventory and "index.json" not in inventory,
        "empty or recursive pilot inventory",
    )
    for name, descriptor in inventory.items():
        _name(name)
        same(_descriptor(descriptor), _pin(data, role, name), "pilot inventory byte pin differs")
        _body(data, role, name)
    require(
        type(meta["bytes"]) is int and meta["bytes"] == sum(d["bytes"] for d in inventory.values()),
        "pilot inventory byte total differs",
    )
    parts = meta["prior_parts"]
    require(type(parts) is list, "invalid pilot cache parts")
    paths, covered = set(), set()
    for descriptor in parts:
        require(
            type(descriptor) is dict and set(descriptor) == {"path", "bytes", "sha256"},
            "invalid cache-part identity",
        )
        name = _name(descriptor["path"])
        require(
            name not in paths and name not in inventory and name != "index.json",
            "duplicate or colliding cache part",
        )
        paths.add(name)
        same(
            {k: descriptor[k] for k in ("bytes", "sha256")},
            _pin(data, role, name),
            "cache-part byte pin differs",
        )
        part = _document(data, role, name)
        require(
            set(part) == {"schema", "release", "scope", "inventory"}
            and part["schema"] == "uslm-pilot-cache-part/v1"
            and part["release"] == meta["release"],
            "wrong cache-part generation",
        )
        same(part["scope"], meta["scope"], "cache-part scope differs")
        require(type(part["inventory"]) is dict and part["inventory"], "empty cache part")
        for item, desc in part["inventory"].items():
            require(item not in covered and item in inventory, "repeated or unlisted cache member")
            same(desc, inventory[item], "cache-part inventory differs")
            covered.add(item)
    require(
        set(members) == set(inventory) | paths | {"index.json"},
        "pilot has omitted or unlisted members",
    )
    require(
        type(pin["files"]) is int
        and pin["files"] == len(members)
        and type(pin["bytes"]) is int
        and pin["bytes"] == sum(v[0] for v in members.values()),
        "normalized pilot inventory differs",
    )
    return meta


def _cohorts(rows, arm):
    groups, keys, seen = {}, [], set()
    for row in rows:
        name = row["denominator"]
        require(
            isinstance(name, str)
            and row["model"] == arm
            and type(row["i"]) is int
            and isinstance(row["id"], str),
            "wrong verdict subject or model",
        )
        key = (name, row["i"], row["id"])
        require(key not in seen, "duplicate verdict")
        seen.add(key)
        keys.append(key)
        require(all(type(row[k]) is bool for k in METRICS), "untyped verdict indicator")
        require(
            all(type(row[k]) is int and row[k] >= 0 for k in ("source_bytes", "application_bytes")),
            "invalid verdict byte count",
        )
        require(
            not row["verified_pair"] or (row["exact_program"] and row["exact_reverse"]),
            "inconsistent verified pair",
        )
        c = groups.setdefault(
            name,
            dict(
                size=0,
                outcome=Counter(),
                **dict.fromkeys((*METRICS, "source_bytes", "application_bytes"), 0),
            ),
        )
        c["size"] += 1
        require(isinstance(row["kind"], str), "invalid verdict disposition")
        c["outcome"][row["kind"]] += 1
        for metric in (*METRICS, "source_bytes", "application_bytes"):
            c[metric] += row[metric]
    return groups, keys


def _measure(data, role, path, arms, sizes):
    require(type(arms) is dict and arms, "missing measured arms")
    baseline, results = None, {}
    for arm, measured in arms.items():
        require(re.fullmatch(r"[a-z]+(?:-[a-z0-9]+)?", arm), "invalid measured arm")
        filename = path + arm + "-verdicts.jsonl" if role == "stopping" else path + arm + ".jsonl"
        rows = _rows(data, role, filename)
        cohorts, keys = _cohorts(rows, arm)
        if baseline is None:
            baseline = keys
        same(keys, baseline, "measured arms have different verdict populations")
        same(cohorts, measured["cohorts"], "measured cohort totals do not recount")
        same({k: x["size"] for k, x in cohorts.items()}, sizes, "pilot denominator changed")
        descriptor = measured["results"]
        same(
            {k: descriptor[k] for k in ("bytes", "sha256")},
            _pin(data, role, filename),
            "measured verdict receipt differs",
        )
        require(
            cohorts["conditional"]["outcome"].get("unsupported", 0) == 24,
            "historical unsupported denominator omitted",
        )
        results[arm] = dict(
            total=len(rows),
            generated=sum(c["generated"] for c in cohorts.values()),
            returned=sum(c["returned"] for c in cohorts.values()),
            verified_pair=sum(c["verified_pair"] for c in cohorts.values()),
            unsupported=24,
        )
    return results


def _generation(data, arm, expected):
    counts = {}
    for direction in ("encode", "decode"):
        rows = _rows(data, "stopping", f"generation/{arm}/{direction}.jsonl")
        require(
            len(rows) == expected
            and all(type(r["id"]) is int for r in rows)
            and [r["id"] for r in rows] == list(range(expected)),
            "generation population or order differs",
        )
        status = Counter()
        for row in rows:
            observed = row["generation"]
            if observed is None:
                status["not_issued"] += 1
                continue
            _false(observed, "target_access", "teacher_forcing")
            require(
                type(observed["ended"]) is bool and isinstance(observed["status"], str),
                "invalid generation observation",
            )
            status[observed["status"]] += 1
        counts[direction] = dict(rows=len(rows), status=status)
    return counts


def _stopping(roles, data, headers):
    left, right = (headers[k] for k in ("stopping", "stoppingmodel"))
    a, b = left["scope"], right["scope"]
    for scope in (a, b):
        _false(
            scope,
            "admission",
            "authority",
            "gold",
            "legal_review",
            "pretrained",
            "promotion",
            "proof_reward",
        )
        require(
            type(scope["parameter_count"]) is int and scope["parameter_count"] == 20230,
            "different stopping model size",
        )
    ignored = {"kind", "model", "evidence", "policy"}
    same(
        {k: v for k, v in a.items() if k not in ignored},
        {k: v for k, v in b.items() if k not in ignored},
        "stopping companions differ",
    )
    require(
        a["model"] == right["repository"] + "/" + roles["stoppingmodel"]["prefix"]
        and b["evidence"] == "dataset " + left["repository"] + "/" + roles["stopping"]["prefix"],
        "stopping companion location differs",
    )
    protocol = _document(data, "stopping", "training/protocol.json")
    same(
        protocol,
        _document(data, "stoppingmodel", "experiment/plan.json"),
        "paired stopping plans differ",
    )
    _false(protocol, "admitted", "approved", "proof_authority", "proof_feedback")
    require(
        protocol["schema"] == "paired-stopping-design/v1"
        and protocol["train"] == "TRAIN"
        and protocol["device"] == "cpu"
        and protocol["pairs"] == 3456
        and protocol["lean_implementation"] == a["lean_labels_and_scoring"]
        and protocol["numerical_implementation"] == a["numerical_experiment"],
        "stopping training profile differs",
    )
    same(
        _pin(data, "stopping", "training/protocol.json"),
        _pin(data, "stoppingmodel", "experiment/plan.json"),
        "paired design bytes differ",
    )
    require(
        av.sha(_body(data, "stopping", "training/protocol.json")) == a["design"],
        "wrong stopping design",
    )
    updates = _document(data, "stoppingmodel", "experiment/updates.json")
    require(
        updates["design"] == a["design"] and updates["resumes_same_arm_at_96"] is True,
        "wrong stopping update lineage",
    )
    same(
        updates["new_train"],
        _pin(data, "stopping", "training/stopping.jsonl"),
        "training source differs",
    )
    training = _rows(data, "stopping", "training/stopping.jsonl")
    require(
        len(training) == 864 and all(row["split"] == "TRAIN" for row in training),
        "wrong fictional training split",
    )
    stages = {(s["arm"], s["start"], s["end"]): s for s in updates["stages"]}
    require(
        len(stages) == len(updates["stages"]) == 4
        and set(stages)
        == {
            (arm, start, end) for arm in ("mapped", "plain") for start, end in ((0, 96), (96, 192))
        },
        "missing or duplicate update stage",
    )
    for arm in ("mapped", "plain"):
        for first, end in ((0, 96), (96, 192)):
            stage = stages[arm, first, end]
            for field, suffix in (
                ("model", "model.json"),
                ("optimizer", "adam.json"),
                ("trace", "trace.json"),
            ):
                same(
                    stage["before"][field],
                    _pin(data, "stoppingmodel", f"stopping/{arm}/{first}/{suffix}"),
                    "wrong incoming checkpoint",
                )
                same(
                    stage["after"][field],
                    _pin(data, "stoppingmodel", f"stopping/{arm}/{end}/{suffix}"),
                    "wrong outgoing checkpoint",
                )
    summary = _document(data, "stopping", "evaluation/summary.json")
    _false(summary, "admitted")
    require(set(summary["arms"]) == set(ARMS), "missing stopping comparison arm")
    measured = _measure(data, "stopping", "evaluation/", summary["arms"], COUNTS)
    generation = {arm: _generation(data, arm, sum(COUNTS.values())) for arm in ARMS}
    for arm, directions in generation.items():
        require(
            directions["encode"]["status"].get("generated", 0) == measured[arm]["generated"]
            and directions["decode"]["status"].get("generated", 0) == measured[arm]["returned"],
            "generation and verdict issuance differ",
        )
    return dict(
        parameter_count=20230,
        fictional_train=864,
        directed_training_pairs=3456,
        arms=measured,
        generation=generation,
    )


def _feedback(roles, data, headers):
    left, right = (headers[k] for k in ("feedback", "feedbackmodel"))
    a, b = left["scope"], right["scope"]
    for scope in (a, b):
        _false(
            scope,
            "admitted",
            "eligible_for_legal_use",
            "promoted",
            "proof_authority",
            "statutory_training",
        )
        require(
            scope["family"] == STOP_FAMILY
            and scope["private_lean_extension"] is True
            and scope["training_source"] == "fictional TRAIN only",
            "feedback profile differs",
        )
    same(
        {k: v for k, v in a.items() if k not in ("companion", "subset")},
        b,
        "feedback companions differ",
    )
    same(
        a["companion"],
        dict(
            release=right["release"],
            repository=right["repository"],
            revision=roles["feedbackmodel"]["revision"],
        ),
        "wrong feedback companion",
    )
    donor = a["historical_donor"]
    same(
        donor,
        dict(
            data=roles["stopping"]["revision"],
            weights=roles["stoppingmodel"]["revision"],
            release=headers["stopping"]["release"],
            sha256=_pin(data, "stoppingmodel", "stopping/mapped/192/model.json")["sha256"],
        ),
        "wrong historical stopping donor",
    )
    measured = {}
    for i, phase in enumerate(("contrast", "anchors")):
        panel = _document(data, "feedback", phase + "/measured.json")
        same(
            panel,
            _document(data, "feedbackmodel", "analysis/" + phase + ".json"),
            "paired feedback measurements differ",
        )
        summary = _projection(panel)
        _false(summary, "admitted")
        same(panel["projection_of"], a["phases"][i]["result"], "wrong feedback phase result")
        plan = _document(data, "feedback", phase + "/plan.json")
        same(plan["projection_of"], a["phases"][i]["fixed"], "wrong fixed phase plan")
        _false(_projection(plan), "admitted", "reviewed")
        sizes = dict(COUNTS, blind=256)
        if phase == "anchors":
            sizes["unseen"] = 384
        measured[phase] = _measure(data, "feedback", phase + "/verdicts/", summary["arms"], sizes)
    state = _projection(_document(data, "feedbackmodel", "analysis/state.json"))
    _false(state, "approved")
    checkpoints = 0
    for arm, record in state["branches"].items():
        for field, filename in (("model", "model.json"), ("adam", "adam.json")):
            if field in record:
                if record[field] is None:
                    require(
                        arm == "projection"
                        and field == "adam"
                        and f"stopping/repair/{arm}/{filename}"
                        not in data.members["feedbackmodel"],
                        "unexpected missing optimizer state",
                    )
                    continue
                same(
                    record[field],
                    _pin(data, "feedbackmodel", f"stopping/repair/{arm}/{filename}"),
                    "feedback state checkpoint differs",
                )
                checkpoints += 1
    for name in data.members["feedbackmodel"]:
        if name.startswith("stopping/repair/") and name.endswith("/training.json"):
            training = _projection(_document(data, "feedbackmodel", name))
            _false(training, "admitted")
            if "held_out_access" in training:
                _false(training, "held_out_access")
            if "origin" in training:
                same(
                    training["origin"],
                    _pin(data, "stoppingmodel", "stopping/mapped/192/model.json"),
                    "repair origin differs from historical donor",
                )
            if "model" in training:
                same(
                    training["model"],
                    _pin(data, "feedbackmodel", name.removesuffix("training.json") + "model.json"),
                    "repair output checkpoint differs",
                )
    for name in (
        "native/prelude.json",
        "native/tests.json",
        "train/replay.json",
        "train/prices.json",
        "train/refusals.json",
        "contrast/training.json",
        "anchors/training.json",
    ):
        value = _projection(_document(data, "feedback", name))
        for flag in ("admitted", "prover_authority"):
            if flag in value:
                _false(value, flag)
    native = _document(data, "feedback", "native/joins.json")["recomputed"]
    expected = {
        phase + "/" + arm: dict(
            total=r["total"],
            issued=r["generated"],
            both=r["verified_pair"],
            wrong_despite_return=sum(
                c["wrong_despite_reverse"]
                for c in _cohorts(
                    _rows(data, "feedback", phase + "/verdicts/" + arm + ".jsonl"), arm
                )[0].values()
            ),
        )
        for phase, arms in measured.items()
        for arm, r in arms.items()
    }
    same(native, expected, "native projection aggregate differs")
    return dict(
        historical_donor=donor,
        phases=measured,
        checkpoint_joins=checkpoints,
        cache_parts=len(left["prior_parts"]),
        full_native_receipts=False,
    )


def _lean_subset(roles, data):
    """Inspect source identities and imports only. Never import compiled Lean objects."""
    files = {
        name.removeprefix("lean/"): name
        for name in data.members["feedback"]
        if name.startswith("lean/") and name.endswith(".lean")
    }
    require(
        files and "IPFSLogic/USCode/TrailingCondition.lean" in files,
        "missing private Stop source subset",
    )
    modules = {name.removesuffix(".lean").replace("/", ".") for name in files}
    for member in files.values():
        source = _body(data, "feedback", member).decode("utf-8")
        for line in re.findall(r"^import (.+)$", source, re.MULTILINE):
            for dependency in line.split():
                require(
                    not dependency.startswith("IPFSLogic") or dependency in modules,
                    "private Lean subset import omitted",
                )
    result = dict(
        source_files=len(files),
        local_import_closure=True,
        compared_to_library26=False,
        whole_library_qualified=False,
    )
    if "lean26" in roles and "lean26" in data.members:
        require(
            av.sha(_body(data, "lean26", "index.json")) == roles["lean26"]["index"],
            "library 0.26 index differs",
        )
        identical, changed, unavailable = [], [], []
        for path, member in files.items():
            if path not in data.members["lean26"]:
                unavailable.append(path)
            elif _body(data, "feedback", member) == _body(data, "lean26", path):
                identical.append(path)
            else:
                changed.append(path)
        result.update(
            compared_to_library26=True,
            identical_files=len(identical),
            changed_files=sorted(changed),
            unavailable_files=sorted(unavailable),
        )
    return result


def check(roles, data):
    """Check the four selected, normalized pilot pins and their local byte contents."""
    require(set(ROLES) <= roles.keys(), "missing stopping pilot role")
    headers = {role: _pilot(role, roles[role], data) for role in ROLES}
    stopping = _stopping(roles, data, headers)
    feedback = _feedback(roles, data, headers)
    return dict(
        schema="autoformalization-stopping-report/v1",
        roles=4,
        files=sum(len(data.members[k]) for k in ROLES),
        bytes=sum(sum(v[0] for v in data.members[k].values()) for k in ROLES),
        stopping=stopping,
        feedback=feedback,
        private_lean_subset=_lean_subset(roles, data),
        model_loaded=False,
        training_executed=False,
        lean_executed=False,
        archive_code_executed=False,
        legal_authority=False,
        semantic_acceptance=False,
        statutory_admission=False,
        independent_model_quality=False,
        limitations=[
            "The checker recounts saved labels without rerunning Lean or loading a model.",
            "Feedback receipts omit some native lifecycle evidence.",
            "The private Stop comparison covers only its dependencies.",
            "Earlier conditional training, initialization and full qualification remain external pins.",
        ],
    )
