# Corrections and differences from the paper

This document concerns [arXiv:2408.00717v2](https://arxiv.org/abs/2408.00717v2),
dated 25 August 2024. It records formula corrections, proof differences and
qualifications relevant to the formalisation.
[CORRESPONDENCE.md](CORRESPONDENCE.md) gives the complete release scope and
the paper-to-Lean mapping.

| ID | Paper location | Difference |
|---|---|---|
| C1 | §2.6, (70), Lemma 2.42 | Apply the inverse Fourier normalization once |
| C2 | §2.6, (60), (64), Theorems 2.35–2.39 | Probability permutation average on full space |
| C3 | Proposition 3.7 | Different proof of the original graph-core result |
| C4 | Definition 5.2 | Punctured state space, signed Bessel factor and corrected prefactor |
| C5 | Definition 1.5 and Proposition 3.16 | Scale-four inverse-Bessel equilibrium |
| C6 | §2.3, (34), and §2.6 spline prose, (73) | Haar rank, spline smoothness and determinant prefixes |
| C7 | Proposition 2.28 | Linked compact tests need not remain compactly supported |
| C8 | §3.3, (107)–(108) | Inverse multiplier and fixed-horizon reversal |
| C9 | Proposition 4.2, (109)–(110) | Rank-normalized characteristic roots |
| C10 | §4.2 and proof of Theorem 1.9 | Logarithmic derivative factor and marginal uniqueness argument |

## C1. Normalize the Fourier pairing once

The displayed Fourier pairing in (70) applies an additional `1/(2π)` to an
already normalized inverse transform. The formalisation uses the normalized
transform once. At frequency zero the two printed lines differ by a nonzero
multiple of `g(0)` for a test with `g(0) ≠ 0`.

**Lean implementation.** `eventually_uniform_splineFourierError` proves the
uniform estimate for arbitrary integrable complex tests. See
[SplineFourier.lean](ISDE/Approximation/SplineFourier.lean).

**Effect.** This repairs the estimate's Fourier convention.

## C2. Average the full-space permutation sum

When a full-space integral represents a probability, its symmetrization is
the permutation average. The inverse factorial derivative factors in the
paper are retained, and the full-space permutation sum is divided by `K!`.
Sorting then recovers the ordered law. The unnormalized mass-`K!` version of
the uniform approximation estimate follows by undoing that normalization at
both ends.

**Lean implementation.** See
[SymmetrizedRows.lean](ISDE/Approximation/SymmetrizedRows.lean),
[FiniteSplineDensities.lean](ISDE/Approximation/FiniteSplineDensities.lean),
[GaussianBoundaryDensity.lean](ISDE/Approximation/GaussianBoundaryDensity.lean)
and the full-space application in [StatementAudit.lean](checks/StatementAudit.lean).

**Effect.** Ordered densities retain their factorials. Full-space weak
identities use a probability convention consistently.

## C3. Prove the original finite graph core by the matrix semigroup

The formalisation proves the original graph-core, invariance and density
statement of Proposition 3.7 through the affine Hermitian semigroup and a
symmetric cutoff argument.

**Lean implementation.** [Proposition3_7.lean](ISDE/Finite/Proposition3_7.lean)
proves that the symmetric smooth compactly supported restrictions are a graph
core and are preserved by the actual generator. It also proves the stated
ordered Doob transition density at positive times and strict positive starts.

**Effect.** The proposition's conclusion is retained with a different proof.

## C4. Correct the real-parameter Hua–Pickrell kernel

For real `s > −1/2`, the point space is the punctured real line. The second
Bessel factor is multiplied by the sign of its argument. The prefactor is
`1/π`, with the same gamma ratio. At `s = 0`, the printed removable diagonal
is `sgn(z)/(2πz²)`, which is negative when `z < 0`; the corrected diagonal
is `1/(πz²)` on both halves. The sign is also consistent with
[Qiu, arXiv:1410.1167v1, (58)](https://arxiv.org/pdf/1410.1167v1#page=35).

**Lean implementation.** See
[HuaPickrellEquilibriumDefinition.lean](ISDE/HuaPickrellEquilibriumDefinition.lean),
[HuaPickrellZeroSineKernel.lean](ISDE/HuaPickrellZeroSineKernel.lean) and
[HuaPickrellExplicitEquilibrium.lean](ISDE/Intertwiners/HuaPickrellExplicitEquilibrium.lean).
The determinantal identity covers arbitrary nonnegative measurable tests
against punctured Lebesgue measure. At zero parameter the reciprocal sine
kernel agrees up to a determinant-preserving sign gauge. The exact `Ω⁰`
lift uses the signed cutoff `≥ k⁻²` and the full squared sum; the absence of
atoms reconciles this closed cutoff with a strict cutoff.

**Effect.** The explicit real-parameter equilibrium uses the corrected kernel.
The semigroup and path-limit statements retain their full complex parameter
range.

## C5. Use the physical scale-four inverse-Bessel equilibrium

Definition 1.5 and Proposition 3.16 use scale eight in print. The physical
finite inverse-Laguerre dynamics instead give

```text
K₄(x,y) = 4/(xy) · Jη(4/x,4/y).
```

At rank one the printed-scale law has inverse-gamma scale two, whereas the
unique physical invariant law has scale one. Both particle coordinates and
γ are dilated by `1/2` from the native scale-eight boundary law. Scaling only
the particle coordinates would not preserve the enhanced equilibrium lift.

**Lean implementation.** See
[Equilibrium.lean](ISDE/Equilibrium.lean),
[EquilibriumNormalizationComparison.lean](ISDE/EquilibriumNormalizationComparison.lean),
[InverseBesselDilation.lean](ISDE/InverseBesselDilation.lean) and
[InverseBesselEquilibrium.lean](ISDE/InverseBesselEquilibrium.lean).

**Effect.** The equilibrium objects in Theorems 1.7 and 1.9 are the corrected
scale-four law and its exact enhanced lift.

## C6. Match Haar rank, spline smoothness and prefixes

In (34), a rank-`N+1` matrix uses Haar measure on `U(N+1)`.
Distinct-knot truncated-power splines have the asserted smoothness away from
knots; their global smoothness is one derivative lower than the prose before
Theorem 2.35 states. The dilation step uses the prefixes of (65), whereas
(73) displays suffixes.

**Lean implementation.** See
[HaarFiniteCorners.lean](ISDE/Intertwiners/HaarFiniteCorners.lean),
[FiniteWindowDensity.lean](ISDE/Approximation/FiniteWindowDensity.lean) and
[DilationLimit.lean](ISDE/Approximation/DilationLimit.lean).

**Effect.** These are dimensional, regularity and proof-formula corrections.

## C7. Distinguish a linked graph pair from compact core approximants

A raw linked compact test can have unbounded support. At rank two, a
nonzero positive test supported in `(1,2)` links from the top row `(R,0)` to
`∫g/R` for every `R > 2`. This invalidates treating that raw linked test as a
compact approximant; it does not disprove Proposition 2.28.

The formalisation first obtains a generator-domain graph pair, then uses
Corollary 2.29's finite graph-core hypothesis to approximate in the core.

**Lean implementation.** See
[SignedOrbitalGenerator.lean](ISDE/Intertwiners/SignedOrbitalGenerator.lean)
and [PositiveGenerator.lean](ISDE/Intertwiners/PositiveGenerator.lean).
The physical finite cores are proved in
[Proposition3_7.lean](ISDE/Finite/Proposition3_7.lean).

**Effect.** The principal applications are proved. The standalone weaker-premise
conclusion of Proposition 2.28 remains outside the formalised scope.

## C8. Use the inverse multiplier and horizon-wise reversal

Both multipliers of the initial matrix in (107)–(108) use the inverse
multiplier at parameter `−ν`. Fixed-horizon time reversal is an equality in
distribution; together with decay of the initial term it gives the required
limit. For a zero start, the finite-time matrix law is the half-Gram integral
at each fixed horizon.

**Lean implementation.** See
[MatrixAffineRepresentation.lean](ISDE/Finite/MatrixAffineRepresentation.lean)
and [MatrixZeroReversal.lean](ISDE/Finite/MatrixZeroReversal.lean).

**Effect.** Propositions 3.12–3.14 use the physical endpoints and normalization.
No pathwise reversal identity across all horizons is asserted.

## C9. Rank normalization in Proposition 4.2

With embeddings (40)–(41) applied to a raw rank-`N` row, the product in
(109)–(110) must have roots encoded by `xⱼ⁽ᴺ⁾/N`. Equivalently, form the
polynomial from the already scaled row. Divide by rank exactly once.

For the raw all-one row, the embedded positive state tends to `(0,1)`.
At `z = 1`, the printed raw product is zero for every positive rank, whereas
the claimed limiting entire function is `e⁻¹`. Thus the raw-row and normalized
readings are mathematically different.

**Lean implementation.** The positive locally uniform convergence theorem is
in [ReverseCharacteristic.lean](ISDE/Characteristic/ReverseCharacteristic.lean).
[LogDerivativeLimit.lean](ISDE/Characteristic/LogDerivativeLimit.lean)
records the raw-row conversion. Both positive and signed normalized
statements are applied in [StatementAudit.lean](checks/StatementAudit.lean).

**Effect.** The formalisation proves both normalized branches with locally
uniform convergence on all of `ℂ`. This leaves the printed raw-row reading
unproved; it is not silently included in the correspondence claim.

## C10. Correct the log factor and separate marginal laws directly

The derivative of the logarithm of the reciprocal omitted-factor square
carries a factor `−1/2`. For Theorem 1.9, unequal path laws alone do not imply
unequal one-time marginals. The formal proof instead uses positive-time
exact mass, uniqueness of the exact lift and weak continuity as `t ↓ 0`.
For a different initial enhanced lift, all sufficiently small positive times
have different projected marginals. Projected attraction follows from
Theorem 1.7 by continuous pushforward.

**Lean implementation.** See
[CanonicalLogDerivative.lean](ISDE/Characteristic/CanonicalLogDerivative.lean),
[EquilibriumReductions.lean](ISDE/EquilibriumReductions.lean) and
[StatementAudit.lean](checks/StatementAudit.lean).

**Effect.** The all-times equilibrium-marginal characterization is proved for
the corrected scale-four equilibrium.

## Scope of these differences

The six principal results are proved with the stated conventions and corrected
equilibria. This does not establish every auxiliary assertion in the paper.
The complete tables in [CORRESPONDENCE.md](CORRESPONDENCE.md) record partial,
missing and open assertions, including the filtration qualification in §4.2
and the normalized scope of Proposition 4.2.
