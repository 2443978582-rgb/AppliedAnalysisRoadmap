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

/-- Rate function `I a = sup_θ (θ a - log ∫ e^{θ x} dμ)`. -/
noncomputable def rateFunction (μ : Measure ℝ) (a : ℝ) : ℝ :=
  ⨆ θ : ℝ, (θ * a - Real.log (laplaceFunctional μ θ))

theorem rateFunction_nonneg (μ : Measure ℝ) [IsProbabilityMeasure μ] (a : ℝ) :
    0 ≤ rateFunction μ a := by sorry

theorem rateFunction_convex (μ : Measure ℝ) [IsFiniteMeasure μ]
    (hint : ∀ θ : ℝ, Integrable (fun x : ℝ => Real.exp (θ * x)) μ) :
    ConvexOn ℝ Set.univ (fun a : ℝ => rateFunction μ a) := by sorry

end AppliedAnalysis.Laplace