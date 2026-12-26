# U.S. Code and Constitution autoformalization drafts

**[Search the 0.32 directory](directory-v2/README.md)** or [get the same files from Publicus](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/29bed6dd954a7b772c5da8c2b994ab5f7f270dca/experiments/20261226-usc-constitution-draft-directory-v2). The newer edition checks both directions and includes the offline version browser. The original 22-collection guide follows.

This directory links 22 collections to fixed revisions on GitHub and Hugging Face. Use the [file map](#find-a-lean-source-on-either-site) to locate a particular Lean file. For the statutory pilot, start with [the Title 10 subjects](#trace-the-title-10-pilot) and compare the proposed definition against the two uses.

These are research records. They include competing readings, failed checks, fictional data and unreviewed proposals. The Title 10 review forms remain unsigned. A successful file check establishes which bytes you recovered. Legal approval, formal proof and permission to train each require their own evidence.

## Find a Lean source on either site

Download [lean-paths.json.xz](lean-paths.json.xz) and [draft-links.json](draft-links.json) from the same revision. The map includes files ending in `.lean`, `.lean.DATA`, `.lean.inc`, `.lean.txt` or `.lean.gz`, ignoring case. It also lists tests and rejection examples. Programs embedded in other containers may appear only in the collection tables.

| Starting point | Files with a matching source | How to look up a path in the map |
| --- | ---: | --- |
| [Publicus dataset](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/29a98e72af7c904dfc8c3ed72c6e0867b4a894e6) | 25,698 | `publicus.datasets.paths` |
| [Publicus model archive](https://huggingface.co/Publicus/legal-ir-autoencoder/tree/6f7188ce1de846f7d1d1f6d5af01ccb2377022ee) | 1,229 | `publicus.models.paths` |
| [Lift checkout](https://github.com/endomorphosis/lift_coding/tree/e5252c5cdca318ec64a2977849395ffead32ad40) and its nine direct submodules | 1,794 | `checkout.repositories`, then the repository name and `paths` |

The two Publicus listings cover 78,329 files. Their 26,927 named Lean paths correspond to 5,752 distinct source texts after decompression. The GitHub checkout covers a different snapshot and has 1,038 distinct source texts. The comparison uses pinned Git blob identities, release manifests and SHA-256, including Git LFS content hashes. We read the extra compressed and model examples separately. Each snapshot has its own cutoff.

This Python example checks the map before looking up a Title 1 source.

```python
from hashlib import sha256
import json
import lzma
from pathlib import Path

directory = json.loads(Path("draft-links.json").read_bytes())
ref = directory["file_map"]
def verify(data, record):
    if len(data) != record["bytes"] or sha256(data).hexdigest() != record["sha256"]:
        raise ValueError("Incorrect file or revision")

packed = Path(ref["file"]).read_bytes()
verify(packed, ref)
decoder = lzma.LZMADecompressor(format=lzma.FORMAT_XZ, memlimit=64 << 20)
raw = decoder.decompress(packed, max_length=ref["expanded"]["bytes"] + 1)
if not decoder.eof or decoder.unused_data:
    raise ValueError("Incomplete or concatenated file")
verify(raw, ref["expanded"])
locations = json.loads(raw)
dataset = locations["publicus"]["datasets"]
example = "releases/uslm-119-102-files-v1/lean/library/USCodeBooks/T01.lean"
match = dataset["paths"][example]
print(match, locations["github"][match["source"]])
```

* **From Hugging Face to GitHub** use the returned `source` key in `github`. For a direct file, use the repository, commit and the match's `path`. For `source-history`, download [the recovery reader and index](https://github.com/endomorphosis/lift_coding/tree/a6cfd1ca48860f542e312bec77c19e63c2b22628/docs/reconciliation/uscode-constitution-drafts/source-history-v1) plus the named `part`. Check their hashes in `draft-links.json`. After reviewing the reader, run `python3 -I -B recover.py restore "ARCHIVE_PATH" NEW_FOLDER` in their directory. Replace `ARCHIVE_PATH` with the match's exact `path`. An individual file is restored under its basename.
* **From GitHub to Hugging Face** open the repository entry and look up the full repository-relative path. Its `source` selects `datasets` or `models` in `publicus`. The eight `cycles` entries instead name a ZIP and the precise member within it. The ZIP's revision and digest are in the translation collection.
* **Check the result** against `sha256` and `bytes` in the match. For gzip, first compare the compressed bytes with `gzip` or `github_gzip`, then compare the expanded content. Keep failed attempts and alternative drafts separate when interpreting the results.

## Lean library editions

The [historical edition map](https://raw.githubusercontent.com/endomorphosis/lift_coding/a3197375d8ade7ccfc3eacf34f4a580ae67c6315/docs/reconciliation/lean-libraries-v27/drafts/libraries.json) connects 24 paired releases through 0.27 to 673 distinct Lean files across 6,781 paths. The archive label `archive-v7-1` lacks a registered readback and is excluded from that count. Edition 0.28 has 529 library files on [GitHub](https://github.com/endomorphosis/ipfs_datasets_py/tree/b33eb3b9e76916b38b4225889705820866925fd4/ipfs_datasets_py/logic/autoformal/lean) and [Hugging Face](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/cf1749d55386f1d29a5064e50f9d5ba92d7b6f0d/experiments/20261226-ipfs-uscode-logic-library-v28). Its [supplement](https://github.com/endomorphosis/lift_coding/tree/298e157091e0e422a70a7607901cd7d08a1a431e/docs/reconciliation/definition-scope-supplement) includes both audit programs.

Edition 0.29 has 543 Lean files on [GitHub](https://github.com/endomorphosis/ipfs_datasets_py/tree/1de60bd5f19047aaf5140545ffc2fa95bf71b83a/ipfs_datasets_py/logic/autoformal/lean) and [Hugging Face](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/4009a47ab085b47fc8e6b059dc193c7f63d38388/experiments/20261226-ipfs-uscode-logic-library-v29). The [Constitution supplement](https://github.com/endomorphosis/lift_coding/tree/5f708cb864e63ce30819f56d718bf5b86d4f5042/docs/reconciliation/constitution-drafts-v29) includes the two audit programs and three earlier byte checks. The [definition comparison supplement](https://github.com/endomorphosis/lift_coding/tree/57e91c74c08cd2062f0dedcf40eda755e9dc9c6d/docs/reconciliation/definition-comparison-drafts) preserves four earlier attempts and three audit sources from [the alternatives experiment](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/2ad00e7595959285ed2b1f38c651ddaecb4be221/experiments/20261226-ipfs-uscode-definition-alternatives-v1). See `lean_libraries` for the exact paths, revisions and hashes.

## Recover an earlier version

| Collection | What to look for | Download |
| --- | --- | --- |
| Restorable source assemblies | Start here to reconstruct editable sources. The restore covers 244 assemblies and 43,718 paths, with 852 embedded sources and 665 references. | [GitHub](https://github.com/endomorphosis/lift_coding/tree/8e14ae24d5c818971f0f3d49ab0e0fda34c93d76/docs/reconciliation/uscode-constitution-drafts/20261226-v1) · [Hugging Face](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/dfaa309dd96ab016134709ef571b10f9815fa236/experiments/20261226-uscode-constitution-draft-sources-v1) |
| Source history through IPFSLogic 0.27 | Both hosts restored 87,870 path occurrences from 12,271 distinct source files. This snapshot ends with the historical capture through version 0.27. | [GitHub](https://github.com/endomorphosis/lift_coding/tree/a6cfd1ca48860f542e312bec77c19e63c2b22628/docs/reconciliation/uscode-constitution-drafts/source-history-v1) · [Hugging Face](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/74b9af1b9128409a5a790257ec05d288f1d636b1/experiments/20261226-uscode-constitution-source-history-v1) |
| Recovered source groups | 2,998 distinct source texts from 1,623 groups, including shared dependencies and controls. Path observations can repeat a source. | [GitHub](https://github.com/endomorphosis/lift_coding/tree/45e6aa3e57903822d02e20fcf60b63ec7c8dd3f4/docs/reconciliation/uscode-constitution-drafts/recovered-source-groups-v1) · [Hugging Face](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/a1a3a33dead35920853a4b67b400cd7522f83513/experiments/20261226-legalir-recovered-source-groups-v1) |
| Recovered U.S. Code and Constitution worktrees | 405 historical file versions across 143 paths, including 36 Lean files from 916 retired checkouts. The archive on each host restores the same files. | [GitHub](https://github.com/endomorphosis/lift_coding/tree/4490286f9a617f5a4cbe6e834f2b108110797361/docs/reconciliation/usc-structured-drafts/recovered-worktrees-v1) · [Hugging Face](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/e75fcaa78e044da7cc6a2880e599dfb25782bf1e/releases/20261226-uscode-constitution-recovered-files-v1) |
| Recovered branches and worktrees | A 395-commit history links 637 source and test versions at 166 paths. The map identifies privacy-related replacements and their descendants. | [GitHub](https://github.com/endomorphosis/lift_coding/tree/44be18ea2534e09aecc896def73f1cb152ccc846/docs/reconciliation/uscode-constitution-drafts/branch-history-v1) · [Hugging Face](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/8221598bc5c4a9ac00cf9d2dc7856c44c9f044b9/experiments/20261226-legalir-recovered-branch-history-v1) |
| Uncommitted checkout versions | 181 versions at 89 paths from 84 snapshots. One placeholder was empty. For 25 versions the archive replaces local paths with portable markers. | [GitHub](https://github.com/endomorphosis/lift_coding/tree/741eacd0eb34898168c67daee6d6635e3b22a9d2/docs/reconciliation/uscode-constitution-drafts/checkout-versions-v1) · [Hugging Face](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/26ae779e6711f12d73f5a680ea6b8b814975f3eb/experiments/20261226-legalir-recovered-checkout-versions-v1) |
| Earlier Lean drafts and rejection examples | 443 distinct historical sources from 8,225 observations, plus three temporary inputs. Includes fictional examples and deliberate mutations. Treat archived code as text. | [GitHub](https://github.com/endomorphosis/lift_coding/tree/92f5120910ea0531e7ed2b37327b53ac3b82d12f/docs/reconciliation/usc-structured-drafts/legacy-lean-v1) · [Hugging Face](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/65adb29617f5356c71706c0bdf8af684a41d7383/experiments/20261226-usc-legacy-lean-drafts-v1) |

## Read the Constitution and U.S. Code drafts

| Collection | What to look for | Download |
| --- | --- | --- |
| Constitution drafts and historical Lean libraries | Constitution drafts with a map to earlier editions. The reconstruction covers 8,358 historical paths. It also needs the earlier libraries listed in the map. | [GitHub](https://github.com/endomorphosis/lift_coding/tree/a3197375d8ade7ccfc3eacf34f4a580ae67c6315/docs/reconciliation/lean-libraries-v27/drafts) · [Hugging Face](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/482937b4e431be9ea429d2f6f7bd7af4b6f6f2a6/experiments/20261226-ipfs-uscode-constitution-source-drafts-v1) |
| U.S. Code and Constitution inventories | The 648 historical records include inventories, candidate meanings and source graphs. The later Constitution inventory has 236 spans, including ancillary and inactive material. | [GitHub](https://github.com/endomorphosis/lift_coding/tree/5d084fd62c77d153392092918c22a2afd72e72ec/docs/reconciliation/usc-structured-drafts/structural-history-v1) · [Hugging Face](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/11f45a9f45c1d80de477253656152bf5c53a84fe/experiments/20261226-usc-constitution-structured-history-v1) |
| Constitution source drafts and alternatives | Rebuild 2,112 draft paths from 617 distinct source bodies using the pinned bases and 22 additional objects. | [GitHub](https://github.com/endomorphosis/lift_coding/tree/5f708cb864e63ce30819f56d718bf5b86d4f5042/docs/reconciliation/constitution-drafts-v29/release) · [Hugging Face](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/c4a8de5d9c99ea4540f491bf189c9693441fc901/experiments/20261226-ipfs-uscode-constitution-source-drafts-v2) |
| U.S. Code passage addresses | Address drafts, source order checks and Lean observations. The archive includes 58 members and references earlier files. Sixty refusals remain visible. | [GitHub](https://github.com/endomorphosis/lift_coding/tree/701e0716d152303087a2c6a3ba0484103c146789/docs/reconciliation/uscode-passage-addresses/20261226-v1/archive) · [Hugging Face](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/fb6e5b8d95ad6334d537f8a710bd32d906b0dfbb/experiments/20261226-ipfs-uscode-passage-address-drafts-v1) |
| Readings and unresolved definition links | 1,736 recovered paths include 13,484 declarations linked to terms, alternative readings and forecasts. Of 38,183 definition-use records, 5,989 lack a terminal definition. The archive preserves 12 reasons for those gaps. | [GitHub](https://github.com/endomorphosis/lift_coding/tree/6365fe2748cb4c3f6f6828a7b5dd4829b6d6419d/docs/reconciliation/uscode-constitution-drafts/readings-v1) · [Hugging Face](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/bb812042cd2fb2255f5023579c05a09e019a0a0b/experiments/20261226-uscode-constitution-draft-readings-v1) |
| Term tables and alternative drafts | 362,065 declaration sites across 1,089 Lean modules and 38,183 definition-use records. The 778 files include both sides of 1,457 alternative pairs. | [GitHub](https://github.com/endomorphosis/lift_coding/tree/5d417a2e871eafefb47978972fcbf4c550c8c84d/docs/reconciliation/uscode-constitution-drafts/programs-v1) · [Hugging Face](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/29a98e72af7c904dfc8c3ed72c6e0867b4a894e6/experiments/20261226-uscode-constitution-draft-programs-v1) |
| Historical U.S. Code source rows | 60,077 row observations across 282 source files. The data includes 128 excerpts and nine rows without text. The GitHub index points to the original Datasets files. | [GitHub](https://github.com/endomorphosis/lift_coding/tree/11e6b0adfe1a68ed9890d2d3a9907c8fb7ec04e2/docs/reconciliation/usc-structured-drafts/historical-inventory-v1) · [Hugging Face](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/7d8c058ff8c222d2c721d83c5222aae88123223c/experiments/20261226-usc-historical-inventory-v1) |

## Trace the Title 10 pilot

| Collection | What to look for | Download |
| --- | --- | --- |
| Title 10 review subjects | A proposed definition in §101 and distinct uses in §7213 and §7214. Four readings remain open. The eight unsigned subjects span two snapshots with 76 pending obligations. | [GitHub](https://github.com/endomorphosis/lift_coding/tree/5c7139ff90597089dc1063ea0d8ddc5a51d2dd20/docs/reconciliation/usc-structured-drafts/title10-review-v1) · [Hugging Face](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/514e795901ff74bddf671f45aa51160061d09668/experiments/20261226-usc-structured-drafts-v1) |
| Title 10 definition inputs | Nine tagged inputs, twelve graph bundles, eleven §7214 text anchors and 627 blank review forms. The altered table is a rejection example. | [GitHub](https://github.com/endomorphosis/lift_coding/tree/ac1c13692d452ed038e07c5b577665292a48efb4/docs/reconciliation/usc-structured-drafts/definition-inputs-v1) · [Hugging Face](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/16cfbc134ca5e181f6c4f972600c34b91931d2c6/experiments/20261226-usc-definition-use-drafts-v1) |
| Recovered Title 10 kits | Thirteen original ZIP files include 66 blank forms and 26 packet occurrences. Three supporting groups preserve earlier context. There is some overlap with the other Title 10 collections. | [GitHub](https://github.com/endomorphosis/lift_coding/tree/e61f7f3508398a4e70acb2996503ca1c399bc503/docs/reconciliation/uscode-constitution-drafts/title10-recovery-v1) · [Hugging Face](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/37ff78feffd4fe2e24bfff3cd628cbfe6fc35ce4/experiments/20261226-legalir-recovered-title10-v1) |

## Inspect evidence and unsuccessful attempts

| Collection | What to look for | Download |
| --- | --- | --- |
| Ordered span reconstruction | 147 occurrences across 78 distinct inputs. Of those occurrences, 112 are exact and 35 use portable replacements for private prefixes. | [GitHub](https://github.com/endomorphosis/lift_coding/tree/194435ad92a2c0e871d88b8349061b2472ee030f/docs/reconciliation/usc-structured-drafts/span-reconstruction-v1/archive) · [Hugging Face](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/445e2f368c77ddbbd08599fc723d34388617c323/experiments/20261226-ipfs-uscode-span-reconstruction-v1) |
| Span and graph proposals | 152 artifacts preserve earlier proposals and interrupted work. The replay recovered 418 review units with all 4,180 questions still open. | [GitHub](https://github.com/endomorphosis/lift_coding/tree/55a0b2f0843536bd862fc676905e2688089aae2b/docs/reconciliation/usc-structured-drafts/span-graph-v1/archive) · [Hugging Face](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/268499be33302346a47f8248fd94d93247b96de1/experiments/20261226-ipfs-uscode-span-graph-drafts-v1) |
| U.S. Code graph candidates | The retained exports contain 297,825 candidate rows and an earlier incomplete run. Thirteen citation nodes remain unresolved. | [GitHub](https://github.com/endomorphosis/lift_coding/tree/ad3becbeafaa17b4ee84a30adfbe9e469b648895/docs/reconciliation/usc-structured-drafts/primary-graph-v1/archive) · [Hugging Face](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/b6c3fe69b8f17ac571d3be55967f56117de13481/experiments/20261226-ipfs-uscode-primary-graph-drafts-v1) |
| Translation and stopping experiments | 36 distinct drafts across 43 paths. The GitHub files are expanded, and the Hugging Face payload preserves their contents. | [GitHub](https://github.com/endomorphosis/lift_coding/tree/96d42d8144f22753bd442726fae331640d1525e4/docs/reconciliation/usc-structured-drafts/translation-cycles-v1) · [Hugging Face](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/b21f4310ccb67b08b7c3c14345ef622a2957288c/releases/20261226-uscode-constitution-translation-drafts-v1) |
| Definition scope decoder trials | All nine historical Lean trials and their outcomes, including unsuccessful variants. The complete transcript release also records related work. | [GitHub](https://github.com/endomorphosis/lift_coding/tree/1cadda36fc0dd7711d1ec29732e47bda6de2400c/docs/reconciliation/definition-scope-drafts) · [Hugging Face](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/fd46898df85dc2da57626c572e79f0b25dff2a8d/experiments/20261226-ipfs-uscode-definition-transcripts-v1/history/decoder) |

## Match a file across sites

Download [draft-links.json](draft-links.json) and the shared file for the collection you want. Try [the Title 10 index on GitHub](https://raw.githubusercontent.com/endomorphosis/lift_coding/5c7139ff90597089dc1063ea0d8ddc5a51d2dd20/docs/reconciliation/usc-structured-drafts/title10-review-v1/index.json) or [the same index on Hugging Face](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/resolve/514e795901ff74bddf671f45aa51160061d09668/experiments/20261226-usc-structured-drafts-v1/index.json?download=true). Save it as `index.json` next to `draft-links.json`. The following check runs locally using only Python's standard library.

```python
from hashlib import sha256
import json
from pathlib import Path

directory = json.loads(Path("draft-links.json").read_bytes())
entry = next(c for c in directory["collections"] if c["id"] == "title-10")
item = entry["shared_file"]
data = Path(item["file"]).read_bytes()
if len(data) != item["bytes"] or sha256(data).hexdigest() != item["sha256"]:
    raise SystemExit("This file does not match the selected release")
print(entry["title"], item["file"], "verified")
```

For another collection, select its `id` and download the file named by `shared_file.file`. Compare the compressed bytes first when a filename ends in `.xz`. Then use that collection's instructions and manifests to verify the remaining files before opening any draft. For the Title 10 example, follow [the archive instructions](https://github.com/endomorphosis/lift_coding/blob/5c7139ff90597089dc1063ea0d8ddc5a51d2dd20/docs/reconciliation/usc-structured-drafts/title10-review-v1/USAGE.md).

## What the comparison covers

On 26 December 2026 we downloaded each shared file anonymously from both pinned revisions. All 22 pairs matched in content, length and SHA-256. The JSON lists the files under each selected Hugging Face directory, their sizes and SHA-256 digests, and how to find the corresponding GitHub data.

* **Same path and contents**. For 528 files, the GitHub tree contains the same relative name and the same Git blob identity as the published file bytes.
* **Compressed on GitHub**. For 12 Lean sources, the decompressed GitHub files matched the Hugging Face originals.
* **Packed on Hugging Face**. Three ZIP files group the 282 files from the [historical Datasets tree](https://github.com/endomorphosis/ipfs_datasets_py/tree/b81c99e7c6b86450b18a87a2afbfb5ba269972a8/docs/implementation/reports/evidence/legal_ir_autoencoder). The translation ZIP contains 22 files stored separately on GitHub. We verified each member against the original file.

Repeated paths, alternate readings and successive drafts overlap. Do not add collection sizes to estimate legal coverage. Some packages include portable substitutions for local paths or reference earlier editions. Check the scope of the specific release before interpreting its counts. This is a snapshot of the linked releases. Later work and private operational records are outside the comparison.
