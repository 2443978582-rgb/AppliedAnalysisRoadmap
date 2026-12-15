/-
  Target signatures of the subfield `AsymptoticExpansions/TaylorRemainder`.

  This file is **not part of the lake build target** and does not participate in CI.

  Rules:
  - declaration names must match the table in `README.md` of this directory;
  - `sorry` is intentional: the file fixes the interface only;
  - when implementing, move the declarations into the file named in the file column of `README.md`
    (under `AppliedAnalysis/AsymptoticExpansions/TaylorRemainder/` in the code repository) and never
    let this directory enter the build.
-/
import Mathlib.Analysis.Calculus.Taylor
import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas
import Mathlib.Analysis.Asymptotics.AsymptoticEquivalent
import Mathlib.MeasureTheory.Integral.IntervalIntegral.IntegrationByParts

noncomputable section

open MeasureTheory
open scoped Asymptotics Topology
namespace AppliedAnalysis.Laplace

/-! ## TR1 Taylor's theorem with Lagrange remainder -/

theorem taylor_remainder_lagrange {f : ℝ → ℝ} {n : ℕ} {x₀ x : ℝ} (hx : x₀ < x)
    (hf : ContDiff ℝ (n + 1) f) :
    ∃ ξ ∈ Set.Ioo x₀ x,
      f x = (∑ k in Finset.range (n + 1),
          iteratedDeriv k f x₀ * (x - x₀) ^ k / (k.factorial : ℝ))
        + iteratedDeriv (n + 1) f ξ * (x - x₀) ^ (n + 1) / ((n + 1).factorial : ℝ) := by sorry

/-! ## B4 Relative error of the leading term at a boundary point -/

theorem laplace_leading_boundary_remainder {f g : ℝ → ℝ} {s : ℝ}
    (hf : ContDiff ℝ 2 f)
    (hmin : ∀ t ∈ Set.Ioc s (s + 1), f s < f t)
    (hf' : 0 < deriv f s)
    (hg : 0 < g s) (hg' : ContDiff ℝ 1 g) :
    (fun lam : ℝ =>
      (∫ t in s..(s + 1), g t * Real.exp (-(lam * f t)))
        / (g s * Real.exp (-(lam * f s)) / (lam * deriv f s)) - 1)
      =O[atTop] (fun lam : ℝ => 1 / lam) := by sorry

/-! ## B5 Second-term asymptotics of the boundary-point Laplace integral -/

theorem laplace_leading_boundary_second_order {f g : ℝ → ℝ} {s : ℝ}
    (hf : ContDiff ℝ 3 f)
    (hmin : ∀ t ∈ Set.Ioc s (s + 1), f s < f t)
    (hf' : 0 < deriv f s)
    (hg : 0 < g s) (hg' : ContDiff ℝ 2 g) :
    (fun lam : ℝ =>
      (∫ t in s..(s + 1), g t * Real.exp (-(lam * f t)))
        / (Real.exp (-(lam * f s)) *
            (g s / deriv f s / lam +
              (deriv g s * deriv f s - g s * iteratedDeriv 2 f s)
                / (deriv f s) ^ 3 / lam ^ 2))
        - 1)
    =O[atTop] (fun lam : ℝ => 1 / lam ^ 2) := by sorry

end AppliedAnalysis.Laplace