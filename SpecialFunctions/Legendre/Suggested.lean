/-
Specification file — NOT part of the build.

This file is the authoritative signature list for the subfield `SpecialFunctions/Legendre`.
It is never compiled (`lake build` does not include `AppliedAnalysisRoadmap`) and the `sorry`s below
are intentional. When an item is implemented, its declarations are moved verbatim — same names, same
parameter order, same conclusions — into the code path listed in `README.md` §4:

  LEG1 -> AppliedAnalysis/SpecialFunctions/Legendre/Rodrigues.lean
  LEG2 -> AppliedAnalysis/SpecialFunctions/Legendre/Orthogonality.lean
  LEG3 -> AppliedAnalysis/SpecialFunctions/Legendre/LegendreODE.lean

Do not weaken a statement to make it provable; if an item turns out to be wrong, it is fixed here
first (human-only file), not in the code repository.
-/

import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Algebra.Polynomial.Degree.Lemmas
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.Analysis.Calculus.IteratedDeriv

namespace AppliedAnalysis.Laplace

open Polynomial

/-! ### LEG1 — Rodrigues definition and degree -/

/-- Legendre polynomial of order `n`, in Rodrigues form:
`P_n = (2^n n!)⁻¹ · (d/dx)^n (x² - 1)^n`. -/
noncomputable def legendrePoly (n : ℕ) : ℝ[X] :=
  Polynomial.C ((2 ^ n * n.factorial : ℝ)⁻¹) *
    (Polynomial.derivative^[n]) ((Polynomial.X ^ 2 - 1 : ℝ[X]) ^ n)

/-- The degree of `P_n` is `n`. -/
theorem legendrePoly_natDegree (n : ℕ) : (legendrePoly n).natDegree = n := by
  sorry

/-! ### LEG2 — orthogonality and norm -/

/-- Distinct Legendre polynomials are orthogonal on `(-1, 1)`. -/
theorem legendrePoly_orthogonal {m n : ℕ} (hmn : m ≠ n) :
    ∫ x in (-1 : ℝ)..1, (legendrePoly m).eval x * (legendrePoly n).eval x = 0 := by
  sorry

/-- The squared `L²` norm of `P_n` on `(-1, 1)` is `2 / (2n + 1)`. -/
theorem legendrePoly_norm_sq (n : ℕ) :
    ∫ x in (-1 : ℝ)..1, ((legendrePoly n).eval x) ^ 2 = 2 / (2 * (n : ℝ) + 1) := by
  sorry

/-! ### LEG3 — Legendre's equation -/

/-- `P_n` solves Legendre's equation `(1 - x²) y'' - 2x y' + n(n+1) y = 0`. -/
theorem legendrePoly_ode (n : ℕ) (x : ℝ) :
    (1 - x ^ 2) * iteratedDeriv 2 (fun y : ℝ => (legendrePoly n).eval y) x -
        2 * x * deriv (fun y : ℝ => (legendrePoly n).eval y) x +
      (n : ℝ) * ((n : ℝ) + 1) * (legendrePoly n).eval x = 0 := by
  sorry

end AppliedAnalysis.Laplace