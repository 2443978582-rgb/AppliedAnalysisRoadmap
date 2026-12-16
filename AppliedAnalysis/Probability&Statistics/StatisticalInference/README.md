# Subfield: StatisticalInference (统计推断)

- Status: v0 — spec only, no code yet
- Maintainer: human-only file. AI is read-only and must not modify anything in this directory
- Parent area: [Probability & Statistics](../README.md)
- Corresponding code: `AppliedAnalysis/Probability&Statistics/StatisticalInference/` (to be created on first implementation PR)

---

## 1. Scope

The four inference primitives of the classification figure, stated on top of `ProbabilitySpace`:

- SI1: parameter estimation — bias of an estimator and consistency as convergence in measure (参数估计)
- SI2: hypothesis testing — a test is a `[0, 1]`-valued function; its size and power are its integrals
  against the null and the alternative (假设检验)
- SI3: maximum likelihood — the log-likelihood, and existence of a maximiser by compactness
  (最大似然法)
- SI4: Bayesian statistics — the posterior obtained by tilting the prior with the likelihood and
  normalising (贝叶斯统计)

**Out of scope**

- the asymptotic normality of the MLE (it belongs to `LimitTheorems` and is deliberately not an item)
- sufficiency, completeness, the Rao–Blackwell theorem, the Cramér–Rao bound
- the Neyman–Pearson lemma in full generality (only the `[0, 1]`-valued test vocabulary is fixed here)
- conjugate priors and closed-form posterior families
- decision theory beyond the posterior: no Bayes risk minimisation in v0

---

## 2. Notation and conventions

| Item | Convention |
|------|------------|
| Sample space | `Ω` with `[MeasurableSpace Ω]`, `μ : Measure Ω`, `[IsProbabilityMeasure μ]` |
| Estimator | a plain function `T : Ω → ℝ` (or `ℕ → Ω → ℝ` for a sequence of estimators) |
| Expectation | `∫ ω, T ω ∂μ`, with `Integrable T μ` explicit |
| Consistency | `TendstoInMeasure μ T atTop (fun _ => θ)` — not a bespoke predicate |
| Test | `φ : Ω → ℝ` with `IsTest φ` (values in `[0, 1]`), randomized tests allowed |
| Size / power | `∫⁻ ω, ENNReal.ofReal (φ ω) ∂μ` against the null / alternative measure |
| Likelihood | multiplicative on the sample, additive after `Real.log`; `f θ x > 0` is explicit |
| Posterior | `Measure.withDensity` of the prior with the normalised likelihood |
| Namespace | `AppliedAnalysis.Laplace` |

---

## 3. Available Mathlib foundations

| Capability | Location |
|-----------|----------|
| `TendstoInMeasure` and its basic lemmas | `Mathlib.MeasureTheory.Function.ConvergenceInMeasure` |
| `Measure.withDensity`, `lintegral_withDensity_eq_lintegral_mul` | `Mathlib.MeasureTheory.Measure.WithDensity` |
| `IsProbabilityMeasure`, `Measure.univ` | `Mathlib.MeasureTheory.Measure.Typeclasses.Probability` |
| Bochner integral, `Integrable` | `Mathlib.MeasureTheory.Integral.Bochner.Basic` |
| `IsCompact.exists_isMaxOn` for SI3 | `Mathlib.Topology.Order.Compact` |
| `Real.log` monotonicity and product rules | `Mathlib.Analysis.SpecialFunctions.Log.Basic` |

Mathlib has a decision-theoretic layer (`Mathlib.Probability.Decision.BayesEstimator`, with
`bayesRisk`, `IsBayesEstimator`). It is **not** used in v0: SI4 fixes the posterior only, so that the
interface stays independent of the `Kernel`-based API. Citing it in the PR description is welcome, but
the signature must stay the one in `Suggested.lean`.

---

## 4. Delivery checklist

| # | Target | File | Main declarations | Difficulty |
|---|--------|------|------------------|------------|
| SI1 | Bias of an estimator; consistency via convergence in measure | `AppliedAnalysis/Probability&Statistics/StatisticalInference/Estimation.lean` | `bias`, `unbiased_iff`, `consistent_iff_tendstoInMeasure` | L2 |
| SI2 | Randomized tests: size and power | `AppliedAnalysis/Probability&Statistics/StatisticalInference/HypothesisTest.lean` | `IsTest`, `testSize`, `testPower`, `testPower_mono` | L2 |
| SI3 | Log-likelihood and existence of an MLE | `AppliedAnalysis/Probability&Statistics/StatisticalInference/MaximumLikelihood.lean` | `logLikelihood`, `IsMLEOn`, `exists_mle` | L3 |
| SI4 | Posterior by tilting and normalising the prior | `AppliedAnalysis/Probability&Statistics/StatisticalInference/Bayesian.lean` | `posterior`, `isProbabilityMeasure_posterior`, `posterior_apply_univ` | L3 |

> Authoritative signatures are in `Suggested.lean`; if the two disagree, `Suggested.lean` wins.

---

## 5. Per-item acceptance details

### SI1 Estimation
- `bias μ T θ = ∫ ω, T ω ∂μ - θ`; `unbiased_iff` states that the bias vanishes iff the expectation
  equals `θ`, under `Integrable T μ`. Do not drop the integrability hypothesis to "simplify" the
  statement.
- `consistent_iff_tendstoInMeasure` must be the *equivalence* between `TendstoInMeasure μ T atTop
  (fun _ => θ)` and the `ε`-form `∀ ε > 0, Tendsto (fun n => μ {ω | ε ≤ |T n ω - θ|}) atTop (𝓝 0)`.
  Both directions are required; one direction alone is a strictly weaker item.

### SI2 Hypothesis testing
- `IsTest φ` is `∀ ω, 0 ≤ φ ω ∧ φ ω ≤ 1`; measurability is a separate hypothesis and must not be
  folded into `IsTest`.
- `testSize μ φ` and `testPower μ φ` are `ℝ≥0∞`-valued `lintegral`s of `ENNReal.ofReal (φ ω)`; they are
  the same functional applied to two different measures, and the code must expose a single definition
  with `size`/`power` as abbreviations if it wants both names.
- `testPower_mono` is monotonicity of the `lintegral` in the test function; it must not assume
  `IsProbabilityMeasure` (only `Measurable φ` is needed).

### SI3 Maximum likelihood
- `logLikelihood f x θ = Real.log (f θ x)`; the sample-level product is *not* part of the definition —
  if a product form is needed it is the caller's job to combine it.
- `exists_mle` is the compactness statement only: `K` compact and nonempty, `L` continuous on `K`, hence
  `∃ θ ∈ K, ∀ θ' ∈ K, L θ' ≤ L θ`. No differentiability and no uniqueness claim.
- Uniqueness and concavity are **not** part of this item; if they are wanted, they need their own row
  and their own hypothesis list.

### SI4 Bayesian statistics
- `posterior π f x` is `π.withDensity (fun θ => f θ x / ∫⁻ θ', f θ' x ∂π)`: the normalising constant is
  inside the density, so no separate `ℝ`-valued division on measures is needed.
- `isProbabilityMeasure_posterior` requires `0 < ∫⁻ θ, f θ x ∂π` and `∫⁻ θ, f θ x ∂π ≠ ∞`; both are part
  of the statement, because a zero or infinite marginal makes the posterior meaningless.
- `posterior_apply_univ` is the normalisation `posterior π f x Set.univ = 1`.
- Do **not** state Bayes' rule as an equality of densities without the normalising constant: that form
  is not integrable and would silently change the item.

---

## 6. References

- Lehmann & Casella, *Theory of Point Estimation*, Ch. 1–2
- Lehmann & Romano, *Testing Statistical Hypotheses*, Ch. 1–3
- van der Vaart, *Asymptotic Statistics*, Ch. 1–2
- Gelman et al., *Bayesian Data Analysis*, Ch. 1–2
