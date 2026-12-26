# Replay US Code source coverage

The [coverage report](autoformalization-coverage-report.json) traces every physical corpus record in the pinned GraphRAG edition through the published passage, clause and definition archives. The [selection](autoformalization-coverage.json) identifies seven Publicus datasets by revision, index and anonymous readback receipt. Four are also in the [consolidated bundle](autoformalization-bundle.md). No checkpoint is needed.

**Scope**. This is a structural audit of `justicedao/ipfs_uscode@91ca1838853ac82d7a12dd4ab47d9686f47667f9`, release point `us/pl/119/102`. It checks all 16 physical corpus shards when supplied. It makes no claim about the other GraphRAG families, the completeness of the edition against official law, the correctness of any interpretation or the status of later legislation. The Constitution has its own paragraph and proof-path checks in the bundle.

## Reproduce the public portion

Run in a trusted Lift checkout with Python 3.11 or newer on Linux. Use a private recovery directory and new report paths. Each invocation below is independent once the seven archives are present.

```sh
python3 -BIS scripts/autoformalization_coverage.py
python3 -BIS scripts/autoformalization_coverage.py ./recovered --fetch --out ./fetched.json
python3 -BIS scripts/autoformalization_coverage.py ./recovered --out ./offline.json --ledger ./views.jsonl.gz
```

The first command validates the selection and previews sizes. Its `files_checked` is false. The second performs an anonymous fetch and full replay. An empty recovery needs 903 distinct downloads totaling 179,287,574 bytes. The checker reuses 816 identical files across archives. Budget 260,839,444 bytes for all 1,719 independent files, plus filesystem overhead. The third command requires complete local archives and writes a compressed address ledger. Only `--fetch` requests a network transfer. Archived programs are read as data.

The public replay verifies stored and expanded files, the predecessor indexes, the original assignment and recorded compiler and job bindings. It decodes every LW1 record, rebuilds lexical marks and checks text hashes, byte and character offsets, punctuation boundaries, layout and AP1 alternative counts. It reconstructs the input, encoded and decoded streams for 40 structural groups and 80 clause tapes. It also compares every definition candidate and lexical occurrence in order, including empty frames and competing readings. All 73 views over 8,192 bytes rejoin their original 71 records. The AP1 size limit is separately set at 8,300 bytes.

## Bind independent local inputs

The first optional check needs a Python environment with PyArrow and an existing local release root containing `manifest.json` and `data/corpus/part-000000.parquet` through `part-000015.parquet`. It verifies the manifest and each shard before reading. The original physical row order, record and text hashes, compact text, lengths and 12-field claims digest must agree. The partition comes from the preserved assignment. A claims digest identifies the supplied metadata without authenticating the underlying claims.

```sh
python3 -B scripts/autoformalization_coverage.py ./recovered \
  --graphrag "$GRAPHRAG_ROOT" --out ./by-title.json
```

The second optional check uses the maintained local version registry. The owner must already have the original 80 pairs of AP1 encoded and decoded packets. An empty catalog restore contains release receipts only. The checker opens one snapshot, matches all 160 original outputs to the archived producer digests, checks the exact decoded source and compares every stored term's tag, order and packet boundaries. The abandoned `apvolumegopen` attempt stays excluded. Its replacement `apvolumegagainopen` supplies u60 through u69. Both local options can run together.

```sh
python3 -B scripts/autoformalization_coverage.py ./recovered \
  --graphrag "$GRAPHRAG_ROOT" --ap1-registry "$AP1_REGISTRY" \
  --snapshot 2aa98c2ea1668dff0d6a6601e470c92de1cb67e2e89b33df98d47310fcdb9f26 \
  --ledger ./bound-views.jsonl.gz --out ./bound.json
```

Use the recorded snapshot only where that history exists. Omitting `--snapshot` pins the current registry once. Compare `checks` across runs. The report in this repository was produced with both local inputs. Public-only replay omits `by_title` and `ap1_snapshot`, reports zero local shards and zero packet and term payload checks. The remaining counts agree across both runs. Neither mode regenerates AP1 terms in Lean, executes an archived program, loads a model or scores heldout examples.

## Read the gaps

The 62,931 records contain 165,015,191 UTF-8 bytes. There are 164,349,054 passage bytes and 666,137 bytes of layout. AP1 covers 187,099 views with 211,397 proposed readings. Only 22 records have a reading for every body. Another 23,870 have none. The `mental` and `appropriation` grammars produced zero terms. A zero count describes the grammar's output.

| Partition | Records | Views | With AP1 terms | Multiple terms | Unmatched | Oversized | Residual without relation cue |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| Train | 50,406 | 432,956 | 149,240 | 18,606 | 283,654 | 62 | 56,529 |
| Validation | 6,240 | 51,960 | 18,113 | 2,308 | 33,842 | 5 | 7,036 |
| Holdout | 3,092 | 27,774 | 9,782 | 1,196 | 17,989 | 3 | 3,528 |
| Canary | 3,193 | 28,875 | 9,964 | 1,262 | 18,909 | 2 | 4,292 |
| Total | 62,931 | 541,565 | 187,099 | 23,372 | 354,394 | 72 | 71,385 |

Multiple terms are a subset of views with terms. Among views with no AP1 reading, 54,491 have reversible labels and 14,987 have reversible lists. Of the remaining 284,988, clause scanning finds a relation cue in 213,603. The other 71,385 include 42,887 without any marker. A relation cue is a lexical observation. No view receives legal approval from these checks.

Definition retrieval supplies 33,678 candidate readings in 22,450 views and 157,328 lexical links at 113,545 locations. All alternatives survive at the 26,590 locations with multiple matches. Retrieval does not choose a governing definition or decide scope.

**Keep the ledger separate from training.** It includes all four partitions. The same exact passage bytes occur in multiple partitions for 8,244 distinct texts spanning 59,434 occurrences. Among views with AP1 readings, 1,632 texts cross partitions and 1,398 of those are at least 100 bytes long. Counts by pair can overlap. Partition labels remain unchanged. Any future evaluation needs a separate eligibility and overlap review.

## Inspect a specific view

The optional gzip JSONL file begins with a header naming the fields, source and release pins, local input modes and limits on use. Each following array describes one view in physical order. `row` and `ordinal` are zero-based. The half-open UTF-8 offsets address the original record's text. The title is null without the physical corpus. Term hashes are null without the local packet check and otherwise follow `ap1_languages` in order. The file contains identifiers, hashes and structural evidence. Raw text and term bodies remain in the input archives.

```sh
python3 -BIS - ./views.jsonl.gz <<'PY'
import gzip, json, sys
with gzip.open(sys.argv[1]) as stream:
    fields = json.loads(next(stream))["fields"]
    for line in stream:
        view = dict(zip(fields, json.loads(line), strict=True))
        if view["partition"] == "train" and view["ap1_kind"] == "X":
            print(view["entry_cid"], view["byte_start"], view["byte_stop"])
            break
PY
```

The ledger is published locally only after all checks pass. Keep outputs outside selected archive directories and local input trees. A changed file, an omitted frame, an undeclared archive member, a wrong role or a different candidate order stops verification.
