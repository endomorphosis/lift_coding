# Inspect the incremental Lean drafts and build records

This snapshot preserves conditional examples used to test incremental compilation of legal definitions. It includes failed drafts, incomplete builds and simulated compiler results. None of the examples carries legal approval, proof credit for the U.S. Code, or permission to train a model.

## Verify the five files offline

Keep both ZIPs, `index.json`, this guide and `verify.py` in one directory. Compare the reader and index against the hashes in the GitHub release table. Then run the following command from that directory with Python 3.12 on Linux.

```sh
python3 -IBS verify.py 82fd297a4486e4164cd44b466311903377b274a545230ddb16e25275b8b22a7b
```

The reader uses the standard library. It checks file identities, inputs, selection, closures, expected refusals and the relationships between sources, receipts and outputs. It reads ZIP members in memory. It never runs a supplied program, imports a compiled Lean object, starts a model, or contacts the network. An independently pinned digest matters because a new index could describe a different experiment.

## Find a source or an output

Start with `observations.integrated.observed` in the index. The keys identify the family and run. For example, `fol/installed-parent-affected` lists six freshly built modules and seven reused modules. For each module, look up its digest in `sources` and read `lean/<digest>.lean` in `drafts.zip`. For a captured compiled output, look up the module in `artifacts` and read `compiled/<digest>.olean.DATA`. The suffix keeps the stored bytes inert.

Each of the three incremental test runs used Lean 4.34.1 on authored FOL and TDFOL fixtures. Here are the measured module calls for each family in each run. Version probes are counted separately.

| Run | Compiler calls | Reused modules |
| --- | ---: | ---: |
| Cold build | 13 | 0 |
| Unchanged replay | 0 | 13 |
| Changed definition | 6 | 7 |
| Clean rebuild of the changed input | 13 | 0 |

In each run the incremental and clean results agreed on the changed sources and compiled artifacts. The full run used 87 compiler calls and 28 version probes across five tests, including deliberate failures. Two changed-source checks invalidated reuse at close. In the broken donor case, the compiler rejected the first affected module and its descendants lost their eligibility. Earlier refusals without build records have no fabricated result. The three runs recheck the same scenarios. They are separate receipts for the same test cases.

The two pilot suites exercised seven tests each, including process controls. The pilot inputs and output digests are retained. Those tests did not keep the pilot build binaries. The distinct counts below describe archived material across all runs and controls.

| Contents | Count |
| --- | ---: |
| Lean texts, including negative and synthetic fixtures | 855 |
| Retained compiled objects | 166 |
| Project inputs and manifests | 120 |
| Native cache records with local details masked | 36 |
| Software-only cache records | 1,099 |
| Deliberately malformed cache input | 1 |
| Simulated or substituted outputs | 799 |
| Supporting bindings in the controls | 55 |

For preservation, cache filenames use the **original** SHA-256. Compare public bytes against the corresponding `transport` descriptor. Host paths and execution details are replaced with digest references. The owner's private dictionary can reconstruct the original byte strings and is deliberately excluded. Public data alone cannot authorize a live cache hit. Treat every entry in `controls.zip` as test data, including examples whose internal status reports success.

## Reconstruct the pinned source inputs

Use a local copy of the exact [ipfs_datasets_py](https://github.com/endomorphosis/ipfs_datasets_py) revision shown below. The reader checks the listed files, applies the stored edits in memory and checks each resulting Git blob identity. The working directory is left unchanged.

| Run keys | Base commit | Resulting input files |
| --- | --- | ---: |
| `incremental` | `e4d23e4f4b43404659eef5074c6d337b62679259` | 378 |
| `joined`, `joined-pilot` | `e4d23e4f4b43404659eef5074c6d337b62679259` | 393 |
| `integrated`, `integrated-pilot` | `22325aa2f4339ced7e0d68333c0e912e009d96b1` | 394 |

```sh
python3 -IBS verify.py 82fd297a4486e4164cd44b466311903377b274a545230ddb16e25275b8b22a7b --replay-base integrated ./checkout-22325aa2
```

The source check reconstructs the historical inputs, including the exact version of the test fixture that was imported at the time. A later fixture revision uses a signing-aware copy helper. A fresh compiler run must use the project's normal resource admission and source checks. This reader supplies neither a current execution grant nor a claim of semantic fidelity.
