# Restoring the 119–102 drafts

**Use a new folder name without `..`.** The original [instructions](README.md) used four restore and compare examples with `../` in the output path. The reader rejects these paths to keep recovery inside a physical directory. Use the commands below instead. The archive contents, reader and earlier checksums are unchanged.

Work from the directory that contains `uslm.py`. Verify the reader’s SHA-256 against `adb12d3b10acf996f5c570b7e5983aaff44f215c874d573ee72a51c4f9eeac70`. Place `source-history-v1`, `programs-v1` and `readings-v1` alongside this directory as described in the [download table](README.md#restore-the-snapshot). If you only want the example, you need the reader, its index, the declaration table and the two parts listed by the first command.

```sh
python3 -IB uslm.py parts trace/USCodeFiniteCases
python3 -IB uslm.py restore case-study trace/USCodeFiniteCases
python3 -IB uslm.py compare case-study trace/USCodeFiniteCases
```

This example restores seven paths and 116,650 bytes. To keep the recovery in a separate folder, start in a writable physical directory and pass an absolute path to `uslm.py`. The command looks up the parts beside the script.

For all 9,708 original files, with every part available, run the following from the reader directory.

```sh
sha256sum -c SHA256SUMS
python3 -IB uslm.py restore uslm-119-102 all
python3 -IB uslm.py compare uslm-119-102 all
```

Use one new directory per writer. For a new attempt after interruption, retain the unfinished copy and choose another name. The fully restored files occupy 7,106,010,274 bytes. These checks establish file identities, with no change to proof or review status.
