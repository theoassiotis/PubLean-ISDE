# Mathematical references

The principal paper is *ISDE with logarithmic interaction and characteristic
polynomials*, [arXiv:2408.00717v2](https://arxiv.org/abs/2408.00717v2),
25 August 2024.

The following references specify mathematical conventions or source results
used in the correspondence. Module documentation retains the mathematical
descriptions; [DEPENDENCIES.md](DEPENDENCIES.md) lists the exact libraries.

| Reference | Mathematical use and source modules |
|---|---|
| [arXiv:2408.00717v2](https://arxiv.org/abs/2408.00717v2) | Principal results and source numbering: [ISDE/Statements.lean](ISDE/Statements.lean), [ISDE/Equilibrium.lean](ISDE/Equilibrium.lean), [ISDE/Intertwiners/HuaPickrellBoundaryPaths.lean](ISDE/Intertwiners/HuaPickrellBoundaryPaths.lean), [comparators/Challenge.lean](comparators/Challenge.lean). |
| [Qiu, arXiv:1410.1167v1, (58)](https://arxiv.org/pdf/1410.1167v1#page=35) | Signed Bessel factor and Hua–Pickrell normalization: [ISDE/HuaPickrellEquilibriumDefinition.lean](ISDE/HuaPickrellEquilibriumDefinition.lean), [ISDE/HuaPickrellZeroSineKernel.lean](ISDE/HuaPickrellZeroSineKernel.lean), [ISDE/Intertwiners/HuaPickrellExplicitEquilibrium.lean](ISDE/Intertwiners/HuaPickrellExplicitEquilibrium.lean). |
| [Graczyk–Małecki, *Strong solutions of non-colliding particle systems*, EJP 19 (2014), Corollary 1 and Theorem 4](https://projecteuclid.org/journals/electronic-journal-of-probability/volume-19/issue-none/Strong-solutions-of-non-colliding-particle-systems/10.1214/EJP.v19-3842.pdf#page=13) | Source noncollision and uniqueness comparison for Lemma 3.1. The automatic-noncollision bridge for arbitrary Lean candidates is outside the proved interface; see [ISDE/Finite/ClosedParticleStrongExistence.lean](ISDE/Finite/ClosedParticleStrongExistence.lean), [ISDE/Finite/CanonicalFiniteLawConverse.lean](ISDE/Finite/CanonicalFiniteLawConverse.lean) and [CORRESPONDENCE.md](CORRESPONDENCE.md). |
