# U.S. Code source inventory

The [282 original files](https://github.com/endomorphosis/ipfs_datasets_py/tree/b81c99e7c6b86450b18a87a2afbfb5ba269972a8/docs/implementation/reports/evidence/legal_ir_autoencoder) are preserved in their original GitHub location. The [Hugging Face copy](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/7d8c058ff8c222d2c721d83c5222aae88123223c/experiments/20261226-usc-historical-inventory-v1) groups them into three archives with the same relative paths. This directory provides the same reader, index and guide as the Hub copy.

The offline reader confirmed identical counts from the GitHub downloads and the archive inputs. There are 60,077 section records, 60,068 paired spans and entities, 128 excerpts, and nine abstentions. All original admission and formalization flags remain false. See the [verification instructions](USAGE.md) and [associated historical receipts](../structural-history-v1/).

## File identities

| File | Bytes | SHA-256 |
| --- | ---: | --- |
| [USAGE.md](USAGE.md) | 3,005 | `600f29f0c1357c1ca7b3a1b77d3107870265673624a38e4954ba2447ce2cb04b` |
| [entities.zip](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/resolve/7d8c058ff8c222d2c721d83c5222aae88123223c/experiments/20261226-usc-historical-inventory-v1/entities.zip) | 5,900,021 | `faa2cfcb87aca00883b634d6fa7b62efdaf3ddd3139cb62f034e7a8e2f4ab443` |
| [row-index.json](row-index.json) | 157,839 | `cc0675f701ce850b42b2ae1adaa0e8cbf22f052f7d818a22fb5614f1897c635e` |
| [sections.zip](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/resolve/7d8c058ff8c222d2c721d83c5222aae88123223c/experiments/20261226-usc-historical-inventory-v1/sections.zip) | 78,463,755 | `1c0784eec3a40d083b3b9fa2cc6ed3f06aeb2dab12bd65ac9ed6aa4bd4ecac10` |
| [spans.zip](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/resolve/7d8c058ff8c222d2c721d83c5222aae88123223c/experiments/20261226-usc-historical-inventory-v1/spans.zip) | 77,832,541 | `75501fd205adc19522b676d43522e307e183c54bc4ecd573cfa54ede731eacee` |
| [verify_rows.py](verify_rows.py) | 7,255 | `458315a6b790f9d59f49aef146e44409ff7e0eea6551da98b79f168eed51a290` |
