/-
  Target signatures of the subfield `AsymptoticExpansions/StirlingFormula`.

  This file is **not part of the lake build target** and does not participate in CI.

  Rules:
  - declaration names must match the table in `README.md` of this directory;
  - `sorry` is intentional: the file fixes the interface only;
  - when implementing, move the declarations into the file named in the file column of `README.md`
    (under `AppliedAnalysis/AsymptoticExpansions/StirlingFormula/` in the code repository) and never
    let this directory enter the build.
-/
import Mathlib.Analysis.SpecialFunctions.Stirling
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.Asymptotics.AsymptoticEquivalent

noncomputable section

open scoped Asymptotics Topology
namespace AppliedAnalysis.Laplace

/-! ## A9 Stirling's formula -/

theorem stirling_equivalent :
    (fun n : ℕ => (n.factorial : ℝ)) ~[atTop]
      (fun n : ℕ => Real.sqrt (2 * Real.pi * n) * (n / Real.exp 1) ^ n) := by sorry

/-! ## A10 Asymptotics of the log factorial -/

theorem log_factorial_asymptotic :
    (fun n : ℕ => Real.log (n.factorial : ℝ) - (n * Real.log n - n))
      =O[atTop] (fun n : ℕ => Real.log n) := by sorry

end AppliedAnalysis.Laplace