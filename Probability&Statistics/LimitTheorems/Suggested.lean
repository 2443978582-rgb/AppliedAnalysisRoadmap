/-
  Target signatures of the subfield `Probability&Statistics/LimitTheorems`.

  This file is **not part of the lake build target** and does not participate in CI.

  Rules:
  - declaration names must match the table in `README.md` of this directory;
  - `sorry` is intentional: the file fixes the interface only;
  - when implementing, move the declarations into the file named in the file column of `README.md`
    (under `AppliedAnalysis/Probability&Statistics/LimitTheorems/` in the code repository) and never
    let this directory enter the build.
-/
import Mathlib.Probability.StrongLaw
import Mathlib.Probability.Independence.Basic
import Mathlib.Probability.IdentDistrib
import Mathlib.Probability.CentralLimitTheorem
import Mathlib.Probability.CDF
import Mathlib.Probability.Distributions.Gaussian.Real
import Mathlib.Probability.Distributions.Binomial

noncomputable section

open MeasureTheory Filter
open scoped Topology ENNReal unitInterval

namespace AppliedAnalysis.Laplace

/-! ## LT1 Strong law of large numbers -/

theorem strong_law_iid {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ]
    (X : ℕ → Ω → ℝ) (hX : ∀ n, Measurable (X n))
    (hindep : iIndepFun X μ) (hident : ∀ n, IdentDistrib (X n) (X 0) μ μ)
    (hint : Integrable (X 0) μ) :
    ∀ᵐ ω ∂μ, Tendsto (fun n : ℕ => (∑ i ∈ Finset.range n, X i ω) / (n : ℝ)) atTop
      (𝓝 (∫ ω, X 0 ω ∂μ)) := by sorry

/-! ## LT2 Central limit theorem -/

theorem central_limit_iid {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ]
    (X : ℕ → Ω → ℝ) (hX : ∀ n, Measurable (X n))
    (hindep : iIndepFun X μ) (hident : ∀ n, IdentDistrib (X n) (X 0) μ μ)
    (hL2 : MemLp (X 0) 2 μ) (hvar : 0 < variance (X 0) μ) :
    ∀ x : ℝ, Tendsto (fun n : ℕ =>
      (Measure.map (fun ω => ((∑ i ∈ Finset.range n, X i ω) - (n : ℝ) * ∫ ω, X 0 ω ∂μ)
        / Real.sqrt ((n : ℝ) * variance (X 0) μ)) μ).cdf x) atTop
      (𝓝 ((gaussianReal 0 1).cdf x)) := by sorry

/-! ## LT3 de Moivre--Laplace: binomial approximation -/

theorem binomial_cdf_tendsto_gaussian (p : unitInterval) (hp0 : p ≠ 0) (hp1 : p ≠ 1) :
    ∀ x : ℝ, Tendsto (fun n : ℕ =>
      ((binomial n p).map (fun k : ℕ => ((k : ℝ) - (n : ℝ) * ((p : ℝ)))
        / Real.sqrt ((n : ℝ) * (p : ℝ) * (1 - (p : ℝ))))).cdf x) atTop
      (𝓝 ((gaussianReal 0 1).cdf x)) := by sorry

end AppliedAnalysis.Laplace
