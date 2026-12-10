# Verification report

## Snapshot checks

On 6 December 2026 the lightweight checks covered executable-token preservation
against fixed source inputs, local dependency resolution, import completeness,
file hashes, exact comparator signatures, isolated challenge placeholders,
documentation links and removal of nonmathematical development material.
The snapshot is identified by [verification/source.json](verification/source.json).
No build or proof-export run was performed during that preparation stage.
The subsequent packaged-source build is reported below.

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
the relation to the historical evidence. Those source checks alone did not
establish a clean build of the packaged dependency arrangement. The later build
below checks that arrangement.
[Source binding](verification/evidence/source-binding.json) ·
[Mathematical coverage](CORRESPONDENCE.md)

## Packaged-source build, 10 December 2026

An isolated Linux checkout of release commit
`e7762830f1414d2966a9f577d3e19b3557693280` compiled with the unchanged Lean and
public dependency revisions recorded above and in
[verification/source.json](verification/source.json).
The checkout began without ISDE or bundled-companion build outputs. Only pinned,
revision-checked public dependency source and artifact caches were supplied.
The Lean search path contained only this checkout and the pinned toolchain.
Compilation used two CPU cores and `LEAN_NUM_THREADS=2`. The initial cache
attempt and default build together took 54 minutes 32 seconds
(12:42:29–13:37:01 UTC).

| Check | Result | Evidence |
|---|---|---|
| `lake build` (default ISDE target) | Exit 0 | [Build verdict](verification/evidence/packaged-clean-build.txt) |
| `lake build Solution` | Exit 0 | [Solution verdict](verification/evidence/packaged-solution-build.txt) |
| `lake env lean --trust=0 verification/Check.lean` | Exit 0; eight transitive axiom reports | [Axiom output](verification/evidence/packaged-compiled-check.txt) |

The axiom reports contain only `propext`, `Classical.choice` and `Quot.sound`.
The ordinary build covers its selected modules and their imported dependencies;
it does not compile every unimported auxiliary source file. No Comparator,
Nanoda, standalone proof export or independent kernel replay was run in this
execution. Their earlier results remain historical.

The initial `lake exe cache get` attempt exited 1 because the default user-cache
directory was unwritable. This did not prevent compilation with the copied
public caches. The outcome of the task-local cache retry and all build commands
is recorded in [the execution record](verification/evidence/packaged-build.json).
The retry occurred after the successful build and compiled checks; it encountered
repeated HTTP 403 download failures and was stopped with exit 143.
That record includes timestamps, dependency revisions, original log hashes,
excerpt hashes and the excerpt/redaction policy. Raw logs remain outside the
source distribution. Historical evidence files are unchanged.

The lightweight inventory, dependency-path, import, signature, challenge-hole,
documentation-link and compiled axiom-output validation also passed using
`python3 verification/check.py --axiom-log <compiled-axiom-log>`.
No Lean source, toolchain, Lake configuration or dependency revision changed.
