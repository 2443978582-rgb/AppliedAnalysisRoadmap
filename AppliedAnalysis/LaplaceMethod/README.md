# Area: Laplace Method

- Status: v6 — 14 of 15 items implemented; all three subfields have code, only `EI2` remains spec only
- Maintainer: human-only file. AI is read-only and must not modify anything in this directory
- Corresponding code: `AppliedAnalysis/LaplaceMethod/` in the `MathWorld-Code` repository

This area is the first branch of the Applied Analysis classification. It holds everything that is
obtained by **Laplace-type asymptotics of exponential integrals**, from the elementary integrals up
to the large-deviation (exponential-rate) estimates.

## Subfields

Each directory below *is* a subfield: the directory name is the subfield name, and inside it the
material is organized by theorem group (the file column of the subfield checklist names the file).

| Subfield | Status | Items | Code directory |
|----------|--------|-------|----------------|
| [ElementaryIntegrals](ElementaryIntegrals/README.md) | v3 — A4, A11, EI1 implemented; EI2 spec only | 4 | `AppliedAnalysis/LaplaceMethod/ElementaryIntegrals/` |
| [LaplaceAsymptotics](LaplaceAsymptotics/README.md) | v4 — implemented | 8 | `AppliedAnalysis/LaplaceMethod/LaplaceAsymptotics/` |
| [LargeDeviations](LargeDeviations/README.md) | v1 — LD1–LD3 implemented | 3 | `AppliedAnalysis/LaplaceMethod/LargeDeviations/` |

## Reading order

```
ElementaryIntegrals  ──▶  LaplaceAsymptotics  ──▶  LargeDeviations
```

The arrow is a *dependency* direction: a later subfield may cite the earlier one, never the reverse.
Imports in the code repository must follow the same direction.

## Shared conventions

| Item | Convention |
|------|------------|
| Namespace | `MathWorld.Laplace` (flat; the directory tree carries no namespace structure) |
| Truncated integral | always `∫ t in (0 : ℝ)..R, Real.exp (-(s * t)) * f t`, never a Lebesgue integral over all of `ℝ` |
| Improper integral | only as `Tendsto (fun R => …) atTop (𝓝 L)` or as an explicit integral over `Set.Ioi a` |
| Asymptotic equivalence | `~[atTop]` (`Asymptotics.IsEquivalent`), never faked with `IsBigO` |
| Asymptotic order | `=O[atTop] (fun x => x ^ (-n : ℤ))` or `=O[atTop] (fun x => 1 / x ^ n)`; the two sides of an `IsBigO` must be shown explicitly |
| Naming | `laplaceTrunc_*`, `integral_*`, `watson_*`, `laplace_leading_*`, `expIntegralE1_*`, `rateFunction_*` |

Hard requirement inherited by every subfield: each `~[atTop]` conclusion is obtained by **explicit
two-sided squeezing**; citing an unformalized textbook asymptotic expansion is not a proof.

## Hard acceptance criteria for every PR of this area

- [ ] implements only one item of one subfield checklist (or an inseparable group within one file)
- [ ] no `sorry` / `admit` / `native_decide` / `set_option` / `maxHeartbeats`
- [ ] `#print axioms` contains only `propext` `Classical.choice` `Quot.sound`
- [ ] Mathlib and `.lake/` are unmodified
- [ ] the import in the root file `MathWorld.lean` is updated and `lake build --iofail` passes
- [ ] `../../MathWorldReview/scripts/source-guard.sh MathWorld` passes
- [ ] added ≤ 2000 lines, single file ≤ 1000 lines
- [ ] declaration names, parameter order, and conclusions match the subfield `Suggested.lean` exactly
- [ ] the code file lives in the subfield directory named in the checklist (`AppliedAnalysis/LaplaceMethod/<Subfield>/`)

## References

- Bender & Orszag, *Advanced Mathematical Methods for Scientists and Engineers*, Ch. 6
- de Bruijn, *Asymptotic Methods in Analysis*, Ch. 4
- Dembo & Zeitouni, *Large Deviations Techniques and Applications*, Ch. 2–3
- DLMF §2.3, §6.12 (exponential integral), §7 (Laplace method)