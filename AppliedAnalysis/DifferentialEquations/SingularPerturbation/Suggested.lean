/-
  Target signatures of the subfield `DifferentialEquations/SingularPerturbation`.

  This file is **not part of the lake build target** and does not participate in CI.

  Rules:
  - declaration names must match the table in `README.md` of this directory;
  - `sorry` is intentional: the file fixes the interface only;
  - when implementing, move the declarations into the file named in the file column of `README.md`
    (under `AppliedAnalysis/DifferentialEquations/SingularPerturbation/` in the code repository) and
    never let this directory enter the build.
-/
import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Topology.Algebra.Order.Field

noncomputable section

open Filter
open scoped Topology
namespace AppliedAnalysis.Laplace

/-! ## SP1 The explicit solution of the model problem -/

/-- Explicit solution of `ε y'' + y' = 1` on `(0,1)` with `y 0 = y 1 = 0`. -/
noncomputable def singularPerturbationSolution (eps : ℝ) (t : ℝ) : ℝ :=
  t - (1 - Real.exp (-(t / eps))) / (1 - Real.exp (-(1 / eps)))

theorem singularPerturbationSolution_solves {eps : ℝ} (heps : 0 < eps) :
    (∀ t ∈ Set.Ioo (0 : ℝ) 1,
        eps * iteratedDeriv 2 (singularPerturbationSolution eps) t
          + deriv (singularPerturbationSolution eps) t = 1) ∧
      singularPerturbationSolution eps 0 = 0 ∧
      singularPerturbationSolution eps 1 = 0 := by sorry

/-! ## SP2 Outer limit away from the layer -/

theorem singularPerturbationSolution_outer {δ : ℝ} (hδ : 0 < δ) :
    ∀ᶠ eps in 𝓝[>] (0 : ℝ), ∀ t ∈ Set.Icc δ 1,
      |singularPerturbationSolution eps t - (t - 1)| ≤ 2 * Real.exp (-(δ / eps)) := by sorry

/-! ## SP3 Inner limit in the stretched variable -/

theorem singularPerturbationSolution_inner {s : ℝ} (hs : 0 ≤ s) :
    Tendsto (fun eps : ℝ => singularPerturbationSolution eps (eps * s)) (𝓝[>] (0 : ℝ))
      (𝓝 (Real.exp (-s) - 1)) := by sorry

end AppliedAnalysis.Laplace