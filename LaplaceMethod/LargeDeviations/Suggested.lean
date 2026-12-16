/-
  Target signatures of the subfield `LaplaceMethod/LargeDeviations`.

  This file is **not part of the lake build target** and does not participate in CI.

  Rules:
  - declaration names must match the table in `README.md` of this directory;
  - `sorry` is intentional: the file fixes the interface only;
  - when implementing, move the declarations into the file named in the file column of `README.md`
    (under `AppliedAnalysis/LaplaceMethod/LargeDeviations/` in the code repository) and never let
    this directory enter the build.
-/
import Mathlib.MeasureTheory.Integral.Lebesgue
import Mathlib.Analysis.Convex.SpecificFunctions.Basic

noncomputable section

open MeasureTheory
open scoped ENNReal
namespace AppliedAnalysis.Laplace

/-! ## LD1 Laplace functional and its logarithmic convexity -/

/-- Laplace functional (moment generating function) `θ ↦ ∫ e^{θ x} dμ`. -/
noncomputable def laplaceFunctional (μ : Measure ℝ) (θ : ℝ) : ℝ :=
  ∫ x, Real.exp (θ * x) ∂μ

theorem laplaceFunctional_pos (μ : Measure ℝ) [IsFiniteMeasure μ] [NeZero μ] {θ : ℝ}
    (hint : Integrable (fun x : ℝ => Real.exp (θ * x)) μ) :
    0 < laplaceFunctional μ θ := by sorry

theorem laplaceFunctional_log_convex (μ : Measure ℝ) [IsFiniteMeasure μ]
    (hint : ∀ θ : ℝ, Integrable (fun x : ℝ => Real.exp (θ * x)) μ) :
    ConvexOn ℝ Set.univ (fun θ : ℝ => Real.log (laplaceFunctional μ θ)) := by sorry

/-! ## LD2 Chernoff / Cramér upper bound -/

theorem chernoff_bound (μ : Measure ℝ) [IsFiniteMeasure μ] {a θ : ℝ} (hθ : 0 < θ)
    (hint : Integrable (fun x : ℝ => Real.exp (θ * x)) μ) :
    μ (Set.Ici a) ≤ ENNReal.ofReal (Real.exp (-(θ * a)) * laplaceFunctional μ θ) := by sorry

/-! ## LD3 Rate function -/

/-- Rate function `I a = sup_θ (θ a - log ∫ e^{θ x} dμ)`, valued in `[0, +∞]`.

The extended nonnegative codomain is part of the statement, not a convenience: for `a` outside the
support of `μ` the supremum is `+∞`, and a real-valued `sSup` of an unbounded set returns the junk
value `0`, which makes `rateFunction_convex` false. Counterexample: `μ = volume.restrict (Icc 0 1)`
gives `I 1 = 0`, `I (1/2) = 0` (Jensen) and `I (1/5) ≥ 0.259 > 0`, violating convexity at
`(1/5) • (-1) + (4/5) • (1/2) = 1/5`. -/
noncomputable def rateFunction (μ : Measure ℝ) (a : ℝ) : ℝ≥0∞ :=
  ⨆ θ : ℝ, ENNReal.ofReal (θ * a - Real.log (laplaceFunctional μ θ))

theorem rateFunction_nonneg (μ : Measure ℝ) [IsProbabilityMeasure μ] (a : ℝ) :
    0 ≤ rateFunction μ a := by sorry

/-- Convexity of the rate function, in the `ℝ≥0∞`-valued form of `ConvexOn ℝ Set.univ`.

`ℝ≥0∞` is not a module over `ℝ` (negative scalars), so `ConvexOn ℝ Set.univ (rateFunction μ)` does
not typecheck; the subadditivity inequality below is the standard replacement, with the convex weight
`t` entering as the scalar `ENNReal.ofReal t`. -/
theorem rateFunction_convex (μ : Measure ℝ) [IsFiniteMeasure μ]
    (hint : ∀ θ : ℝ, Integrable (fun x : ℝ => Real.exp (θ * x)) μ) {a b t : ℝ}
    (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    rateFunction μ (t * a + (1 - t) * b) ≤
      ENNReal.ofReal t * rateFunction μ a + ENNReal.ofReal (1 - t) * rateFunction μ b := by sorry

end AppliedAnalysis.Laplace