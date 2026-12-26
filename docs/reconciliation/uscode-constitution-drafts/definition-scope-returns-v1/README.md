# A recovered draft of the U.S. Code definition exercise

The first saved version of [DefinitionScopeReturn.lean](DefinitionScopeReturn.lean.DATA) differs from the v0.28.0 release at line 60. In the proof of `iff_paid`, the branch for a returned document supplied the equation `e` as the witness. The release uses `rfl` at that position. It still uses `e` in the call to `exact_price`. The theorem statement is identical.

[See the entire change](v28.diff.txt) · [File identities](versions.json) · [Released source on GitHub](https://raw.githubusercontent.com/endomorphosis/ipfs_datasets_py/b33eb3b9e76916b38b4225889705820866925fd4/ipfs_datasets_py/logic/autoformal/lean/IPFSLogic/USCode/DefinitionScopeReturn.lean) · [Released source on Hugging Face](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/resolve/ca9741f8549666b4e1687d4980f20fba66959a49/experiments/20261226-ipfs-uscode-logic-library-v28/IPFSLogic/USCode/DefinitionScopeReturn.lean)

## Restore either version offline

Keep all five files together. In a fresh directory, run the commands below with GNU patch. No source file or proof assistant needs to execute.

```sh
sha256sum -c SHA256SUMS
patch --batch --forward --fuzz=0 --output=DefinitionScopeReturn.lean DefinitionScopeReturn.lean.DATA < v28.diff.txt
echo 'ee53c0705b8f3630b1da00caabe78914032a58983c390136741a668ed25c07ca  DefinitionScopeReturn.lean' | sha256sum -c -
```

The original 4,430 bytes remain in the `.DATA` file. The restored 4,432 bytes match independent downloads of the released source from both services. The suffix keeps the earlier version outside Lean module discovery. This archive preserves a development step. The earlier source has no assigned build result, proof credit, legal approval or training permission. Neither file establishes the meaning of a statute.
