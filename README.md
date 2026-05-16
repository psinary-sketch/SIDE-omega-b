# SIDE-omega-b

**The PLACE TO STAND Research Programme — Ω_b Derivation Kernel**

J. York Seale (ORCID: 0009-0008-7993-0310)

## Purpose

This kernel formalizes the **final arithmetic step** of the Ω_b
derivation chain in vanilla Lean 4 with no Mathlib dependency, no
`sorry`, and no axioms.

The derivation chain:

```
  ℤ as base algebra
  → {2, 3} as the smallest primes
  → Størmer's theorem (1897) on consecutive {2, 3}-smooth integers
  → formation tuple (n₁, n₂, n₃, n₄) = (2, 3, 2, 0)
  → Ω formula Ω = n₁^{n₃} / n₂^{n₁ + n₃}
  → Ω = 4 / 81 ≈ 0.04938
```

Empirical confirmation: Planck 2018 measures Ω_b = 0.04930 ± 0.00066,
selecting the arithmetic-substrate class at 0.13σ and excluding
alternative substrate classes (Gravitational, Gauge, Information) at
18.6σ to 351σ.

Canonical Lean citation: `SIDEOmegaB.omega_b_equals_4_over_81`.

## Federation discipline

This kernel sits alongside the other PLACE TO STAND kernels:

- `SIDE-kernel`      — RH proof core (Day 1 deposit, public)
- `SIDE-trivium`     — Trivium-specific machinery
- `SIDE-effects`     — framework consequences
- `SIDE-interfaces`  — interface boundaries
- `SIDE-meta`        — parametric SIDESystem template, MechanismClass
                       (CATALOGOS canonical), κ predicate (v0.3)
- `SIDE-bijection`   — corpus-level Identity-Formation Bijection (v0.1)
- **`SIDE-omega-b`** — *this kernel*: Ω_b = 4/81 forward derivation

Each kernel is independently auditable, pins its own toolchain
(`lean-toolchain` here pinned to `leanprover/lean4:v4.29.0-rc8`),
and has its own git history.  Cross-kernel content is vendored with
attribution, not imported via Lake dependencies.

## What this kernel proves

`omega_b_equals_4_over_81`: given the arithmetic-substrate formation
tuple `(2, 3, 2, 0)`, the Ω formula yields the rational `4 / 81`.

Proof: by `decide` (finite arithmetic).

The numerator and denominator are also proved separately for citation:

- `omega_numerator_eq_4`
- `omega_denominator_eq_81`

## What this kernel does NOT prove

This kernel does NOT re-prove the **structural certifications**
grounding the formation tuple.  Those live in the source papers and
the existing kernel federation:

- n₁ = 2 — ring classification on ℤ (definitional, classical)
- n₂ = 3 — Ostrowski's theorem on places of ℚ (1916, classical)
- n₃ = 2 — Cartan B / bipartite complex analysis (1876/1951)
- n₄ = 0 — Schur's lemma / Conservation of Spectra (in ZFC,
  formalized in SIDE-kernel)

Nor does this kernel re-derive the **Ω formula** itself.  That
structural argument is in MATTER_AS_ARITHMETIC_v0_2 §3
(configuration-space accessibility argument).

What this kernel does is close the **final arithmetic step** of the
derivation chain in machine-verified form.  Previously,
"(2, 3, 2, 0) → 4/81" was paper-only.  After this kernel, it is
machine-verified.

## Alternative substrate classes (not formalized here)

MATTER_AS_ARITHMETIC_v0_2 §2 documents alternative substrate classes:

- Class A (Arithmetic, ℤ): formation (2, 3, 2, 0), Ω = 4 / 81
- Class B (Gravitational):  Ω = 9 / 32
- Class C (Gauge):          Ω = 1 / 27
- Class D (Information):    Ω = 1 / 4

Class A is formalized here.  The specific formation tuples for
Classes B / C / D are not formalized in this kernel pending
source-paper canonical clarification of which formation components
vary across classes.

## Build

```
lake build
```

No external dependencies; no Mathlib clone needed.  Compiles on the
pinned toolchain.

## License

MIT.  The Ω_b derivation structure is an empirical prediction from
the SIDE methodology applied to cosmology; no patent claims are
encoded in this kernel.
