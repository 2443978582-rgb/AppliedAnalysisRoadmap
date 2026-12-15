/-
Specification file — NOT part of the build.

This file is the authoritative signature list for the subfield `SpecialFunctions/Hypergeometric`.
It is never compiled (`lake build` does not include `AppliedAnalysisRoadmap`) and the `sorry`s below
are intentional. When an item is implemented, its declarations are moved verbatim — same names, same
parameter order, same conclusions — into the code path listed in `README.md` §4:

  HGF1 -> AppliedAnalysis/SpecialFunctions/Hypergeometric/RealSeries.lean
  HGF2 -> AppliedAnalysis/SpecialFunctions/Hypergeometric/EulerIntegral.lean
  HGF3 -> AppliedAnalysis/SpecialFunctions/Hypergeometric/GaussSummation.lean

`ordinaryHypergeometric` itself is Mathlib's (top-level name, no namespace) and is NOT redefined here.
The name `real_ordinaryHypergeometric_eq_tsum` is chosen to avoid clashing with Mathlib's
`ordinaryHypergeometric_eq_tsum`.

Do not weaken a statement to make it provable; if an item turns out to be wrong, it is fixed here
first (human-only file), not in the code repository.
-/

import Mathlib.Analysis.SpecialFunctions.OrdinaryHypergeometric
import Mathlib.Analysis.SpecialFunctions.Pochhammer
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic

namespace AppliedAnalysis.Laplace

open scoped Topology

/-! ### HGF1 — real power-series form -/

/-- On the real line and inside the disc of convergence, Mathlib's `₂F₁` is the usual power series. -/
theorem real_ordinaryHypergeometric_eq_tsum (a b c x : ℝ) (hx : |x| < 1) :
    ordinaryHypergeometric (𝔸 := ℝ) a b c x =
      ∑' n : ℕ,
        ((n.factorial : ℝ)⁻¹ * (ascPochhammer ℝ n).eval a * (ascPochhammer ℝ n).eval b *
          ((ascPochhammer ℝ n).eval c)⁻¹) * x ^ n := by
  sorry

/-! ### HGF2 — Euler integral representation -/

/-- Euler's integral representation of `₂F₁` on `(0, 1)`. -/
theorem ordinaryHypergeometric_euler_integral (a b c x : ℝ)
    (hb : 0 < b) (hcb : 0 < c - b) (hx : |x| < 1) :
    ordinaryHypergeometric (𝔸 := ℝ) a b c x =
      Real.Gamma c / (Real.Gamma b * Real.Gamma (c - b)) *
        ∫ t in (0 : ℝ)..1, t ^ (b - 1) * (1 - t) ^ (c - b - 1) * (1 - x * t) ^ (-a) := by
  sorry

/-! ### HGF3 — Gauss summation at `x = 1` -/

/-- Gauss's summation theorem. -/
theorem ordinaryHypergeometric_gauss (a b c : ℝ)
    (ha : 0 < a) (hb : 0 < b) (hcab : 0 < c - a - b) :
    ordinaryHypergeometric (𝔸 := ℝ) a b c 1 =
      Real.Gamma c * Real.Gamma (c - a - b) /
        (Real.Gamma (c - a) * Real.Gamma (c - b)) := by
  sorry

end AppliedAnalysis.Laplace