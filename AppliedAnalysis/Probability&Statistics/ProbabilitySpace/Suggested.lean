/-
  Target signatures of the subfield `Probability&Statistics/ProbabilitySpace`.

  This file is **not part of the lake build target** and does not participate in CI.

  Rules:
  - declaration names must match the table in `README.md` of this directory;
  - `sorry` is intentional: the file fixes the interface only;
  - when implementing, move the declarations into the file named in the file column of `README.md`
    (under `AppliedAnalysis/Probability&Statistics/ProbabilitySpace/` in the code repository) and
    never let this directory enter the build.
-/
import Mathlib.MeasureTheory.Measure.Map
import Mathlib.MeasureTheory.Measure.Typeclasses.Probability
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Probability.CDF
import Mathlib.Probability.Moments.Variance

noncomputable section

open MeasureTheory Filter
open scoped Topology ENNReal

namespace AppliedAnalysis.Laplace

/-! ## PS1 The law of a random variable is a probability measure -/

theorem isProbabilityMeasure_map {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω)
    [IsProbabilityMeasure μ] {X : Ω → ℝ} (hX : Measurable X) :
    IsProbabilityMeasure (Measure.map X μ) := by sorry

/-! ## PS2 Distribution function -/

theorem cdf_monotone (μ : Measure ℝ) [IsFiniteMeasure μ] :
    Monotone fun x : ℝ => μ.cdf x := by sorry

theorem tendsto_cdf_atBot (μ : Measure ℝ) [IsProbabilityMeasure μ] :
    Tendsto (fun x : ℝ => μ.cdf x) atBot (𝓝 0) := by sorry

theorem tendsto_cdf_atTop (μ : Measure ℝ) [IsProbabilityMeasure μ] :
    Tendsto (fun x : ℝ => μ.cdf x) atTop (𝓝 1) := by sorry

theorem measure_eq_of_cdf {μ ν : Measure ℝ} [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]
    (h : ∀ x : ℝ, μ.cdf x = ν.cdf x) : μ = ν := by sorry

/-! ## PS3 Expectation and variance -/

theorem variance_eq_integral_sub_sq {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω)
    [IsProbabilityMeasure μ] {X : Ω → ℝ} (hX : MemLp X 2 μ) :
    variance X μ = ∫ ω, (X ω - ∫ ω, X ω ∂μ) ^ 2 ∂μ := by sorry

theorem variance_eq_integral_sq_sub_sq {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω)
    [IsProbabilityMeasure μ] {X : Ω → ℝ} (hX : MemLp X 2 μ) :
    variance X μ = (∫ ω, (X ω) ^ 2 ∂μ) - (∫ ω, X ω ∂μ) ^ 2 := by sorry

theorem variance_nonneg {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ]
    {X : Ω → ℝ} (hX : MemLp X 2 μ) : 0 ≤ variance X μ := by sorry

end AppliedAnalysis.Laplace
