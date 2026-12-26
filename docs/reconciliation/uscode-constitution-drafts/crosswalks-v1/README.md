# U.S. Code draft mappings for 119–102

This archive preserves 15 versions of the draft mappings between numbered U.S. Code text blocks and source records. They share an edition label and often reuse the same bytes. A later file can still differ in its choice of source record, its coordinates or its unresolved cases. Use the version name and file hash together.

**These are drafts.** A literal match is a property of stored text. The mappings leave legal interpretation, governing definitions, scope and eligibility for training or evaluation open. All four included source review forms remain blank. The archive makes no claim of proof or final corpus admission.

## Inspect an example

[Title 10 examples](TITLE10.json) · [Original mapping totals](SUMMARY.json) · [Entry links](LINKS.json) · [Book checks](BOOKS-CHECK.json)

With Python 3.10 or newer, review `crosswalk.py` and verify its SHA-256 against `be4034d4b0c12db49ef6eb8352e9fbfd532ffff666ac9365b24783c1a11803e8`. The script uses only the standard library and performs no downloads. Start in this directory. For the first two commands you need only the reader and `index.json`.

```sh
python3 -IB crosswalk.py summary
python3 -IB crosswalk.py parts pilot
python3 -IB crosswalk.py lookup usc10.xml 31220
python3 -IB crosswalk.py pilot
```

The last two commands use seven compressed parts totaling 17,528,256 bytes. For `pilot`, also keep `books.json`, `T10-sample.tsv` and the [unsigned review kit](title-10-us-pl-119-102-unsigned-review.zip). The reader verifies the kit without extracting files. Each lookup reports the original row, line number and parent entry when available. To inspect just one release, append `--version uslm-119-102-crosswalk-appendix-xml-v1` to the lookup. Preserve the original case of member names, including `usc05A.xml` and `usc11a.xml`.

### Why the offsets differ

The example follows four passages from the selected OLRC XML archive at `us/pl/119/102`. In 14 versions the body has an exact literal record. The remaining version records unavailable text and no parent. The table gives one-based source line numbers in the Lean book data. Position pairs are zero-based, end-exclusive UTF-8 offsets in two **different** text views.

| Title 10 selection | Block | T10.tsv line | Review view, trimmed | Historical parent |
| --- | ---: | ---: | ---: | ---: |
| §101(b)(1) | 42 | 44 | 6524–6591 | 6162–6225 |
| §101(b)(2) | 43 | 45 | 6593–6673 | 6230–6306 |
| §7213 content | 31219 | 36639 | 102–295 | 100–293 |
| §7214 content | 31220 | 36640 | 90–253 | 88–251 |

The review view of the first two passages includes the printed labels `(1) ` and `(2) `. The block text omits those four bytes. The reader checks the labels explicitly. The two other passages retain the exact 193 and 163 body bytes, respectively, after trimming boundary whitespace. The hash for block 31220 is `3c8264afde92003a962dc254b3bc0192858cdfa2b5f6f1ed82cd1e1a82c1313e`. Its historical offsets refer to the parent identified in that version. Reusing those offsets in the review view would select the wrong bytes.

The sample keeps the two `may` cues and both definition wordings. It leaves the relationship between approval in §7213 and detail in §7214 undecided. The link check validates stored entry IDs inside each release. It does not authenticate the parent text in an external corpus or make a legal decision.

## Restore all versions offline

Download actual file contents to a case-sensitive filesystem. Start in the folder containing the reader. Pick a fresh, private output directory for each writer, without symbolic links or parent traversal. The original files require 3,642,145,724 bytes.

```sh
sha256sum -c SHA256SUMS
python3 -IB crosswalk.py verify all
python3 -IB crosswalk.py restore versions all
python3 -IB crosswalk.py compare versions all
python3 -IB crosswalk.py check-links
```

The 905 paths preserve 492 distinct byte sequences, including 15 zero-length title files. The original [Hugging Face inventory](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/65adb29617f5356c71706c0bdf8af684a41d7383/releases) records them under `uslm-119-102-crosswalk-*`. The index preserves paths relative to `releases/`. Each version has 58 book files, its own parent table and a README. Four have a manifest and one has a separate text mismatch classification. There is no synthesized manifest for older versions.

The 92 compressed parts total 122,035,216 bytes. They encode shared literal lines and per-file order. Recovery checks compressed and expanded sizes and hashes, original file SHA-256 and Git content IDs. It writes private files with no execute permissions. A folder containing `.restore-incomplete` remains unfinished. Use a different name after interruption. Whole-tree comparison rejects extra entries. Comparing a subset checks only the requested paths.

Replace `all` with a version directory, an exact path, a shared name such as `books/usc10.xml.jsonl`, or `pilot`. Use `list` to see source file hashes. Use `parts` to identify compressed files before fetching a selection. Run `lookup usc02.xml 362` to see how a missing record differs from an explicit blank.

## Compare against the archived Lean book tables

Use the companion data from [GitHub](https://github.com/endomorphosis/lift_coding/tree/cf81ff226656db563ca23826a64deb51a182ce05/docs/reconciliation/uscode-constitution-drafts/uslm-observations-v1) or [Hugging Face](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/8168a2d42b2e0f2e3a9ec40e4338811068baa3a2/experiments/20261226-uslm-119-102-draft-recovery-v1). From a common parent directory, name these folders `uslm-observations-v1` and `crosswalks-v1`. Use the [source history](https://github.com/endomorphosis/lift_coding/tree/a6cfd1ca48860f542e312bec77c19e63c2b22628/docs/reconciliation/uscode-constitution-drafts/source-history-v1) sibling layout. The first command prints the exact parts you will need.

```sh
python3 -IB uslm-observations-v1/uslm.py parts lean/library/USCodeBooks
python3 -IB uslm-observations-v1/uslm.py restore books lean/library/USCodeBooks
python3 -IB crosswalks-v1/crosswalk.py check-books books/lean/library
```

`check-books` reconstructs the source text of 852,898 table rows in 692,662 blocks across 58 members. It verifies the complete view hash of every member, checks the positions of the pieces, and compares block hashes in the mappings. Fourteen releases contain matching hashes for every block. The text-unavailable release contains 691,790 records and omits the 872 blank blocks. An omitted owner stays absent. The reader checks an owner field wherever the archive provides it.

The [recovery log](RECOVERY.json) records one complete restore and comparison to original bytes. [Reader checks](CONTROL-CHECKS.json) include failures expected for corrupt parts, a changed cue, an edited approval claim and links substituted for regular files. None of these checks compile Lean or execute recovered programs.
