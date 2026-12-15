/-
  Target signatures of the subfield `AsymptoticExpansions/GammaAsymptotics`.

  This file is **not part of the lake build target** and does not participate in CI.

  Rules:
  - declaration names must match the table in `README.md` of this directory;
  - `sorry` is intentional: the file fixes the interface only;
  - when implementing, move the declarations into the file named in the file column of `README.md`
    (under `AppliedAnalysis/AsymptoticExpansions/GammaAsymptotics/` in the code repository) and never
    let this directory enter the build.
-/
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.Gamma.BohrMollerup
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Analysis.Asymptotics.AsymptoticEquivalent

noncomputable section

open scoped Asymptotics Topology
namespace AppliedAnalysis.Laplace

/-! ## GA1 Stirling's formula for the Gamma function -/

theorem gamma_stirling_equivalent :
    (fun x : ℝ => Real.Gamma x) ~[atTop]
      (fun x : ℝ => Real.sqrt (2 * Real.pi / x) * (x / Real.exp 1) ^ x) := by sorry

/-! ## GA2 Logarithmic form with `O(1/x)` error -/

theorem log_gamma_asymptotic :
    (fun x : ℝ =>
      Real.log (Real.Gamma x) -
        ((x - 1 / 2) * Real.log x - x + Real.log (Real.sqrt (2 * Real.pi))))
      =O[atTop] (fun x : ℝ => 1 / x) := by sorry

/-! ## GA3 Ratio asymptotics -/

theorem gamma_ratio_asymptotic (a b : ℝ) :
    (fun x : ℝ => Real.Gamma (x + a) / Real.Gamma (x + b))
      ~[atTop] (fun x : ℝ => x ^ (a - b)) := by sorry

end AppliedAnalysis.Laplace