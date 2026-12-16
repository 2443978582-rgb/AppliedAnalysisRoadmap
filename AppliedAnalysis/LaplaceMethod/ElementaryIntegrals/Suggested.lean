/-
  Target signatures of the subfield `LaplaceMethod/ElementaryIntegrals`.

  This file is **not part of the lake build target** and does not participate in CI.

  Rules:
  - declaration names must match the table in `README.md` of this directory;
  - `sorry` is intentional: the file fixes the interface only;
  - when implementing, move the declarations into the file named in the file column of `README.md`
    (under `AppliedAnalysis/LaplaceMethod/ElementaryIntegrals/` in the code repository) and never let
    this directory enter the build.
-/
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.IntegralEqImproper

noncomputable section

open MeasureTheory
open scoped Asymptotics Topology
namespace AppliedAnalysis.Laplace

/-! ## A4 The elementary exponential integral -/

theorem integral_exp_neg_mul {s R : ℝ} (hs : s ≠ 0) :
    ∫ t in (0 : ℝ)..R, Real.exp (-(s * t)) = (1 - Real.exp (-(s * R))) / s := by sorry

/-! ## A11 The power integral -/

theorem integral_pow_mul_exp (n : ℕ) {s : ℝ} (hs : 0 < s) :
    Tendsto (fun R : ℝ => ∫ t in (0 : ℝ)..R, t ^ n * Real.exp (-(s * t))) atTop
      (𝓝 ((n.factorial : ℝ) / s ^ (n + 1))) := by sorry

/-! ## EI1 The exponential integral `E₁` -/

/-- Exponential integral `E₁ x = ∫_t^∞ e^{-t} / t dt`, as a Lebesgue integral over `Set.Ioi x`. -/
noncomputable def expIntegralE1 (x : ℝ) : ℝ :=
  ∫ t in Set.Ioi x, Real.exp (-t) / t

theorem expIntegralE1_integrableOn {x : ℝ} (hx : 0 < x) :
    IntegrableOn (fun t : ℝ => Real.exp (-t) / t) (Set.Ioi x) volume := by sorry

/-! ## EI2 Asymptotics of `E₁` -/

theorem expIntegralE1_asymptotic :
    (fun x : ℝ => expIntegralE1 x) ~[atTop] (fun x : ℝ => Real.exp (-x) / x) := by sorry

end AppliedAnalysis.Laplace