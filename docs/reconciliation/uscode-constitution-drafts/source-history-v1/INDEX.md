# Source verification

Obtain `recover.py`, `index.json.xz` and the required `source-*.tar.xz` parts from the same immutable revision. Check [SHA256SUMS](SHA256SUMS) before use. The reader pins the compressed index at `c45eebf2be5fdd5f32f26b63ea8aad657dc82bf98f1774bf1774dcb02fed8f89` and checks its expanded digest. Its own SHA-256 is `0e55872238c88170126ecd0862dd1ab90a9033921e85ffea907d5ad105b625e3`. Start with the [recovery guide](README.md).

Each part contains a deterministic tar archive with only regular files named by SHA-256. The reader validates compressed and expanded lengths and digests, the member roster and every requested content digest. It writes the paths from the pinned index, checks the resulting tree and keeps files non-executable. Reserve a fresh directory on a local filesystem that supports directory sync. No network, package installation, project imports, model loading, legal review, code execution from the recovered tree or proof checking is needed for recovery.

## Index fields

Use `xz -dc index.json.xz > recovered-index.json` for the expanded JSON. `recover.py` enforces the exact lengths and hashes automatically.

- `paths` maps each archived relative name to its SHA-256. A repeated value preserves a second location for identical bytes.
- `objects` holds byte counts and Git blob SHA-1 values for the unmodified bytes. Git blob hashes include the Git blob header. SHA-256 covers only the original bytes.
- `parts` maps those file digests to storage objects. The member order and digest of each container are fixed.
- `revision` and `dataset` identify the original public inventory. `hub_lfs_oids` records the original Hub Git object IDs for direct LFS hosts. The content checks use the LFS SHA-256 or the ordinary Git blob ID, as appropriate.
- `archives` gives original package names, hash, size, Hub object ID and source member counts. A path in `members` retains that package name as a prefix, followed by its internal member name. Restoring these recovers the selected sources, without reconstructing an old binary package.
- `observed` counts examined containers. Of 523 paths, 461 contained selected sources. Another 52 had no named source in scope. Ten compiled archives contained 1,045 compiled entries. The compiled entries remain outside this package.
- `original_indexes` pins the preceding inventories used to reconstruct the draft, Charter, Git and library namespaces. It identifies original source material even where no second copy of the old container is needed. `books` maps the original 121 project names to source content and to their exact paths in the pinned collection.
- `releases` summarizes the direct, member and expanded paths at each release prefix. The four curated namespaces add historical aliases for those or other verified files. `groups` includes all seven namespaces.

## Verification record

The local build test restored the full file tree to an empty directory, checked 87,870 path and digest pairs against the original input maps, and compared all 13,179 directories including the root. An independent pass read every output file and checked size, SHA-256 and Git blob identity. The reader compared the restored tree against the full index with no missing or changed files.

The 24 recovery checks included a reconstruction of the books project against its independent manifest, a missing shard, changed content, a truncated index, a renamed source, a corrupted shard, an interrupted restore and a destination which already existed. Another 22 checks included an unexpected directory, directory case changes, reserved marker names, an unexpected link, unsafe names and the release summary counts. No legal, model or proof outcome is implied by these storage tests.
