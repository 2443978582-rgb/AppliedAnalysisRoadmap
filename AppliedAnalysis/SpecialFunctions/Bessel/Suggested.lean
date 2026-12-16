/-
Specification file — NOT part of the build.

This file is the authoritative signature list for the subfield `SpecialFunctions/Bessel`.
It is never compiled (`lake build` does not include `AppliedAnalysisRoadmap`) and the `sorry`s below
are intentional. When an item is implemented, its declarations are moved verbatim — same names, same
parameter order, same conclusions — into the code path listed in `README.md` §4:

  BES1 -> AppliedAnalysis/SpecialFunctions/Bessel/BesselJ.lean
  BES2 -> AppliedAnalysis/SpecialFunctions/Bessel/BesselODE.lean
  BES3 -> AppliedAnalysis/SpecialFunctions/Bessel/BesselAsymptotic.lean

Do not weaken a statement to make it provable; if an item turns out to be wrong, it is fixed here
first (human-only file), not in the code repository.
-/

import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.Calculus.IteratedDeriv
import Mathlib.Analysis.Asymptotics.Asymptotics
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Algebra.InfiniteSum.Basic

namespace AppliedAnalysis.Laplace

open scoped Topology
open Filter Asymptotics

/-! ### BES1 — series definition and convergence -/

/-- Integer-order Bessel function of the first kind:
`J_n(x) = ∑_k (-1)^k / (k! (k+n)!) (x/2)^(2k+n)`. -/
noncomputable def besselJ (n : ℕ) (x : ℝ) : ℝ :=
  ∑' k : ℕ, ((-1 : ℝ) ^ k / ((k.factorial : ℝ) * ((k + n).factorial : ℝ))) *
    (x / 2) ^ (2 * k + n)

/-- The defining series of `besselJ n` converges for every real `x`. -/
theorem besselJ_summable (n : ℕ) (x : ℝ) :
    Summable (fun k : ℕ =>
      ((-1 : ℝ) ^ k / ((k.factorial : ℝ) * ((k + n).factorial : ℝ))) *
        (x / 2) ^ (2 * k + n)) := by
  sorry

/-! ### BES2 — Bessel's equation -/

/-- `J_n` solves Bessel's equation of order `n` on `(0, ∞)`. -/
theorem besselJ_ode (n : ℕ) {x : ℝ} (hx : 0 < x) :
    x ^ 2 * iteratedDeriv 2 (besselJ n) x + x * deriv (besselJ n) x +
      (x ^ 2 - (n : ℝ) ^ 2) * besselJ n x = 0 := by
  sorry

/-! ### BES3 — large-argument asymptotics of `J_0` -/

/-- `J_0(x) ~ √(2/(πx)) · cos(x - π/4)` as `x → +∞`. -/
theorem besselJ_zero_asymptotic :
    (fun x : ℝ => besselJ 0 x) ~[atTop]
      (fun x : ℝ => Real.sqrt (2 / (Real.pi * x)) * Real.cos (x - Real.pi / 4)) := by
  sorry

end AppliedAnalysis.Laplace