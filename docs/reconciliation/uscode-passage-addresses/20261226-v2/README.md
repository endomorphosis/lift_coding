# Passage clients and verification scripts

The [seven archived files](archive/) match [Publicus](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/0178da51bfb95be4d39590c0bc211ad312787481/experiments/20261226-ipfs-uscode-passage-address-drafts-v2) byte for byte. They supplement the [first collection](../20261226-v1/) with two superseded Lean files and their history. Neither draft belongs in the active build.

The early test returned exit code 0 from Lean and failed the runner’s dependency check. The [recorded output](archive/rejected-axioms.txt) lists propext. The [corrected run](archive/corrected-axioms.txt) prints eleven empty reports. The final theorem has a different statement. Read the [comparison](archive/USAGE.md) before using either result.

The [generated files](generated/) reproduce two query lists and two refusal fixtures from the [0.30.0 proof cache](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/f3c21522bfb1df7416dbafe3202f29abad4634f5/experiments/20261226-ipfs-uscode-logic-library-v30). The corresponding library is in [Datasets](https://github.com/endomorphosis/ipfs_datasets_py/tree/435cc49818f15d372ea8495a0230ad3344462e54/ipfs_datasets_py/logic/autoformal/lean). These archive checks concern the files and reports. They establish no legal interpretation.

## Verify an offline copy

Run from this directory in a trusted checkout. The verifier reads the archived data without compiling the drafts.

    printf '%s  %s\n' b2347713b3b7d008ccd8177d52e1841e1ba1a07577684a182c94186a9f370881 archive/verify.py.txt | sha256sum -c - &&
    python3 -BIS archive/verify.py.txt archive ac7583ad7bd16981c6a9451ba153a722fe737462c721841ea77126cb65185c50 --generated generated

| File | Bytes | SHA-256 |
| --- | ---: | --- |
| [InspectPassageCoverage.lean](archive/InspectPassageCoverage.lean) | 6297 | 24b1a2b1e2806b3eeb17db4805391e4c884d55359dfb46792ef27e79ea2af904 |
| [PassageCoverageCases.lean](archive/PassageCoverageCases.lean) | 3499 | 478c09d506187f994f84c0b1e83263e28f3c094fadc816d6597d11f8da9444b9 |
| [USAGE.md](archive/USAGE.md) | 2688 | 5eef07e8a8b74b88bedd9f9d579321cd0520e6d611f0162973b790f724326414 |
| [corrected-axioms.txt](archive/corrected-axioms.txt) | 845 | 14659f223dc2d290379662ced8d23edd48b6675559133f4c222972106a039bd3 |
| [index.json](archive/index.json) | 4441 | ac7583ad7bd16981c6a9451ba153a722fe737462c721841ea77126cb65185c50 |
| [rejected-axioms.txt](archive/rejected-axioms.txt) | 844 | f1dd51795c8a11e96f8dbd007c81e7da7e9d2cc7a350a8356fb20206f44f5e58 |
| [verify.py.txt](archive/verify.py.txt) | 7031 | b2347713b3b7d008ccd8177d52e1841e1ba1a07577684a182c94186a9f370881 |
| [ProofList.lean](generated/ProofList.lean) | 228023 | 42b52f7b22d89ecf19cf90ddfe6504ee52e6ef25d58a83ef2838e9a3700f816e |
| [RuleChecks.lean](generated/RuleChecks.lean) | 574762 | 4e8f4e7a4d6b044e7eb41ea62b04fed4ff8a7c9e5e92f664374598ff8f787740 |
| [refusals/RejectCoverage.lean](generated/refusals/RejectCoverage.lean) | 9027 | 31be5d995036104e4bed886c37b8f50867545e4f0f9cc987beca38e4ccaafd58 |
| [refusals/RejectProvisions.lean](generated/refusals/RejectProvisions.lean) | 2012 | 9eb563a175918082aeba6ec6b22b8e89bb91a2b56822603a60c30b566a12175f |
