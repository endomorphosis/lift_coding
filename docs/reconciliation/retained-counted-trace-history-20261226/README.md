# Counted trace recovery

The Datasets submodule at [5f5e92f4](https://github.com/endomorphosis/ipfs_datasets_py/commit/5f5e92f47385d4d0cc93351b2702c3002264fc86)
includes the forward relation trace from `7e30678cf` and the controlled prose
codec from `79fd15c48`. The decompiler tests from `df7dcb7d8` use the current
compiler's refusal of coordinated actors. All 1,097 cases in the three owning
suites passed, including seven installed Lean checks. This result covers the
integrated files. The older compiled readback depends on different Lake and
process owners and remains in the historical branch.

[counted-next-compiled-prose.bundle](counted-next-compiled-prose.bundle)
retains 111 commits and 1,641 objects from the Datasets recovery branch.
Its SHA-256 is `fe61ff123d81691a885994c2a792f52d654beb2c361b535ef722852cba0814ef`.
The branch ends at `a8cd9e0f78058a7a7ca24d5154fac3f65f3ff11a` and requires
`9e04e683f4b3771e349a3d6419fadc4d36054c76` from Datasets history.
The event-deadline commits in the bundle were already merged into Datasets
at `b3cbd3fec7ba57e8a18ff7e3983896185566b366`.

To inspect the history, run these commands in a full Datasets clone with
the bundle copied to the current directory. This fetch creates a separate
local branch for comparison.

```sh
git bundle verify counted-next-compiled-prose.bundle
git fetch ./counted-next-compiled-prose.bundle refs/heads/integration/counted-next-compiled-prose:refs/heads/recovery/counted-next-compiled-prose
git log --oneline 9e04e683f4b3771e349a3d6419fadc4d36054c76..recovery/counted-next-compiled-prose
```
