# Lean semantics drafts for LegalIR

This collection recovers the exact Lean strings that support the U.S. Code formalization work. They came from 25 versions of [legal_native_ast_preservation.py](https://github.com/endomorphosis/ipfs_datasets_py/blob/435cc49818f15d372ea8495a0230ad3344462e54/ipfs_datasets_py/logic/autoformal/legal_native_ast_preservation.py). The link identifies the module at one public revision. The [index](index.json) identifies each recovered owner separately by SHA-256 and Git blob ID.

Across 406 working copies and 1,257 saved copies, 157 assignments in the 25 distinct source versions resolve to **15 distinct texts**. Seven of the 15 are also exact substrings of larger entries in [the embedded archive](https://github.com/endomorphosis/lift_coding/tree/14821e524c038137d0055c21ddeba44e932da9e3/docs/reconciliation/uscode-constitution-drafts/embedded-v1). Counts across those collections overlap.

## Compare versions

Each link below opens the original UTF-8 text. Multiple links in a row are alternatives from different source versions. They are sorted by digest, without implying a chronological order. Some are fragments that rely on adjacent declarations.

| Assignment | Texts by SHA-256 prefix |
| --- | --- |
| `COUNTED_SEMANTICS` | [fdcff83f56b8](counted-semantics-fdcff83f56b84d.lean.txt) |
| `MIXED_SEMANTICS` | [1c4e6b9853a7](mixed-semantics-1c4e6b9853a7d1.lean.txt) · [2947810ed077](mixed-semantics-2947810ed077cf.lean.txt) · [4608aaaa9b32](mixed-semantics-4608aaaa9b3208.lean.txt) · [762ba7fb4b8f](mixed-semantics-762ba7fb4b8f60.lean.txt) · [9ed97dd3433a](mixed-semantics-9ed97dd3433acd.lean.txt) · [ced097da3e61](mixed-semantics-ced097da3e6181.lean.txt) |
| `PARAMETRIC_COUNTED_SEMANTICS` | [2c5911be9992](parametric-counted-semantics-2c5911be9992f5.lean.txt) |
| `QUANTITY_FINITE_SEMANTICS` | [4a44aad7b20e](quantity-finite-semantics-4a44aad7b20e55.lean.txt) |
| `RELATIONAL_SEMANTICS` | [de801b7c45eb](relational-semantics-de801b7c45eb2c.lean.txt) |
| `SEMANTICS` | [d02aa2ae2908](semantics-d02aa2ae290833.lean.txt) |
| `SORTED_NATIVE_SEMANTICS` | [6e72ba2c70d3](sorted-native-semantics-6e72ba2c70d392.lean.txt) · [6fda9eccdc65](sorted-native-semantics-6fda9eccdc6507.lean.txt) · [839044ab36d7](sorted-native-semantics-839044ab36d787.lean.txt) · [cc23a946abad](sorted-native-semantics-cc23a946abadd4.lean.txt) |

## Reproduce a lookup

1. Run `sha256sum --check SHA256SUMS` from this directory.
2. Find an assignment digest in `index.json` under `inputs`. Its `lines` entry gives the inclusive, one-based source range in the corresponding version. Each input key is a SHA-256 digest of that version's Python bytes.
3. Look up the digest in `objects` and open the indicated `.lean.txt` file. To find matching uses of an exact substring, check the listed `contained_by_embedded_v1` identifiers with the earlier archive's `locations` command.

The recovery compared two independent static readings of the source, one using syntax trees and one using tokens. Only literal strings, named strings and concatenation were needed. No recovered Python or Lean code was executed. This preserves historical drafts and confers no legal, review, compilation or training status.
