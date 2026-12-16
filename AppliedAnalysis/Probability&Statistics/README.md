# Area: Probability & Statistics (概率论与数理统计)

- Status: v0 — spec only, no code yet (all three subfields)
- Maintainer: human-only file. AI is read-only and must not modify anything in this directory
- Corresponding code: `AppliedAnalysis/Probability&Statistics/` (to be created on first implementation PR)

Section 6 of the Applied Analysis classification («概率论与数理统计 / Probability & Statistics»):
the measure-theoretic **probability space**, the **limit theorems** that turn independence into
asymptotics, and the **statistical inference** that consumes those limits.

## Subfields

| Subfield | Status | Items | Code directory |
|----------|--------|-------|----------------|
| [ProbabilitySpace](ProbabilitySpace/README.md) | v0 — spec only | 3 | `AppliedAnalysis/Probability&Statistics/ProbabilitySpace/` |
| [LimitTheorems](LimitTheorems/README.md) | v0 — spec only | 3 | `AppliedAnalysis/Probability&Statistics/LimitTheorems/` |
| [StatisticalInference](StatisticalInference/README.md) | v0 — spec only | 4 | `AppliedAnalysis/Probability&Statistics/StatisticalInference/` |

## Reading order

```
ProbabilitySpace  ──▶  LimitTheorems  ──▶  StatisticalInference
```

`ProbabilitySpace` fixes the vocabulary (random variable, distribution function, expectation,
variance); `LimitTheorems` states the law of large numbers, the central limit theorem and the
de Moivre–Laplace binomial approximation on top of that vocabulary; `StatisticalInference` re-uses
both — an estimator is judged by its bias (an expectation) and by its consistency (a limit theorem).

## Shared conventions

| Item | Convention |
|------|------------|
| Namespace | `AppliedAnalysis.Laplace` (flat, shared with the other areas) |
| Sample space | `Ω` with `[MeasurableSpace Ω]`, `μ : Measure Ω` and `[IsProbabilityMeasure μ]` explicit |
| Measurability | every random variable carries an explicit `Measurable X` (or `AEMeasurable X μ`) hypothesis |
| Distribution | the law of `X` is always `Measure.map X μ`; no ad-hoc distribution structure |
| Expectation | `∫ ω, X ω ∂μ`; hypotheses such as `Integrable X μ` / `MemLp X 2 μ` are explicit |
| Variance | `ProbabilityTheory.variance X μ` — never a locally defined variant |
| Convergence | `∀ᵐ ω ∂μ, Tendsto … atTop (𝓝 m)` for a.e. convergence, `cdf`-convergence for convergence in distribution |
| Naming | `isProbabilityMeasure_*`, `cdf_*`, `variance_*`, `*_law_*`, `posterior_*` |

## Hard acceptance criteria for every PR of this area

- [ ] implements only one item of one subfield checklist (or an inseparable group within one file)
- [ ] no `sorry` / `admit` / `native_decide` / `set_option` / `maxHeartbeats`
- [ ] `#print axioms` contains only `propext` `Classical.choice` `Quot.sound`
- [ ] Mathlib and `.lake/` are unmodified
- [ ] the import in the root file `AppliedAnalysis.lean` is updated and `lake build --iofail` passes
- [ ] `../../AppliedAnalysisReview/scripts/source-guard.sh AppliedAnalysis` passes
- [ ] added ≤ 2000 lines, single file ≤ 1000 lines
- [ ] declaration names, parameter order, and conclusions match the subfield `Suggested.lean` exactly
- [ ] the code file lives in `AppliedAnalysis/Probability&Statistics/<Subfield>/`

## References

- Durrett, *Probability: Theory and Examples*, Ch. 1–3
- Billingsley, *Probability and Measure*, Ch. 1–2 and 4–5
- Williams, *Probability with Martingales*, Ch. 1–7
- Lehmann & Casella, *Theory of Point Estimation*, Ch. 1–2
