# Title 10 pilot, source reviews and finite controls

This [index](archive/index.json) and [payload](archive/payload.zip) match
[Publicus](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/ff9742cff2308e0493c3a4cdbc0ab75788bda07f/experiments/20261226-ipfs-uscode-title10-pilot-drafts-v1)
byte for byte. The [readback](hub-readback.json) pins the dataset revision and
both file hashes. These are historical drafts for three 2024 source observations.
**No legal interpretation, proof or training target was approved.**

| Evidence checked | Result |
| --- | --- |
| Title 10 §§101, 7213 and 7214 | 1,884 records, 136 candidate paragraphs and 491 context controls |
| §101 preparation | 560 blank guides and 560 pending subjects |
| Two proposed definitions | 8 distinct occurrences, 48 distinct open context slots |
| §7213 | Two partial readings share six upstream issues and each adds one |
| §7214 | Lexical scope only, no typed reading or statutory lowering |
| Crosswalk | 20 cache observations, 6 parents, 103 overlaps over 59 of 418 requests |
| Nine pilot requests | No overlap with any cache match, no occurrence selected |
| Candidate graphs in this comparison | 8 of 16 have both cache and row identity, 75 nodes, no edges |
| Authored examples | 9 finite modal contrasts, 8 counting controls, 6 equality witnesses |

The verifier checks historical test outcomes, including failed attempts.
It evaluates the finite examples over their declared models. The Lean
definition agrees with the saved report. No kernel check or legal judgment
follows from that equality. The [earlier §101 preparation](../section101-preparation-v1/)
and the [graph drafts](../span-graph-v1/) have separate populations.

## Inspect the portable copy

Use a clean temporary directory from the Lift repository root. Read
`USAGE.md` and review the reader source before running it. Keep the
restored scripts and patch drafts as inert data.

```sh
root=docs/reconciliation/usc-structured-drafts
archive="$root/title10-pilot-v1/archive"
index_sha=4357de97d35735bcf3d3b6728b5fc306672ea752b4a93e1488fb22f7d233de6e
payload_sha=3704f0491514867df0258eede66b92c9da4a14ad35181449d513758c35903d13
work=$(mktemp -d)
python3 -BIS scripts/autoformalization_lossless.py "$archive" "$index_sha" "$payload_sha" --restore "$work/members"
printf '%s  %s\n' 'da2242daf449b9cee724034053cd77476458034672cdfa854fa11b496c289f29' "$work/members/verify.py.txt" | sha256sum -c -
python3 -BIS "$work/members/verify.py.txt" "$work/members" --index-sha256 "$index_sha" --templates "$work/portable"
```

The first check covers 258 portable paths. Reuse three earlier archives
to see all 336, including the definition alternatives and the section views.

```sh
mkdir "$work/prior"
cp "$root/structural-history-v1/drafts.zip" "$work/prior/structural.zip"
cp "$root/definition-inputs-v1/drafts.zip" "$work/prior/title-10-inputs.zip"
cp "$root/legacy-lean-v1/drafts.zip" "$work/prior/lean.zip"
python3 -BIS "$work/members/verify.py.txt" "$work/members" --index-sha256 "$index_sha" --archives "$work/prior" --templates "$work/linked"
```

Start with `$work/linked/integration-export/README.md` and
`$work/linked/graph-readiness/crosswalk-01/manifest.json`. Linked public
verification checks 336 template hashes and 116 original hashes.
The local reconstruction using the original prefix and plan verified
all 336 paths, 42,591,427 bytes. The 78 rejection checks included
fabricated answers, dropped graph edges and changed evidence.
Four raw acquisition paths and three machine-specific logs are listed
by hash only. No raw markup is included in the samples. The usage guide
lists earlier archives on both hosts and records the limits of each result.
