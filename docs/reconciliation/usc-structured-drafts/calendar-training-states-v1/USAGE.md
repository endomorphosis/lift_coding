# Recovered LegalIR experiment weights and optimizer states

This archive pairs the [study reports](https://github.com/endomorphosis/lift_coding/tree/121591b90ad24ac1043b3b61476d046ea1d958ad/docs/reconciliation/usc-structured-drafts/calendar-training-recovery-v1) with their experimental weights. These are small, heterogeneous research components. No checkpoint has been approved for statutory interpretation or production use. Recovery runs no training or evaluation.

## Contents

* Thirty JSON checkpoints include optimizer state. Thirteen further JSON records hold fitted policies or weights. One zero-step JSON checkpoint preserves an initialization dependency.
* Twenty PyTorch files form ten distinct model and optimizer pairs. Eleven report selections share those ten pairs. The storage bytes were compared without unpickling. Compatibility with any particular loader remains untested.
* The 64 distinct files occupy 46,322,666 bytes before compression. Restoring both names for each repeated file gives 66 paths. Sixteen earlier span checkpoint digests remain references outside this package.

Use `states.json` to follow a file digest to its category, its original relative names and the relevant reports. A directory association locates the study and does not certify that a file participated in a scored run. The report keys are original document digests. The [source package](https://huggingface.co/datasets/Publicus/autoformalization-artifacts/tree/1c09e8c9e4fde636fdff3dc933813e08ae20f9c7/releases/20261226-recovered-legalir-calendars-and-studies-v1) explains how to restore the original documents from the portable records. Each original report may reference further inputs.

## Verify and recover

Download the release's `index.json` and `payload.zip` into a separate directory. Use the reader and independent digests in the companion GitHub directory. After extracting, run the following inside the extracted directory with a new destination in a private directory you control.

    python3 -BIS verify.py.txt --restore DESTINATION

Omit the optional argument to verify the files in memory. The verifier checks SHA-256, the role map, step identifiers for paired records, and the ZIP storage and metadata bytes. It never imports a model package or deserializes a pickle. Treat the original PyTorch files as untrusted data. Do not run a general pickle loader on them. All restored files retain their original bytes and historical scope.

