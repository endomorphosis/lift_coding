# Reconstruct the Constitution Lean drafts through IPFSLogic 0.29

This snapshot preserves 2,112 observed paths with 617 distinct source bodies, including every path in the [0.27 draft set](../lean-libraries-v27/). A full restore writes 30,317,994 bytes. The inventories include experimental and superseded drafts. Restoration checks byte identity. It does not check proofs or endorse any legal interpretation.

Use [the restore guide](release/USAGE.md) for either Git or Hugging Face. Check these SHA-256 digests before using the offline reader.

| File | SHA-256 |
| --- | --- |
| [Index](release/index.json) | `672df48a48579b1c008fde7b11b0aadaa2eb849a62b04de6dc41092d20a191ad` |
| [Reader](release/verify.py.txt) | `38a2e34de3a8da0bb26507f5275dfbb2b94f99e3d04f2ff94a6b209c61e61aac` |
| [Every path](release/paths.json) | `ac1a81179d61551fe2a5573b148c8395b33356ddf6d0c20dddcf124a298a5b1a` |
| [Content and locations](release/sources.json) | `deb6d67910bc7596789137424f775b15b8edb82638a92ccaf7e32214e1616233` |

### What changed

This directory stores the 27 additional source bodies needed beyond earlier publications and the 0.29 library. The [Hugging Face supplement](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/c4a8de5d9c99ea4540f491bf189c9693441fc901/experiments/20261226-ipfs-uscode-constitution-source-drafts-v2) supplies 22. The other five were already in separate Hub releases. [ProofList](derived/ProofList.lean.DATA) and [RuleChecks](derived/RuleChecks.lean.DATA) are inventories from the [0.29 proof archive](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/4009a47ab085b47fc8e6b059dc193c7f63d38388/experiments/20261226-ipfs-uscode-logic-library-v29). [CheckCopy](v4/native/CheckCopy.lean.DATA), [copy](v4/native/copy.lean.DATA) and [bound](v4/native/bound.lean.DATA) accompany the [V4 evaluation](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/562e04a72466c7f716f5409cd1c14898dd4bc65e/experiments/20261226-ipfs-uscode-constitution-byte-judgment-v4). These files are preserved as data outside the Lean build.

[Machine-readable links](releases.json) record the immutable revisions and anonymous readback checks. The [V4 weights](https://huggingface.co/Publicus/legal-ir-autoencoder/tree/6f7188ce1de846f7d1d1f6d5af01ccb2377022ee/experiments/20261226-ipfs-uscode-packed-constitution-bytes-gb10-v4) are separate from the source archive. Restoring the Lean files requires no model download. The 45 internal development pairs were used during development, and those experiments do not establish generalization or legal correctness.
