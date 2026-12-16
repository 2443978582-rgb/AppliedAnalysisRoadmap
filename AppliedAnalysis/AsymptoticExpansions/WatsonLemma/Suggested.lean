/-
  Target signatures of the subfield `AsymptoticExpansions/WatsonLemma`.

  This file is **not part of the lake build target** and does not participate in CI.

  Rules:
  - declaration names must match the table in `README.md` of this directory;
  - `sorry` is intentional: the file fixes the interface only;
  - when implementing, move the declarations into the file named in the file column of `README.md`
    (under `AppliedAnalysis/AsymptoticExpansions/WatsonLemma/` in the code repository) and never let
    this directory enter the build.
-/
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.Asymptotics.AsymptoticEquivalent
import Mathlib.Analysis.Asymptotics.Lemmas
import Mathlib.Topology.Algebra.Order.Field

noncomputable section

open MeasureTheory
open scoped Asymptotics Topology
namespace AppliedAnalysis.Laplace

/-! ## A5 Watson's lemma (first order) -/

theorem watson_first_order {g : ℝ → ℝ} {a K : ℝ}
    (ha : a ≠ 0)
    (hgmeas : AEStronglyMeasurable g (volume.restrict (Set.Ioi (0 : ℝ))))
    (hg : (fun t : ℝ => g t - a) =O[𝓝[>] (0 : ℝ)] (fun t : ℝ => t))
    (hglobal : ∀ t : ℝ, 0 ≤ t → ‖g t - a‖ ≤ K * t) :
    (fun lam : ℝ => ∫ t in Set.Ioi (0 : ℝ), Real.exp (-(lam * t)) * g t)
      ~[atTop] (fun lam : ℝ => a / lam) := by sorry

/-! ## B3 Watson's lemma (second order) -/

theorem watson_second_order {g : ℝ → ℝ} {a b K : ℝ}
    (ha : a ≠ 0)
    (hgmeas : AEStronglyMeasurable g (volume.restrict (Set.Ioi (0 : ℝ))))
    (hlocal : (fun t : ℝ => g t - (a + b * t)) =O[𝓝[>] (0 : ℝ)] (fun t : ℝ => t ^ 2))
    (hglobal : ∀ t : ℝ, 0 ≤ t → ‖g t - (a + b * t)‖ ≤ K * t ^ 2) :
    (fun lam : ℝ => ∫ t in Set.Ioi (0 : ℝ), Real.exp (-(lam * t)) * g t)
      ~[atTop] (fun lam : ℝ => a / lam + b / lam ^ 2) := by sorry

end AppliedAnalysis.Laplace