# Subfield: ElementaryIntegrals (指数积分)

- Status: v2 — A4 and A11 implemented; EI1, EI2 spec only
- Maintainer: human-only file. AI is read-only and must not modify anything in this directory
- Parent area: [Laplace Method](../README.md)
- Corresponding code: `AppliedAnalysis/LaplaceMethod/ElementaryIntegrals/` in `AppliedAnalysis-Code`

---

## 1. Scope

The closed-form exponential integrals that every Laplace-type argument starts from, plus the
exponential integral function `E₁` and its large-argument asymptotics.

- `∫₀^R e^{-s t} dt = (1 - e^{-s R}) / s`
- `∫₀^∞ tⁿ e^{-s t} dt = n! / s^{n+1}` (as a limit of truncated integrals)
- the exponential integral `E₁ x = ∫_x^∞ e^{-t} / t dt`: integrability and asymptotic `e^{-x}/x`

**Out of scope**

- the incomplete gamma function and its asymptotics (belongs to `AsymptoticExpansions/GammaAsymptotics`)
- numerical quadrature, series acceleration
- the logarithmic integral `li` and the sine/cosine integrals

---

## 2. Notation and conventions

| Item | Convention |
|------|------------|
| Truncated integral | `∫ t in (0 : ℝ)..R, t ^ n * Real.exp (-(s * t))`, always a proper interval integral |
| Improper integral | `Tendsto (fun R => …) atTop (𝓝 L)`, or an explicit `∫ t in Set.Ioi x, …` |
| `E₁` | Lebesgue integral over `Set.Ioi x`, *not* a principal value |
| Namespace | `AppliedAnalysis.Laplace` |

---

## 3. Available Mathlib foundations

| Capability | Location |
|-----------|----------|
| Interval integral, FTC, integration by parts | `Mathlib.MeasureTheory.Integral.IntervalIntegral.*` |
| `∫ x in a..b, Real.exp (-(s * x))` | proved by hand from `Real.exp_neg`, `integral_exp` |
| Integrability on `Set.Ioi x` | `Mathlib.MeasureTheory.Integral.IntegralEqImproper` |
| Factorial and exponential domination | `Nat.factorial`, `Real.exp_le_exp`, `Real.one_le_exp` |

`Real.expIntegral` does **not** exist in this Mathlib version: `E₁` must be defined here
(`expIntegralE1`), and it must not shadow the notation the Gamma/Gaussian files use.

---

## 4. Delivery checklist

| # | Target | File | Main declarations | Difficulty |
|---|--------|------|------------------|------------|
| A4 | The elementary exponential integral `∫₀^R e^{-st}` | `AppliedAnalysis/LaplaceMethod/ElementaryIntegrals/Exponential.lean` | `integral_exp_neg_mul` | L2 |
| A11 | The power integral `∫₀^∞ tⁿ e^{-st} = n!/s^{n+1}` | `AppliedAnalysis/LaplaceMethod/ElementaryIntegrals/Power.lean` | `integral_pow_mul_exp` | L2 |
| EI1 | `E₁` is defined and integrable on `Ioi x` for `x > 0` | `AppliedAnalysis/LaplaceMethod/ElementaryIntegrals/ExponentialIntegral.lean` | `expIntegralE1` `expIntegralE1_integrableOn` | L3 |
| EI2 | Asymptotics of `E₁`: `E₁ x ~ e^{-x}/x` | `AppliedAnalysis/LaplaceMethod/ElementaryIntegrals/ExponentialIntegral.lean` | `expIntegralE1_asymptotic` | L4 |

> A4 and A11 used to be one row (A4) spanning `Exponential.lean` and `Power.lean`. That violated the
> one-item-one-file rule of `CONTRIBUTING.md`; the row was split, the code is unchanged and both
> halves stay implemented. No id was renumbered.
>
> Authoritative signatures are in `Suggested.lean`; if the two disagree, `Suggested.lean` wins.

---

## 5. Per-item acceptance details

### A4 The elementary exponential integral
- For `s ≠ 0`: `∫ t in (0 : ℝ)..R, Real.exp (-(s * t)) = (1 - Real.exp (-(s * R))) / s`.
- Must come from the FTC with the antiderivative `t ↦ -e^{-st}/s`; do not cite `A11` with `n = 0`
  (that would invert the dependency order).

### A11 The power integral
- Conclusion shape: `Tendsto (fun R => ∫ t in (0 : ℝ)..R, t ^ n * Real.exp (-(s * t))) atTop (𝓝 ((n.factorial : ℝ) / s ^ (n + 1)))`, hypothesis `0 < s`.
- Induction on `n` plus integration by parts; the step `n → n+1` must be written out explicitly, and
  the boundary term `R^{n+1} e^{-sR} → 0` must be proved, not assumed.

### EI1 Definition and integrability of `E₁`
- `expIntegralE1 x = ∫ t in Set.Ioi x, Real.exp (-t) / t`, and for `x > 0` the integrand is
  `IntegrableOn (Set.Ioi x)`.
- Domination by `e^{-t} / x` on `Ioi x` is the intended route; the singularity at `0` must be
  excluded explicitly by the hypothesis `0 < x` (do not weaken it to `0 ≤ x`).

### EI2 Asymptotics of `E₁`
- Conclusion: `(fun x => expIntegralE1 x) ~[atTop] (fun x => Real.exp (-x) / x)`.
- Integration by parts once gives `E₁ x = e^{-x}/x - ∫_x^∞ e^{-t}/t² dt`; the second term is
  `O(e^{-x}/x²)`, hence negligible against `e^{-x}/x`. Both inequalities of the squeeze are required.
- This is the model case of `AsymptoticExpansions/WatsonLemma`; the item must stay independent of it
  (Watson's lemma is more general, the citation direction is Watson → EI2, not the reverse).

---

## 6. References

- DLMF §6.2 (definition of `E₁`), §6.12 (asymptotic expansions)
- Olver, *Asymptotics and Special Functions*, Ch. 4