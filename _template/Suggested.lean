/-
  This file is the target signature spec for one area. It is **not** part of any lake build and
  must never enter CI.

  Rules:
  - declaration names match the table in `README.md` of the same directory;
  - `sorry` is deliberate: this file only fixes interfaces, it provides no proofs;
  - when implementing, move the declaration to `AppliedAnalysis/<Area>/*.lean` — do not let this
    directory enter the build.
-/
import Mathlib

noncomputable section

open MeasureTheory
open scoped Asymptotics Topology

namespace AppliedAnalysis.<Area>

/-! ## A1 <title> -/

theorem example_item : True := by sorry

end AppliedAnalysis.<Area>
