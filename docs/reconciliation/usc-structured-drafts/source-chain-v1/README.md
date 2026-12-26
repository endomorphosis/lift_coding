# Source review drafts behind the Title 10 pilot

The [archive index](archive/index.json) and [archive payload](archive/payload.zip)
match [Publicus](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/9bc3138dc7887666dc0de3edb8be7094c8388d71/experiments/20261226-ipfs-uscode-source-chain-drafts-v1)
byte for byte. The [independent readback](hub-readback.json) pins the revision
and both file hashes. The archive traces 13 stages from definition lookup to
the requests in the [Title 10 pilot](../title10-pilot-v1/).

**All 418 source bindings remain absent.** Both snapshots contain the same
418 requests. No authenticated statutory responses, approved readings or
legal decisions appear in this material. The two answered synthetic controls
are separate. Each of 7,487 occurrences matches its recorded character and
UTF-8 byte range, with required context still unavailable.

## Verify the archive offline

From the repository root, use Python 3.11 or newer in a private directory.
Use the [pinned transport reader](https://github.com/endomorphosis/lift_coding/blob/cdf4832061250873224e98ab415af2edaa8dbcba/scripts/autoformalization_lossless.py).
Inspect the two readers before running them. Treat recovered scripts and logs
as inert evidence. Allow about 2 GiB free memory and 0.6 GiB disk.

```sh
set -eu
archive=docs/reconciliation/usc-structured-drafts/source-chain-v1/archive
index_sha=667f0534ad8e3472f1baf86dce09db8a02c0319944c7ddd07570f4c89673bbce
payload_sha=8652896c911784f55768e28f64ca323c16e6e6aa21526d68633310a4b6258722
work=$(mktemp -d)
codec=scripts/autoformalization_lossless.py
printf '%s  %s\n' '548b6599b29736286954f0db6bcabe0356893d5ad5d4e5871584a82655e81a21' "$codec" | sha256sum -c -
python3 -BIS "$codec" "$archive" "$index_sha" "$payload_sha" --restore "$work/members"
reader=$work/members/verify.py.txt
printf '%s  %s\n' '79841002fe4503965939cb938a250c26f056341223f525746e3e5a8c4b18183c' "$reader" | sha256sum -c -
python3 -BIS "$reader" "$work/members" --index-sha256 "$index_sha" --codec "$codec" --templates "$work/portable"
```

Read the unpacked guide for the per-stage evidence map. Portable verification
checks 902 paths and restores 480 originals with no local prefix.
The operator independently restored 902 originals totaling 398,796,612 bytes
and rejected all 126 negative controls. The remaining 38 paths in the index
are hash references only, including test reports from eight failed attempts.
The verifier checks the retained outcomes without executing historical tests.

Of 455 historical source claims, 454 matched Git. The 31,354-byte source
of the first adapter is known only by its digest. The final adapter gives
the same 4,941 recorded outputs. This comparison leaves the first source
body missing. No model training, Lean proof credit or legal approval follows
from these checks.
