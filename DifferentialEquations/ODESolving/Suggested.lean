/-
  Target signatures of the subfield `DifferentialEquations/ODESolving`.

  This file is **not part of the lake build target** and does not participate in CI.

  Rules:
  - declaration names must match the table in `README.md` of this directory;
  - `sorry` is intentional: the file fixes the interface only;
  - when implementing, move the declarations into the file named in the file column of `README.md`
    (under `AppliedAnalysis/DifferentialEquations/ODESolving/` in the code repository) and never let
    this directory enter the build.
-/
import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Order.Interval.Set.OrdConnected

noncomputable section

open MeasureTheory
namespace AppliedAnalysis.Laplace

/-! ## ODE1 Uniqueness for the linear first-order IVP -/

theorem linear_ode_unique {a b : ℝ → ℝ} {I : Set ℝ} {t₀ y₀ : ℝ}
    (hI : IsOpen I) (hIconn : I.OrdConnected) (ht₀ : t₀ ∈ I)
    (ha : ContinuousOn a I) (hb : ContinuousOn b I)
    {y z : ℝ → ℝ}
    (hy : ∀ t ∈ I, HasDerivAt y (a t * y t + b t) t) (hy₀ : y t₀ = y₀)
    (hz : ∀ t ∈ I, HasDerivAt z (a t * z t + b t) t) (hz₀ : z t₀ = y₀) :
    ∀ t ∈ I, y t = z t := by sorry

/-! ## ODE2 Explicit integrating-factor solution -/

theorem linear_ode_solution {a b : ℝ → ℝ} {I : Set ℝ} {t₀ y₀ : ℝ}
    (hI : IsOpen I) (ht₀ : t₀ ∈ I) (ha : ContinuousOn a I) (hb : ContinuousOn b I) :
    let y : ℝ → ℝ := fun t =>
      Real.exp (∫ s in t₀..t, a s) *
        (y₀ + ∫ s in t₀..t, Real.exp (-(∫ u in t₀..s, a u)) * b s)
    (∀ t ∈ I, HasDerivAt y (a t * y t + b t) t) ∧ y t₀ = y₀ := by sorry

/-! ## ODE3 Independence of two exponentials -/

theorem exp_independent {r₁ r₂ c₁ c₂ : ℝ} (hr : r₁ ≠ r₂)
    (h : ∀ t : ℝ, c₁ * Real.exp (r₁ * t) + c₂ * Real.exp (r₂ * t) = 0) :
    c₁ = 0 ∧ c₂ = 0 := by sorry

end AppliedAnalysis.Laplace