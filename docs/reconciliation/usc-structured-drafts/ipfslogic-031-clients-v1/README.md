# IPFSLogic 0.31 generated test clients

These two historical inputs identify the checks requested for the U.S. Code and Constitution library. They preserve the generated Lean text, including commands that ask Lean to print axiom dependencies. Their presence does not certify that the commands passed or that a legal reading is correct.

Compare the [pinned library on GitHub](https://github.com/endomorphosis/ipfs_datasets_py/tree/07d68980cc5605efc21654a56b3e5095560dc36b/ipfs_datasets_py/logic/autoformal/lean) and the [full release on Hugging Face](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/8f91a76a1bdea458bd07771601ab6b71ba7cc2e1/experiments/20261226-ipfs-uscode-logic-library-v31). The .DATA suffix keeps the archived clients separate from active Lean modules. Removing the suffix leaves the original bytes. The [index](index.json) includes the Git blob and SHA-256 identities.

| GitHub source | Publicus copy | Bytes | SHA-256 |
| --- | --- | ---: | --- |
| [ProofList.lean.DATA](ProofList.lean.DATA) | [ProofList.lean](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/resolve/8f91a76a1bdea458bd07771601ab6b71ba7cc2e1/experiments/20261226-ipfs-uscode-logic-library-v31/ProofList.lean?download=true) | 236,762 | `75bd1466203a15ae4d25671bc9b6657c373c3979397c5ff731c83b9f8f11240c` |
| [RuleChecks.lean.DATA](RuleChecks.lean.DATA) | [RuleChecks.lean](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/resolve/8f91a76a1bdea458bd07771601ab6b71ba7cc2e1/experiments/20261226-ipfs-uscode-logic-library-v31/RuleChecks.lean?download=true) | 604,323 | `bfa0a66570604ffbbe7cb485b01b2ec6910ed97ecc530b00f6ac88c119f3a1b8` |

Two negative examples have exactly the same bytes as their 0.30 predecessors. See [RejectCoverage.lean](https://github.com/endomorphosis/lift_coding/blob/478cb31b9246ff4b5b6041ae171048d23b556e2a/docs/reconciliation/uscode-passage-addresses/20261226-v2/generated/refusals/RejectCoverage.lean) and [RejectProvisions.lean](https://github.com/endomorphosis/lift_coding/blob/478cb31b9246ff4b5b6041ae171048d23b556e2a/docs/reconciliation/uscode-passage-addresses/20261226-v2/generated/refusals/RejectProvisions.lean). Those examples remain rejection cases.
