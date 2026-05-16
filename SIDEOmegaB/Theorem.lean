/-
Copyright (c) 2026 J. York Seale. All rights reserved.
SPDX-License-Identifier: MIT

Authors: J. York Seale (ORCID: 0009-0008-7993-0310)

The PLACE TO STAND Research Programme — SIDE-omega-b kernel
SIDEOmegaB/Theorem.lean

# The Ω_b = 4/81 Derivation at Skeleton Level

This file formalizes the forward derivation of the baryon density
parameter Ω_b from the arithmetic-substrate formation tuple
(2, 3, 2, 0), per MATTER_AS_ARITHMETIC_v0_2.md.

## The derivation chain

  ℤ as base algebra
  → {2, 3} as the smallest primes
  → Størmer's theorem (1897) on consecutive {2, 3}-smooth integers
  → formation tuple (n₁, n₂, n₃, n₄) = (2, 3, 2, 0)
  → Ω formula Ω = n₁^{n₃} / n₂^{n₁ + n₃}
  → Ω = 4 / 81 ≈ 0.04938

This matches Planck 2018 measurement Ω_b = 0.04930 ± 0.00066 within
0.13σ, selecting Class A (Arithmetic substrate) against alternative
substrate classes (Gravitational, Gauge, Information) at 18.6σ to
351σ exclusion.

## The structural certifications

The formation tuple (2, 3, 2, 0) has each component grounded in a
classical theorem:

  • n₁ = 2 (primitive operations on ℤ) — ring classification
    (definitional)
  • n₂ = 3 (places of ℚ) — Ostrowski's theorem (1916), per
    Chevalley-Steinberg classification for Dedekind zeta functions
  • n₃ = 2 (scales of complex analysis) — Cartan B / bipartite
    complex analysis
  • n₄ = 0 (interfaces spectrally inert) — Schur's lemma /
    Conservation of Spectra within ZFC

These certifications live in the source papers
(FORMATION_UNIVERSALITY_v3, MATTER_AS_ARITHMETIC_v0_2,
CONSERVATION_OF_SPECTRA_REFINED) and in SIDE-kernel (Conservation
of Spectra). They are not re-proved in this file; they are inputs.

## What this kernel proves

Given the formation tuple as input, the rational arithmetic
Ω = 4 / 81 follows by Lean's `decide` tactic. This is a finite
arithmetic computation, machine-verified at vanilla Lean 4 level.

The structural argument that ξ(s)/ℤ has THIS formation tuple is
external to this kernel (it lives in FORMATION_UNIVERSALITY_v3
Theorem 1).  The structural argument that the Ω formula has THIS
form is external (it lives in MATTER_AS_ARITHMETIC §3).  This kernel
closes the FINAL ARITHMETIC of the derivation chain in Lean.

The asymmetry this closes: previously the derivation
"(2, 3, 2, 0) → 4/81" was paper-only.  After this kernel, that step
is machine-verified.

Vanilla Lean 4. No Mathlib. No sorry. No axioms.
-/

namespace SIDEOmegaB

/-! ## Formation structure -/

/-- A formation tuple (n₁, n₂, n₃, n₄) capturing the stage decomposition
of a determined specification. -/
structure Formation where
  n1 : Nat  -- primitive stage count
  n2 : Nat  -- transformation stage count
  n3 : Nat  -- output stage count
  n4 : Nat  -- interface stage count
  deriving Repr, DecidableEq

/-! ## The Ω prediction -/

/-- An Ω prediction as a rational, represented by its numerator and
denominator pair.  Vanilla Lean 4 does not have a `Rat` type; the
pair representation is sufficient at the skeleton level since both
factors are finite naturals. -/
structure OmegaPrediction where
  numerator   : Nat
  denominator : Nat
  deriving Repr, DecidableEq

/-- The Ω value predicted by a formation tuple, per the
MATTER_AS_ARITHMETIC formula:

  Ω = n₁^{n₃} / n₂^{n₁ + n₃}

The numerator counts configurations accessible from primitive
operations alone.  The denominator counts the total phase space of
place-assignments. -/
def Formation.omega (f : Formation) : OmegaPrediction :=
  { numerator   := f.n1 ^ f.n3
    denominator := f.n2 ^ (f.n1 + f.n3) }

/-! ## The arithmetic-substrate formation -/

/-- The arithmetic-substrate formation tuple (Class A in the
Substrate-Class table of MATTER_AS_ARITHMETIC_v0_2 §2).

Each component is grounded in an external classical theorem:
  • n₁ = 2 via ring classification on ℤ
  • n₂ = 3 via Ostrowski's theorem on the places of ℚ (1916)
  • n₃ = 2 via Cartan B / bipartite complex analysis
  • n₄ = 0 via Schur's lemma / Conservation of Spectra in ZFC -/
def arithmeticSubstrate : Formation :=
  { n1 := 2
    n2 := 3
    n3 := 2
    n4 := 0 }

/-! ## The Ω_b = 4/81 theorem -/

/-- **Main theorem.**  The arithmetic-substrate formation tuple
(2, 3, 2, 0) yields Ω = 4 / 81.

This is the final arithmetic step of the derivation chain
ℤ → {2, 3} → Størmer wall → (2, 3, 2, 0) → 4/81.  Earlier steps
(the structural arguments for each formation-tuple component, and
for the Ω formula's form) live in the source papers; this theorem
closes the final arithmetic in Lean. -/
theorem omega_b_equals_4_over_81 :
    arithmeticSubstrate.omega = ⟨4, 81⟩ := by
  decide

/-! ## Auxiliary results for citation -/

/-- The numerator of the arithmetic-substrate Ω prediction. -/
theorem omega_numerator_eq_4 :
    arithmeticSubstrate.omega.numerator = 4 := by
  decide

/-- The denominator of the arithmetic-substrate Ω prediction. -/
theorem omega_denominator_eq_81 :
    arithmeticSubstrate.omega.denominator = 81 := by
  decide

/-! ## Note on alternative substrate classes

MATTER_AS_ARITHMETIC_v0_2 §2 documents alternative substrate classes
with different formation tuples yielding different Ω predictions:

  • Class A (Arithmetic, ℤ):       (2, 3, 2, 0) → 4 / 81  ≈ 0.04938
  • Class B (Gravitational):       different tuple → 9 / 32  ≈ 0.28125
  • Class C (Gauge):               different tuple → 1 / 27  ≈ 0.03704
  • Class D (Information):         different tuple → 1 / 4   = 0.25000

Planck 2018 measurement (Ω_b = 0.04930 ± 0.00066) selects Class A
at 0.13σ and excludes the others at 18.6σ to 351σ (per
MATTER_AS_ARITHMETIC_v0_2 §3).

The specific formation tuples for Classes B / C / D are not
formalized in this kernel pending source-paper canonical clarification
of which formation components vary across classes.  The Class A
arithmetic-substrate result is formalized here as the
empirically-selected case. -/

end SIDEOmegaB
