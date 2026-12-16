# Subfield: ProbabilitySpace (概率空间)

- Status: v0 — spec only, no code yet
- Maintainer: human-only file. AI is read-only and must not modify anything in this directory
- Parent area: [Probability & Statistics](../README.md)
- Corresponding code: `AppliedAnalysis/Probability&Statistics/ProbabilitySpace/` (to be created on first implementation PR)

---

## 1. Scope

The measure-theoretic vocabulary that the other two subfields consume:

- PS1: a measurable map into `ℝ` pushes a probability measure forward to a probability measure (随机变量)
- PS2: the distribution function `x ↦ μ (-∞, x]` is monotone with limits `0` and `1`, and it determines
  the measure (分布函数)
- PS3: expectation is the Bochner integral and variance is its second centred moment, including the
  identity `Var X = E[X²] - (E X)²` (期望与方差)

**Out of scope**

- product measures and independence (they are hypotheses of `LimitTheorems`, not items here)
- the construction of Lebesgue measure, Carathéodory extension, and the Daniell–Stone route
- characteristic functions, moment generating functions, and complex-valued random variables
- general distribution theory beyond `ℝ` (no `ℝⁿ`-valued random vectors in v0)

---

## 2. Notation and conventions

| Item | Convention |
|------|------------|
| Space | `Ω : Type*` with `[MeasurableSpace Ω]`, `μ : Measure Ω`, `[IsProbabilityMeasure μ]` |
| Random variable | `X : Ω → ℝ` with `Measurable X` as an explicit hypothesis |
| Law | `Measure.map X μ`, never a bespoke structure |
| Distribution function | `μ.cdf` from `ProbabilityTheory.cdf` (argument order: measure first) |
| Expectation | `∫ ω, X ω ∂μ`, with `Integrable X μ` explicit |
| Variance | `ProbabilityTheory.variance X μ`, with `MemLp X 2 μ` explicit |
| Namespace | `AppliedAnalysis.Laplace` |

---

## 3. Available Mathlib foundations

| Capability | Location |
|-----------|----------|
| `Measure.map`, `IsProbabilityMeasure.map`-style pushforward | `Mathlib.MeasureTheory.Measure.Map` |
| `ProbabilityTheory.cdf`, `Measure.eq_of_cdf`, `monotone_cdf` | `Mathlib.Probability.CDF` |
| `ProbabilityTheory.variance`, `evariance`, `variance_congr` | `Mathlib.Probability.Moments.Variance` |
| Bochner integral and its linearity | `Mathlib.MeasureTheory.Integral.Bochner.Basic` |
| `IsProbabilityMeasure`, `Measure.univ` lemmas | `Mathlib.MeasureTheory.Measure.Typeclasses.Probability` |

PS2 is *not* a wrapper: Mathlib proves `monotone_cdf` together with the two limits, but the
"`cdf` determines the measure" direction is stated here for probability measures on `ℝ` only, and the
implementation must derive it from `Measure.eq_of_cdf` plus `IsProbabilityMeasure`.

---

## 4. Delivery checklist

| # | Target | File | Main declarations | Difficulty |
|---|--------|------|------------------|------------|
| PS1 | The law of a random variable is a probability measure | `AppliedAnalysis/Probability&Statistics/ProbabilitySpace/RandomVariable.lean` | `isProbabilityMeasure_map` | L1 |
| PS2 | Distribution function: monotone, limits, determines the law | `AppliedAnalysis/Probability&Statistics/ProbabilitySpace/DistributionFunction.lean` | `cdf_monotone`, `tendsto_cdf_atBot`, `tendsto_cdf_atTop`, `measure_eq_of_cdf` | L2 |
| PS3 | Expectation and variance identities | `AppliedAnalysis/Probability&Statistics/ProbabilitySpace/Moment.lean` | `variance_eq_integral_sub_sq`, `variance_eq_integral_sq_sub_sq`, `variance_nonneg` | L3 |

> Authoritative signatures are in `Suggested.lean`; if the two disagree, `Suggested.lean` wins.

---

## 5. Per-item acceptance details

### PS1 Pushforward
- Premises: `[IsProbabilityMeasure μ]` and `Measurable X`.
- Conclusion: `IsProbabilityMeasure (Measure.map X μ)`.
- Route: `Measure.map_apply` on measurable sets plus `Set.univ` preimage; no `MeasurableSpace` plumbing
  beyond `measurableSet_univ`.
- Do **not** add `X`'s image or a `HasLaw` structure: the law is `Measure.map X μ` by definition.

### PS2 Distribution function
- `cdf_monotone` must not assume more than `[IsFiniteMeasure μ]`.
- `tendsto_cdf_atBot` / `tendsto_cdf_atTop` require `[IsProbabilityMeasure μ]` and conclude
  `𝓝 0` / `𝓝 1` respectively.
- `measure_eq_of_cdf` is stated for two probability measures on `ℝ` with equal `cdf`; the proof is
  `Measure.eq_of_cdf` and must not reprove the `π`-system argument.
- Right-continuity is **not** a separate item: it is part of `cdf`'s definition in Mathlib and may be
  cited, but must appear in the PR description if used.

### PS3 Moments
- `variance_eq_integral_sub_sq` requires `MemLp X 2 μ` and states
  `variance X μ = ∫ ω, (X ω - ∫ ω, X ω ∂μ) ^ 2 ∂μ`.
- `variance_eq_integral_sq_sub_sq` is the same identity in the form
  `variance X μ = ∫ ω, (X ω) ^ 2 ∂μ - (∫ ω, X ω ∂μ) ^ 2`; both directions must be produced by
  rewriting with the definition of `variance`, not by a fresh integral computation.
- `variance_nonneg` needs `MemLp X 2 μ` only; the conclusion is `0 ≤ variance X μ`.
- Do **not** merge PS3 with PS1: the pushforward item must stay reviewable on its own.

---

## 6. References

- Durrett, *Probability: Theory and Examples*, Ch. 1
- Billingsley, *Probability and Measure*, Ch. 1–2
- Williams, *Probability with Martingales*, Ch. 1–4
