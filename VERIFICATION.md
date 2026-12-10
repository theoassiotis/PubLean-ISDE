# Verification

The public source inventory, executable token ledger and eight exact theorem
interfaces are in [verification/source.json](verification/source.json),
[verification/lean-sources.json](verification/lean-sources.json) and
[verification/statements.json](verification/statements.json).

Run the lightweight source, dependency, inventory and interface checks with

```sh
scripts/verify.sh --lightweight
```

Run the ordinary build and compiled axiom checks with

```sh
scripts/verify.sh
```

On Linux with working Bubblewrap user and mount namespaces, run the bundled
Lean 4.35.0 Comparator with

```sh
scripts/verify-comparator.sh
scripts/verify-comparator.sh --independent
```

The second command adds the toolchain's Nanoda kernel. Both use the same eight
targets and permitted axioms. The launcher preserves Lake's own sandbox and
supplies a disposable outer runtime mount only on systems without `/run/user`.
It limits CPU affinity and Lean threads to two by default. Each command has a
4,200-second timeout. `LEAN_NUM_THREADS` and `ISDE_CHECK_TIMEOUT_SECONDS` control
those bounds. Scripts record logs under `.lake/release-verification`.

Comparator checks equality of the selected types and the definitions determining
their meaning, the solution axiom closure and kernel acceptance.
`verification/Check.lean` separately queries the transitive axioms.
Only `propext`, `Classical.choice` and `Quot.sound` are permitted.
Intentional proof placeholders occur only in `comparators/Challenge.lean`.
The corresponding solutions use the existing formal proofs.

See [VERIFICATION_REPORT.md](VERIFICATION_REPORT.md) for completed checks and
their scope, and [CORRESPONDENCE.md](CORRESPONDENCE.md) for mathematical coverage.
