# Dependencies

Lean is fixed to `leanprover/lean4:v4.35.0`, compiler `eb6cafb7290e8bd5f2937522d8d804f58f02bafc`.
Mathlib is fixed to `56a005855ea17e0b0958f73ec801ae140b0a1679`.
All external public dependencies retain their full locked revisions in
[lake-manifest.json](lake-manifest.json) and
[verification/source.json](verification/source.json).

| Bundled package | Mathematical content |
|---|---|
| `vendor/laguerrePilot` | Brownian constructions, stochastic integration, localisation and singular finite systems. |
| `vendor/matrixBougerol` | Matrix stochastic calculus, multiplicative matrix dynamics and time reversal. |
| `vendor/cauchyMoments` | Hermitian coordinates, spectral identities and finite Hua–Pickrell analytic inputs. |
| `vendor/lean-orbital-beta` | Orbital links, coherent probabilities and boundary classification. |
| `vendor/lean-orbital-beta/compat/random-entire` | Random Entire compatibility library, canonical products and ordered matrix models. |
| `vendor/leanInterlacingDiffusions` | Interlacing kernels and finite stochastic calculus. |
| `vendor/huaPickrellDiffusions` | Finite Hua–Pickrell SDEs, intertwinings, boundary and equilibrium interfaces. |
| `vendor/lean-inverse-Wishart` | Inverse-Laguerre factorial measures and hard-edge spectral limits. |

All companion mathematical modules are bundled as source under their existing
namespaces and import paths. The root and companion Lake configurations use
local relative paths. The root dependency resolution fixes the companion versions,
including transitive inputs. The Random Entire port remains nested in the Orbital
Beta package because its configuration and module roots use that layout.

Each bundled package has a `SOURCE.json` identifying its source content.
[verification/lean-sources.json](verification/lean-sources.json) records executable
token hashes. Public dependencies remain external and require network access or
an ordinary public cache on first setup. Bundled companion code requires no
remote companion repository or prebuilt companion artifact.

See [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) for licensing.
