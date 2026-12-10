# Verification report

## Snapshot checks

On 6 December 2026 the lightweight checks covered executable-token preservation
against fixed source inputs, local dependency resolution, import completeness,
file hashes, exact comparator signatures, isolated challenge placeholders,
documentation links and removal of nonmathematical development material.
The snapshot is identified by [verification/source.json](verification/source.json).
No build or proof-export run was performed on this packaged snapshot.

## Historical verification on the corresponding mathematical sources

The following checks completed on Linux with Lean 4.35.0, compiler
`eb6cafb7290e8bd5f2937522d8d804f58f02bafc`, and Mathlib
`56a005855ea17e0b0958f73ec801ae140b0a1679`.

| Check, 6 December 2026 | Result | Evidence |
|---|---|---|
| Ordinary production build with revision-matched caches | Exit 0, 6,074 jobs | [Build excerpt](verification/evidence/build-verdict.txt) |
| Sandboxed Comparator, eight targets | Exit 0, statement and definition agreement, permitted axioms and Lean kernel acceptance | [Default verdict](verification/evidence/comparator-verdict.txt) |
| Sandboxed Comparator with Nanoda | Exit 0, Nanoda and Lean kernel acceptance | [Extended verdict](verification/evidence/nanoda-verdict.txt) |
| Ordinary Solution module kernel replay | Exit 0 | [Replay excerpt](verification/evidence/kernel-replay.txt) |
| Transitive axiom queries for all eight solutions | Only `propext`, `Classical.choice` and `Quot.sound` | [Axiom reports](verification/evidence/axioms.txt) |

The successful runs used the official Bubblewrap sandbox. Earlier launcher
availability attempts exited 1, 134 and 1. These attempts establish no proof
verdict. The final two Comparator runs both exited 0.
[Historical execution statuses](verification/evidence/execution-status.json)

The public evidence consists of exact verdict excerpts and axiom reports.
[Archive hashes](verification/evidence/archival-hashes.json) identify the original
compressed and uncompressed logs. Excerpts omit warnings, unrelated runtime
details and source-development material.

Every included mathematical source file retains its executable tokens.
The comparator types, proofs, configurations and axiom policy are preserved.
The module relocation keeps the names `Challenge` and `Solution`.
Companion package resolution now uses bundled relative paths, with the
same public versions and mathematical content. These source checks establish
the relation to the historical evidence. They do not establish a clean build
of the packaged dependency arrangement.
[Source binding](verification/evidence/source-binding.json) ·
[Mathematical coverage](CORRESPONDENCE.md)
