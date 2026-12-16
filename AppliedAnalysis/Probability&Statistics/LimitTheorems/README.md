# Subfield: LimitTheorems (极限定理)

- Status: v0 — spec only, no code yet
- Maintainer: human-only file. AI is read-only and must not modify anything in this directory
- Parent area: [Probability & Statistics](../README.md)
- Corresponding code: `AppliedAnalysis/Probability&Statistics/LimitTheorems/` (to be created on first implementation PR)

---

## 1. Scope

The three classical limits, all stated for an i.i.d. sequence on a fixed probability space:

- LT1: the strong law of large numbers — the empirical mean converges almost surely (大数定律)
- LT2: the central limit theorem — the standardised partial sums converge in distribution to `N (0, 1)`
  (中心极限定理)
- LT3: the de Moivre–Laplace theorem — the standardised binomial law converges to `N (0, 1)`
  (二项分布逼近)

**Out of scope**

- the weak law as a separate item (it follows from LT1 by `TendstoInMeasure`; mentioning that route in
  the PR description is enough)
- triangular arrays, Lindeberg–Feller, Berry–Esseen rates
- local limit theorems and Edgeworth expansions
- the Poisson approximation of the binomial law (different limit, not in the classification figure)

---

## 2. Notation and conventions

| Item | Convention |
|------|------------|
| Sequence | `X : ℕ → Ω → ℝ`, with `hX : ∀ n, Measurable (X n)` explicit |
| Independence | `iIndepFun X μ` — never a pairwise formulation |
| Identical law | `∀ n, IdentDistrib (X n) (X 0) μ μ` |
| Integrability | `Integrable (X 0) μ` for LT1, `MemLp (X 0) 2 μ` for LT2 and LT3 |
| Standardisation | divide by `Real.sqrt ((n : ℝ) * variance (X 0) μ)`, never by a symbolic `σ` |
| Distributional convergence | pointwise convergence of `cdf` (see §5); no new weak-convergence structure |
| Parameter of LT3 | `p : unitInterval`, so that `0 ≤ p ≤ 1` is carried by the type |
| Namespace | `AppliedAnalysis.Laplace` |

---

## 3. Available Mathlib foundations

| Capability | Location |
|-----------|----------|
| `ProbabilityTheory.strong_law_ae`, `strong_law_ae_real` | `Mathlib.Probability.StrongLaw` |
| `iIndepFun`, independence API | `Mathlib.Probability.Independence.Basic` |
| `IdentDistrib` and its congruence lemmas | `Mathlib.Probability.IdentDistrib` |
| `tendstoInDistribution_inv_sqrt_mul_sum` (CLT) | `Mathlib.Probability.CentralLimitTheorem` |
| `ProbabilityTheory.cdf`, `Measure.eq_of_cdf` | `Mathlib.Probability.CDF` |
| `ProbabilityTheory.gaussianReal` | `Mathlib.Probability.Distributions.Gaussian.Real` |
| `ProbabilityTheory.binomial` | `Mathlib.Probability.Distributions.Binomial` |

LT1 and LT2 are **not** new mathematics: Mathlib already proves both, and the deliverable is a
statement in this repository's vocabulary plus a proof that cites the Mathlib theorem. The PR
description must name the Mathlib declaration used. LT3 is the only item that needs real work, and it
must be derived from LT2 applied to `X n = indicator of the n-th Bernoulli trial`, not reproved from
scratch.

---

## 4. Delivery checklist

| # | Target | File | Main declarations | Difficulty |
|---|--------|------|------------------|------------|
| LT1 | Strong law of large numbers for i.i.d. integrable reals | `AppliedAnalysis/Probability&Statistics/LimitTheorems/StrongLaw.lean` | `strong_law_iid` | L3 |
| LT2 | Central limit theorem for i.i.d. square-integrable reals | `AppliedAnalysis/Probability&Statistics/LimitTheorems/CentralLimit.lean` | `central_limit_iid` | L3 |
| LT3 | de Moivre–Laplace: standardised binomial tends to `N (0, 1)` | `AppliedAnalysis/Probability&Statistics/LimitTheorems/BinomialApproximation.lean` | `binomial_cdf_tendsto_gaussian` | L4 |

> Authoritative signatures are in `Suggested.lean`; if the two disagree, `Suggested.lean` wins.

---

## 5. Per-item acceptance details

### LT1 Strong law
- Conclusion: `∀ᵐ ω ∂μ, Tendsto (fun n => (∑ i ∈ range n, X i ω) / n) atTop (𝓝 (∫ ω, X 0 ω ∂μ))`.
- The limit is written as the integral of `X 0`, **not** as an extra parameter `m`: the statement must
  not presuppose that the mean is known.
- Note `n = 0` divides by zero; the resulting junk value is irrelevant because the filter is `atTop`,
  and the proof must not try to repair it.
- Route: `ProbabilityTheory.strong_law_ae_real` after transporting `IdentDistrib` along the sequence.

### LT2 Central limit theorem
- Conclusion: for every `x : ℝ`, the `cdf` at `x` of the law of
  `(∑ i ∈ range n, X i - n * ∫ ω, X 0 ω ∂μ) / Real.sqrt (n * variance (X 0) μ)` tends to
  `(gaussianReal 0 1).cdf x`.
- `0 < variance (X 0) μ` is a hypothesis, not a conclusion: without it the standardisation is
  degenerate and the statement is false.
- Distributional convergence is spelled out as pointwise `cdf` convergence; introducing a new
  `TendstoInDistribution` predicate for this repository is **not** allowed, because then LT2 and LT3
  would no longer be comparable statements.

### LT3 de Moivre–Laplace
- Conclusion: for `p : unitInterval` with `p ≠ 0` and `p ≠ 1`, and for every `x : ℝ`, the `cdf` at `x` of
  the law of `(k - n * p) / Real.sqrt (n * p * (1 - p))` under `binomial n p` tends to
  `(gaussianReal 0 1).cdf x`.
- The hypotheses `p ≠ 0` and `p ≠ 1` are part of the statement (the variance vanishes otherwise); they
  may not be dropped in favour of `0 < p * (1 - p)` unless `Suggested.lean` is changed first.
- Route: LT2 with `X n = {ω | …}`-indicator of a Bernoulli trial whose law is `binomial 1 p`; the
  identification `binomial n p = law of ∑ i ∈ range n, X i` must be proved, not assumed.

---

## 6. References

- Durrett, *Probability: Theory and Examples*, Ch. 2–3
- Billingsley, *Probability and Measure*, Ch. 4–5
- Williams, *Probability with Martingales*, Ch. 6–7
- Feller, *An Introduction to Probability Theory and Its Applications*, Vol. II, Ch. VIII
