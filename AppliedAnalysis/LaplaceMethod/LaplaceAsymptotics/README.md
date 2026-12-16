# Subfield: LaplaceAsymptotics (拉普拉斯渐近)

- Status: v4 — A1–A3, A6–A8, B1, B2 implemented (8/8)
- Maintainer: human-only file. AI is read-only and must not modify anything in this directory
- Parent area: [Laplace Method](../README.md)
- Corresponding code: `AppliedAnalysis/LaplaceMethod/LaplaceAsymptotics/` in `AppliedAnalysis-Code`

---

## 1. Scope

The Laplace transform itself and the **leading-order Laplace method**:

- definition of the truncated Laplace transform, linearity, positivity, monotonicity, uniform bound
- convergence of the improper transform, continuity in the parameter
- leading-order asymptotics at an interior minimum and at a boundary minimum
- the Gaussian half-line integral `∫₀^∞ e^{-λ t²} ~ √(π/λ)/2`

**Out of scope**

- second-order terms at a boundary point (they belong to `AsymptoticExpansions/TaylorRemainder`)
- Watson's lemma, Stirling's formula (see `AsymptoticExpansions/`)
- stationary phase, Airy-type uniform asymptotics, multidimensional Laplace method,
  saddle-point/steepest descent in the complex plane
- numerical algorithms and plots

---

## 2. Notation and conventions

```
laplaceTrunc f s R = ∫₀^R e^{-s t} · f t dt        (truncated, always a proper integral)
```

| Item | Convention |
|------|------------|
| Truncated integral | always `∫ t in (0 : ℝ)..R, Real.exp (-(s * t)) * f t` |
| Improper integral | only as `Tendsto (fun R => laplaceTrunc f s R) atTop (𝓝 L)` |
| Asymptotic equivalence | `~[atTop]`, never faked with `IsBigO` |
| Naming | `laplaceTrunc_*`, `laplace_leading_*`, `norm_laplaceTrunc_le` |
| Private helpers | allowed, must not enter the public API; a helper shared by two files is duplicated as `private` rather than exported |

---

## 3. Available Mathlib foundations

| Capability | Location |
|------|------|
| Interval integrals and FTC | `Mathlib.Analysis.SpecialFunctions.Integrals.Basic`, `MeasureTheory.Integral.IntervalIntegral.*` |
| `exp` monotonicity, derivative, positivity | `Real.exp_pos`, `Real.exp_le_exp`, `Real.hasDerivAt_exp` |
| Gaussian integral | `Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral` |
| Asymptotic notation | `Asymptotics.IsEquivalent`, `IsBigO`, `~[atTop]` |
| Taylor/iterated derivatives | `Mathlib.Analysis.Calculus.Taylor`, `...IteratedDeriv.Lemmas` |

---

## 4. Delivery checklist

| # | Target | File | Main declarations | Difficulty |
|---|--------|------|------------------|------------|
| A1 | Definition and basic values | `AppliedAnalysis/LaplaceMethod/LaplaceAsymptotics/Definition.lean` | `laplaceTrunc` `laplaceTrunc_zero` `laplaceTrunc_one` | L1 |
| A2 | Linearity and monotonicity | `AppliedAnalysis/LaplaceMethod/LaplaceAsymptotics/Linearity.lean` | `laplaceTrunc_add` `laplaceTrunc_nonneg` `laplaceTrunc_mono` | L1 |
| A3 | Uniform bound | `AppliedAnalysis/LaplaceMethod/LaplaceAsymptotics/Bound.lean` | `norm_laplaceTrunc_le` | L2 |
| A6 | Interior minimum, leading term | `AppliedAnalysis/LaplaceMethod/LaplaceAsymptotics/Interior.lean` | `laplace_leading_interior` | L3 |
| A7 | Boundary minimum, leading term | `AppliedAnalysis/LaplaceMethod/LaplaceAsymptotics/Boundary.lean` | `laplace_leading_boundary` | L3 |
| A8 | Gaussian integral asymptotics | `AppliedAnalysis/LaplaceMethod/LaplaceAsymptotics/HalfLine.lean` | `integral_exp_neg_mul_sq` | L2 |
| B1 | Convergence of the improper transform | `AppliedAnalysis/LaplaceMethod/LaplaceAsymptotics/Convergence.lean` | `laplaceTrunc_tendsto_integral` | L2 |
| B2 | Continuity in the parameter | `AppliedAnalysis/LaplaceMethod/LaplaceAsymptotics/Continuity.lean` | `laplaceTrunc_continuousOn` | L2 |

> Authoritative signatures are in `Suggested.lean`; if the two disagree, `Suggested.lean` wins.

---

## 5. Per-item acceptance details

### A1 Definition and basic values
- `laplaceTrunc f s 0 = 0` goes through `∫_0^0 = 0`.
- `laplaceTrunc_one`: for `f ≡ 1` it degenerates to `∫₀^R e^{-st} dt`; do not cite A4 early (keep the
  dependency order).

### A2 Linearity and monotonicity
- `laplaceTrunc_add` must take the two `IntervalIntegrable` hypotheses explicitly (premises of the
  interval-integral addition lemma).
- `laplaceTrunc_nonneg`: with `0 ≤ f` and `0 ≤ R` the integrand is pointwise nonnegative; use
  `intervalIntegral.integral_nonneg`.
- `laplaceTrunc_mono`: monotone when `f ≤ g` pointwise and both are integrable; do not first prove a
  version for `f - g` and then detour.

### A3 Uniform bound
- Shape: `‖laplaceTrunc f s R‖ ≤ M * (1 - Real.exp (-(s * R))) / s`, with `s > 0` and `‖f‖ ≤ M`.
- Must use `norm_integral_le_of_norm_le_const` (or the same family) plus a separate upper bound for
  `∫₀^R e^{-st}`.

### A6 Interior minimum
- Premises: `ContDiff ℝ 2 f`; `s` the unique strict minimum on `[s-1, s+1]`; `deriv f s = 0`;
  `0 < iteratedDeriv 2 f s`; `0 < g s`; `g` continuous on the integration interval.
- Conclusion: `∫_{s-1}^{s+1} g·e^{-λf} ~ g s · e^{-λ f s} · √(2π / (λ f''(s)))`.
- The proof must separate a quadratic neighbourhood from a tail with a positive exponential gap; a
  textbook Laplace-method result may not be cited.

### A7 Boundary minimum
- Premises: `ContDiff ℝ 1 f`; `s` the unique strict minimum on `[s, s+1]`; `0 < deriv f s`; `0 < g s`;
  `g` continuous on the integration interval.
- Conclusion: `∫_s^{s+1} g·e^{-λf} ~ g s · e^{-λ f s} / (λ · deriv f s)`.
- The helper converting `λ ∫_s^{s+δ} e^{-λ f}` into the endpoint value is private in `Boundary.lean`;
  it must not be exported and must not be imported by other subfields.

### A8 Gaussian integral asymptotics
- Conclusion: `(fun λ => ∫ t in Set.Ioi 0, e^{-(λ t²)}) ~[atTop] (fun λ => √(π/λ) / 2)`.
- Use the exact formula for the half-line Gaussian integral; the factor `1/2` must be carried.

### B1 Convergence of the improper transform
- Premises: `‖f t‖ ≤ M` for all `t`, `s > 0`.
- Conclusion: `Tendsto (fun R => laplaceTrunc f s R) atTop (𝓝 (∫ t in Set.Ioi 0, e^{-st} f t))`.
- Use `intervalIntegral_tendsto_integral_Ioi`; integrability follows by domination with `M·e^{-st}`.

### B2 Continuity in the parameter
- For continuous `f` and fixed `R`, `s ↦ laplaceTrunc f s R` is continuous on `univ`.
- Use dominated convergence on a compact interval in `s`; do not cite B1.

---

## 6. References

- Bender & Orszag, *Advanced Mathematical Methods for Scientists and Engineers*, Ch. 6
- Bleistein & Handelsman, *Asymptotic Expansions of Integrals*, Ch. 4
- DLMF §2.3