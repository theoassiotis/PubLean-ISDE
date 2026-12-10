# ISDE with logarithmic interaction and characteristic polynomials

A Lean formalisation of Theorems 1.3, 1.4, 1.7, 1.9, 5.1 and 5.3 of
[ISDE with logarithmic interaction and characteristic polynomials,
arXiv:2408.00717v2](https://arxiv.org/abs/2408.00717v2).

The formalisation constructs positive infinite particle dynamics from their
finite matrix systems, proves the logarithmically interacting ISDE for strict
summable starts, and identifies its equilibrium. It also constructs the signed
Hua–Pickrell boundary dynamics and their finite-to-infinite path limits.

| Paper result | Main conclusion | Parameter range |
|---|---|---|
| Theorem 1.3 | Unique Feller scaling-limit semigroup, continuous strong Markov paths and squared-distance coupling | Every real `η` |
| Theorem 1.4 | Positive ISDE, distinct γ-lift path laws, and continuous mass iff the lift is exact, with exact mass implying projected Markov dynamics | Every real `η`; strict positive summable particle start |
| Theorem 1.7 | Attraction from every enhanced initial probability to the unique inverse-Bessel equilibrium | `η > −1` |
| Theorem 1.9 | Equilibrium particle marginals at every time precisely for the exact enhanced equilibrium lift | `η > −1` |
| Theorem 5.1 | Hua–Pickrell intertwinings and unique Feller boundary semigroup with continuous paths | Every complex `s`; invariant probability for `Re s > −1/2` |
| Theorem 5.3 | Signed path convergence, cubic-distance coupling and equilibrium attraction | Every complex `s`; attraction for `Re s > −1/2` |

The inverse-Bessel equilibrium uses the scale-four kernel
`K₄(x,y) = 4/(xy) · Jη(4/x,4/y)`. The explicit real-parameter Hua–Pickrell
kernel has the sign and normalization corrections described in
[CORRECTIONS.md](CORRECTIONS.md). Characteristic-polynomial convergence in
Proposition 4.2 uses rank-normalized finite rows; the printed raw-row reading
requires a separate mathematical qualification.

## Main declarations

- `ISDE.theorem1_3` constructs the positive scaling limit.
- `ISDE.theorem1_4` gives the ISDE and γ-lift conclusions.
- `ISDE.theorem1_7` and `ISDE.theorem1_9` give the scale-four equilibrium results.
- `ISDE.theorem5_1` and `ISDE.theorem5_3` give the signed Hua–Pickrell results.
- `ISDE.Finite.finiteSystemExists` and `ISDE.besselEquilibriumExists` construct the finite-system and equilibrium objects.

[CORRESPONDENCE.md](CORRESPONDENCE.md) gives the precise mathematical scope
and the complete section-by-section paper-to-Lean mapping.
[CORRECTIONS.md](CORRECTIONS.md) records printed issues, proof changes and
mathematical qualifications. The positive theorem specifications are in
`ISDE/Statements.lean`; the signed specifications are in
`ISDE/Intertwiners/HuaPickrellBoundaryPaths.lean`. The exported declarations
prove them.

## Build

Install [Lean using elan](https://github.com/leanprover/elan).
The toolchain is selected by `lean-toolchain` and the dependencies are fixed
by `lake-manifest.json`.

```sh
lake exe cache get
lake build
```

The default target is the mathematical library `ISDE`.
[DEPENDENCIES.md](DEPENDENCIES.md) describes the exact dependency arrangement.

## Verify

For the lightweight statement-signature and source checks:

```sh
bash scripts/verify.sh --lightweight
```

For the full verification and comparator checks:

```sh
bash scripts/verify.sh
bash scripts/verify-comparator.sh --independent
```

The comparator covers the six principal theorems and the two object-existence
statements. `comparators/Challenge.lean` contains eight intentional proof
placeholders and is outside the default library build. The matching solutions
in `comparators/Solution.lean` supply proofs. The configurations are
`comparators/comparator.json` and `comparators/nanoda.json`.
The comparator alone can be run with `bash scripts/verify-comparator.sh`.
[VERIFICATION.md](VERIFICATION.md) describes the checks and their requirements.
An isolated Cloud checkout passed the default library build, the `Solution`
build, and all eight exact-type/axiom checks on 10 December 2026. The project and
required companion sources compiled freshly using pinned public dependency
caches. The [verification report](VERIFICATION_REPORT.md) records these results
and the preserved historical Comparator and kernel evidence.

## Licence

This project is licensed under the [Apache License 2.0](LICENSE).
Included third-party source retains its applicable licences and notices;
see [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

[Citation](CITATION.cff) · [Mathematical references](REFERENCES.md) · [Third-party notices](THIRD_PARTY_NOTICES.md)
