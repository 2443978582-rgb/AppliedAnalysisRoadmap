/-
  Target signatures of the subfield `DifferentialEquations/BoundaryLayer`.

  This file is **not part of the lake build target** and does not participate in CI.

  Rules:
  - declaration names must match the table in `README.md` of this directory;
  - `sorry` is intentional: the file fixes the interface only;
  - when implementing, move the declarations into the file named in the file column of `README.md`
    (under `AppliedAnalysis/DifferentialEquations/BoundaryLayer/` in the code repository) and never
    let this directory enter the build;
  - `singularPerturbationSolution` is **owned** by `SingularPerturbation`. It is repeated here only to
    keep these signatures self-contained: the implementation must import it, not redefine it.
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

/-- Model-problem solution; owned by `DifferentialEquations/SingularPerturbation`. -/
noncomputable def singularPerturbationSolution (eps : ℝ) (t : ℝ) : ℝ :=
  t - (1 - Real.exp (-(t / eps))) / (1 - Real.exp (-(1 / eps)))

/-! ## BL1 Pointwise layer bound -/

theorem singularPerturbationSolution_layer_bound {eps : ℝ} (heps : 0 < eps) :
    ∀ t ∈ Set.Icc (0 : ℝ) 1,
      |singularPerturbationSolution eps t - (t - 1)|
        ≤ Real.exp (-(t / eps)) / (1 - Real.exp (-(1 / eps))) := by sorry

/-! ## BL2 Derivative blow-up at the layer -/

theorem singularPerturbationSolution_deriv_zero_tendsto :
    Tendsto (fun eps : ℝ => deriv (singularPerturbationSolution eps) 0) (𝓝[>] (0 : ℝ)) atBot := by
  sorry

/-! ## BL3 Composite (matched) expansion error -/

theorem singularPerturbationSolution_composite {eps : ℝ} (heps : 0 < eps) :
    ∀ t ∈ Set.Icc (0 : ℝ) 1,
      |singularPerturbationSolution eps t - (t - 1 + Real.exp (-(t / eps)))|
        ≤ Real.exp (-(1 / eps)) / (1 - Real.exp (-(1 / eps))) := by sorry

end AppliedAnalysis.Laplace