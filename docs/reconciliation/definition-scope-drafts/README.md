# Definition scope decoder trials

These nine files preserve the exact Lean source submitted during development of the definition scope decoder. The `.DATA` suffix keeps them out of the library build. Each is a separate combined experiment. Their declarations overlap.

The decoder proposes heading labels at physical line starts. The checks address how these labels are recorded, reversed and compared under explicit assumptions. They establish no official interpretation of a definition and confer no legal approval.

| Trial | Queries in source | Recorded outcome |
| --- | ---: | --- |
| one | 9 | Compilation failed |
| two | 15 | The binding lock was busy. No compiler invocation |
| three | 21 | Compilation failed |
| four | 21 | Lean exited successfully. The empty-dependency check rejected `propext` |
| five | 29 | Compilation failed |
| six | 29 | Combined diagnostic passed |
| seven | 47 | Compilation failed |
| eight | 47 | Combined diagnostic passed |
| nine | 76 | Combined diagnostic passed |

The last column records the historical result. The query counts refer to source directives and do not count unique theorems across trials. A missing result is stored as JSON null. In the inventory, `release` records resource release. The separate `release_candidate` flag is false. The [scope dependency archive](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/4aefecfbdb898b64775a6e90d07c013014410912/experiments/20261226-ipfs-uscode-definition-scope-v1) supplies the earlier scope modules.

## Verify the snapshot

Run this in the directory containing the downloaded files. It checks the pinned inventory and every source byte without compiling drafts or running any embedded Lean command.

```sh
python3 -I - <<'PY'
import hashlib, json, pathlib
root = pathlib.Path(".")
data = (root / "inventory.json").read_bytes()
def check(ok, name):
    if not ok:
        raise SystemExit("Mismatch in " + name)
check(hashlib.sha256(data).hexdigest() == "c6d26bd60ea61edb62e79647a90aa49e42df1046ba5c5f1dd75a60950458d622", "inventory")
rows = json.loads(data)["files"]
check(len(rows) == len({row["file"] for row in rows}) == 9, "roster")
for row in rows:
    name = row["file"]
    body = (root / name).read_bytes()
    check(len(body) == row["bytes"] and hashlib.sha256(body).hexdigest() == row["sha256"], name)
    print(name, row["status"])
PY
```
