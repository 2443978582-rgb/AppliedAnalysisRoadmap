/-
  Target signatures of the subfield `Probability&Statistics/StatisticalInference`.

  This file is **not part of the lake build target** and does not participate in CI.

  Rules:
  - declaration names must match the table in `README.md` of this directory;
  - `sorry` is intentional: the file fixes the interface only;
  - when implementing, move the declarations into the file named in the file column of `README.md`
    (under `AppliedAnalysis/Probability&Statistics/StatisticalInference/` in the code repository) and
    never let this directory enter the build.
-/
import Mathlib.MeasureTheory.Function.ConvergenceInMeasure
import Mathlib.MeasureTheory.Measure.WithDensity
import Mathlib.MeasureTheory.Measure.Typeclasses.Probability
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Topology.Order.Compact

noncomputable section

open MeasureTheory Filter
open scoped Topology ENNReal

namespace AppliedAnalysis.Laplace

/-! ## SI1 Parameter estimation: bias and consistency -/

/-- The bias of the estimator `T` for the parameter `θ` under the sample law `μ`. -/
def bias {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) (T : Ω → ℝ) (θ : ℝ) : ℝ :=
  (∫ ω, T ω ∂μ) - θ

theorem unbiased_iff {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) {T : Ω → ℝ} {θ : ℝ}
    (hT : Integrable T μ) : bias μ T θ = 0 ↔ ∫ ω, T ω ∂μ = θ := by sorry

theorem consistent_iff_tendstoInMeasure {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω)
    (T : ℕ → Ω → ℝ) (θ : ℝ) :
    TendstoInMeasure μ T atTop (fun _ => θ) ↔
      ∀ ε : ℝ, 0 < ε → Tendsto (fun n : ℕ => μ {ω | ε ≤ |T n ω - θ|}) atTop (𝓝 0) := by sorry

/-! ## SI2 Hypothesis testing: size and power -/

/-- A randomized test: a `[0, 1]`-valued rejection probability. -/
def IsTest {Ω : Type*} (φ : Ω → ℝ) : Prop := ∀ ω, 0 ≤ φ ω ∧ φ ω ≤ 1

/-- The size of a test: its rejection probability under the null hypothesis. -/
def testSize {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) (φ : Ω → ℝ) : ℝ≥0∞ :=
  ∫⁻ ω, ENNReal.ofReal (φ ω) ∂μ

/-- The power of a test: its rejection probability under the alternative. -/
def testPower {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) (φ : Ω → ℝ) : ℝ≥0∞ :=
  ∫⁻ ω, ENNReal.ofReal (φ ω) ∂μ

theorem testPower_mono {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) {φ ψ : Ω → ℝ}
    (h : ∀ ω, φ ω ≤ ψ ω) : testPower μ φ ≤ testPower μ ψ := by sorry

/-! ## SI3 Maximum likelihood -/

/-- The log-likelihood of the parameter `θ` at the observation `x`. -/
def logLikelihood {Θ 𝓧 : Type*} (f : Θ → 𝓧 → ℝ) (x : 𝓧) (θ : Θ) : ℝ :=
  Real.log (f θ x)

/-- `θ` maximises the criterion `L` on the constraint set `K`. -/
def IsMLEOn {Θ : Type*} (L : Θ → ℝ) (K : Set Θ) (θ : Θ) : Prop :=
  θ ∈ K ∧ ∀ θ' ∈ K, L θ' ≤ L θ

theorem exists_mle {Θ : Type*} [TopologicalSpace Θ] (L : Θ → ℝ) {K : Set Θ}
    (hK : IsCompact K) (hne : K.Nonempty) (hL : ContinuousOn L K) :
    ∃ θ ∈ K, IsMLEOn L K θ := by sorry

/-! ## SI4 Bayesian statistics: the posterior -/

/-- The posterior obtained by tilting the prior `π` with the likelihood `f (·) x` and normalising. -/
def posterior {Θ 𝓧 : Type*} [MeasurableSpace Θ] (π : Measure Θ) (f : Θ → 𝓧 → ℝ≥0∞)
    (x : 𝓧) : Measure Θ :=
  π.withDensity fun θ => f θ x / ∫⁻ θ', f θ' x ∂π

theorem isProbabilityMeasure_posterior {Θ 𝓧 : Type*} [MeasurableSpace Θ] (π : Measure Θ)
    [IsProbabilityMeasure π] {f : Θ → 𝓧 → ℝ≥0∞} (x : 𝓧)
    (hZ : 0 < ∫⁻ θ, f θ x ∂π) (hZt : ∫⁻ θ, f θ x ∂π ≠ ∞) :
    IsProbabilityMeasure (posterior π f x) := by sorry

theorem posterior_apply_univ {Θ 𝓧 : Type*} [MeasurableSpace Θ] (π : Measure Θ)
    [IsProbabilityMeasure π] {f : Θ → 𝓧 → ℝ≥0∞} (x : 𝓧)
    (hZ : 0 < ∫⁻ θ, f θ x ∂π) (hZt : ∫⁻ θ, f θ x ∂π ≠ ∞) :
    posterior π f x Set.univ = 1 := by sorry

end AppliedAnalysis.Laplace
