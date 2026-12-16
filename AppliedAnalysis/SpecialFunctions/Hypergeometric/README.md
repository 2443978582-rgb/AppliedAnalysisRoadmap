# Subfield: Hypergeometric (超几何函数)

- Status: v0 — spec only, no code yet
- Maintainer: human-only file. AI is read-only and must not modify anything in this directory
- Parent area: [Special Functions](../README.md)
- Corresponding code: `AppliedAnalysis/SpecialFunctions/Hypergeometric/` (to be created on first implementation PR)

---

## 1. Scope

The Gauss hypergeometric function `₂F₁`, **using Mathlib's definition** and supplying the three
classical theorems that Mathlib does not have:

- the power-series form of `₂F₁` on the reals, as an interface lemma over Mathlib's
  `ordinaryHypergeometric`
- Euler's integral representation on `(0, 1)`
- the Gauss summation theorem at `x = 1`

**Out of scope**

- analytic continuation off `(-1, 1)`, the monodromy and the connection formulae
- the generalised `ₚF_q`, confluent hypergeometric functions `₁F₁`
- the differential equation `x(1-x) y'' + (c - (a+b+1)x) y' - ab y = 0`
- contiguous relations, quadratic transformations, and the explicit reductions to elementary
  functions for special parameters

**Mathlib note.** `ordinaryHypergeometric` lives in
`Mathlib.Analysis.SpecialFunctions.OrdinaryHypergeometric` as a **top-level** name with no namespace,
parameterised over a Banach algebra `𝔸`; the coefficients use `ascPochhammer 𝕂 n`. It is *not*
redefined here. Because Mathlib already owns the names `ordinaryHypergeometric_eq_tsum` and
`ordinaryHypergeometric_zero`, the real-valued interface lemma below is named
`real_ordinaryHypergeometric_eq_tsum` to avoid a clash.

---

## 2. Notation and conventions

```
₂F₁ a b c x = ordinaryHypergeometric (𝔸 := ℝ) a b c x
            = ∑' n : ℕ, ((n !)⁻¹ * (a)_n * (b)_n * ((c)_n)⁻¹) * x ^ n
(a)_n       = (ascPochhammer ℝ n).eval a
```

| Item | Convention |
|------|------------|
| Object | Mathlib's `ordinaryHypergeometric (𝔸 := ℝ) a b c x`; never a locally defined series |
| Pochhammer | `(ascPochhammer ℝ n).eval a`, imported from `Mathlib.Analysis.SpecialFunctions.Pochhammer` |
| Parameters | `a b c x : ℝ` with explicit side conditions (`c ∉ ℤ≤0`, `|x| < 1`, `Re(c-a-b) > 0` as `0 < c - a - b`) |
| Integrals | interval integral `∫ t in (0)..1, …` with `Real.rpow` for the powers `t^(b-1)` etc. |
| Series | `∑' n : ℕ, …` (`tsum`) with an explicit `Summable` side condition where needed |
| Namespace | `AppliedAnalysis.Laplace` (flat, shared with the other areas) |
| Naming | `real_ordinaryHypergeometric_eq_tsum`, `ordinaryHypergeometric_euler_integral`, `ordinaryHypergeometric_gauss` |

---

## 3. Available Mathlib foundations

| Capability | Location |
|-----------|----------|
| `ordinaryHypergeometric`, `₂F₁` notation, `ordinaryHypergeometric_eq_tsum`, `ordinaryHypergeometric_zero`, `ordinaryHypergeometricSeries_radius_eq_one` | `Mathlib.Analysis.SpecialFunctions.OrdinaryHypergeometric` |
| `ascPochhammer`, `ascPochhammer_succ_eval`, `ascPochhammer_eval_eq_zero_iff` | `Mathlib.Analysis.SpecialFunctions.Pochhammer`, `Mathlib.RingTheory.Polynomial.Pochhammer` |
| `Real.Gamma`, `Real.Gamma_mul_Gamma_one_sub` (reflection), `Real.Gamma_nat_eq_factorial` | `Mathlib.Analysis.SpecialFunctions.Gamma.*` |
| `Real.rpow`, `Real.rpow_add`, `Real.rpow_inv` | `Mathlib.Analysis.SpecialFunctions.Pow.Real` |
| Beta integral `∫ t in (0)..1, t^(a-1) (1-t)^(b-1)` | no ready-made lemma; must be assembled from `Real.Gamma` machinery |
| `intervalIntegral.integral_deriv_mul_eq_sub` (integration by parts) | `Mathlib.MeasureTheory.Integral.IntervalIntegral.*` |

Mathlib has **no** Euler integral representation and **no** Gauss summation for
`ordinaryHypergeometric`; both are genuine new mathematics for this repository.

---

## 4. Delivery checklist

| # | Target | File | Main declarations | Difficulty |
|---|--------|------|------------------|------------|
| HGF1 | Real power-series form | `AppliedAnalysis/SpecialFunctions/Hypergeometric/RealSeries.lean` | `real_ordinaryHypergeometric_eq_tsum` | L2 |
| HGF2 | Euler integral representation | `AppliedAnalysis/SpecialFunctions/Hypergeometric/EulerIntegral.lean` | `ordinaryHypergeometric_euler_integral` | L5 |
| HGF3 | Gauss summation at `x = 1` | `AppliedAnalysis/SpecialFunctions/Hypergeometric/GaussSummation.lean` | `ordinaryHypergeometric_gauss` | L5 |

> Authoritative signatures are in `Suggested.lean`; if the two disagree, `Suggested.lean` wins.

Dependency: HGF2 and HGF3 both need HGF1. HGF2 is the hardest item of the subfield; HGF3 can be
obtained from HGF2 by taking `x → 1⁻` and evaluating a Beta integral, and both are deferred until
BES1/LEG1 land (they share the Gamma and Pochhammer infrastructure).

---

## 5. Per-item acceptance details

### HGF1 Real power-series form
- `real_ordinaryHypergeometric_eq_tsum : ∀ (a b c x : ℝ) (hx : |x| < 1),
     ordinaryHypergeometric (𝔸 := ℝ) a b c x
       = ∑' n : ℕ, ((n.factorial : ℝ)⁻¹ * (ascPochhammer ℝ n).eval a *
           (ascPochhammer ℝ n).eval b * ((ascPochhammer ℝ n).eval c)⁻¹) * x ^ n`.
- This is an *interface* item: the body must be a short derivation from Mathlib's
  `ordinaryHypergeometric_eq_tsum` (specialised to `𝔸 = ℝ`, `𝕂 = ℝ`, `•` becoming `*`), **not** a
  re-proof of the series identity.
- The hypothesis `|x| < 1` is required and must not be dropped: outside it the `tsum` need not
  converge and `ordinaryHypergeometric` takes its junk value.
- If the intended statement can be closed by `simpa` from Mathlib, that is the expected outcome; a
  long proof here signals that the wrong object is being used.

### HGF2 Euler integral representation
- Conclusion: for `0 < b`, `0 < c - b`, `|x| < 1`:
  `ordinaryHypergeometric (𝔸 := ℝ) a b c x
     = Real.Gamma c / (Real.Gamma b * Real.Gamma (c - b)) *
         ∫ t in (0 : ℝ)..1, t ^ (b - 1) * (1 - t) ^ (c - b - 1) * (1 - x * t) ^ (-a)`
  where every power is `Real.rpow` and the last exponent is `-a` (not `a`).
- Route: expand `(1 - x t)^(-a)` as a `tsum` uniformly on `[0, 1]` (justified by `|x| < 1`), exchange
  sum and integral, and evaluate each term by the Beta integral
  `∫ t in (0)..1, t^(b-1+n) (1-t)^(c-b-1) = Γ(b+n) Γ(c-b) / Γ(c+n)`. Interchanging must be
  justified with a dominating function, not by "uniform convergence is clear".
- The coefficient `Real.Gamma c / (Real.Gamma b * Real.Gamma (c - b))` is part of the statement; a
  version with `Real.Gamma c * (Real.Gamma b * Real.Gamma (c - b))⁻¹` is the same real number and is
  accepted, but moving the Gamma numerator/denominator around across an `=` is not a licence to
  change which Gammas appear.
- Do not prove this by specialising a general "Mellin transform" theorem that does not exist in
  Mathlib; the Beta integral must be built from `Real.Gamma` integration by parts.

### HGF3 Gauss summation
- Conclusion: for `0 < a`, `0 < b`, `0 < c - a - b`:
  `ordinaryHypergeometric (𝔸 := ℝ) a b c 1
     = Real.Gamma c * Real.Gamma (c - a - b) /
         (Real.Gamma (c - a) * Real.Gamma (c - b))`.
- Route: take `x → 1⁻` in HGF2 (dominated convergence on `(0,1)`, with the integrand
  `t^(b-1) (1-t)^(c-b-1) (1-t)^(-a) = t^(b-1) (1-t)^(c-a-b-1)`), then evaluate the resulting Beta
  integral. Continuity of `x ↦ ₂F₁ a b c x` on `(-1, 1)` must be established (or cited from
  `ordinaryHypergeometricSeries_radius_eq_one`), not assumed.
- The hypothesis `0 < c - a - b` is exactly the convergence condition of the Beta integral; weakening
  it to `0 ≤ c - a - b` changes the theorem (divergence at `t = 1`) and will be rejected.
- `a = 0` or `b = 0` reduces to `1`; the proof must still typecheck for those cases rather than
  assume `a b ≠ 0`.

---

## 6. References

- DLMF §15.2 (series), §15.6 (Euler integral), §15.4 (Gauss summation, 15.4.20)
- Whittaker & Watson, *A Course of Modern Analysis*, §14.1–14.6
- Andrews, Askey & Roy, *Special Functions*, Ch. 2–3
- Olver, *Asymptotics and Special Functions*, Ch. 7.1