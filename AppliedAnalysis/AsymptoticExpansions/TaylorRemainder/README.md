# Subfield: TaylorRemainder (泰勒余项)

- Status: v4 — B4, B5 implemented; TR1 spec only
- Maintainer: human-only file. AI is read-only and must not modify anything in this directory
- Parent area: [Asymptotic Expansions](../README.md)
- Corresponding code: `AppliedAnalysis/AsymptoticExpansions/TaylorRemainder/` in `AppliedAnalysis-Code`

---

## 1. Scope

Taylor's theorem **as an error estimate** and its use at a boundary minimum: everything that controls
the remainder when the exponent of a Laplace integral is replaced by its Taylor polynomial.

- TR1: Taylor's theorem with the Lagrange remainder (the estimate form used by every later item)
- B4: relative error of the leading term at a boundary minimum is `O(1/λ)`
- B5: second-order asymptotics at a boundary minimum, relative error `O(1/λ²)`

**Out of scope**

- interior minima (the analogous statements live in `LaplaceMethod/LaplaceAsymptotics`, A6)
- Taylor series convergence, analyticity, Peano/Integral remainder forms
- multivariate Taylor estimates

---

## 2. Notation and conventions

| Item | Convention |
|------|------------|
| Taylor polynomial | `∑ k in Finset.range (n + 1), iteratedDeriv k f x₀ * (x - x₀) ^ k / (k.factorial : ℝ)` |
| Remainder form | Lagrange: the `(n+1)`-st derivative evaluated at an intermediate point `ξ ∈ Ioo x₀ x` |
| Relative error | `(integral / mainTerm) - 1 =O[atTop] (fun λ => 1 / λ ^ n)` |
| Boundary point | `s` is the left endpoint; `f` strictly increasing to the right of `s` |
| Namespace | `AppliedAnalysis.Laplace` |

---

## 3. Available Mathlib foundations

| Capability | Location |
|-----------|----------|
| Taylor polynomial and remainders | `Mathlib.Analysis.Calculus.Taylor` (`taylor`, `taylor_mean_remainder_lagrange`) |
| Iterated derivatives | `Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas` |
| Integration by parts on intervals | `Mathlib.MeasureTheory.Integral.IntervalIntegral.IntegrationByParts` |
| Derivative of the inverse | `Mathlib.Analysis.Calculus.Deriv.Inv` |

TR1 may already be a Mathlib theorem. Check `taylor_mean_remainder_lagrange` **first**; if it is
there, TR1 becomes a citation/re-export item (see `CONTRIBUTING.md` §6) and must not be reproved.

---

## 4. Delivery checklist

| # | Target | File | Main declarations | Difficulty |
|---|--------|------|------------------|------------|
| TR1 | Taylor's theorem with Lagrange remainder | `AppliedAnalysis/AsymptoticExpansions/TaylorRemainder/TaylorTheorem.lean` | `taylor_remainder_lagrange` | L2 |
| B4 | Relative error at a boundary minimum | `AppliedAnalysis/AsymptoticExpansions/TaylorRemainder/BoundaryFirstOrder.lean` | `laplace_leading_boundary_remainder` | L4 |
| B5 | Second-term asymptotics at a boundary minimum | `AppliedAnalysis/AsymptoticExpansions/TaylorRemainder/BoundarySecondOrder.lean` | `laplace_leading_boundary_second_order` | L5 |

> Authoritative signatures are in `Suggested.lean`; if the two disagree, `Suggested.lean` wins.

---

## 5. Per-item acceptance details

### TR1 Taylor's theorem with Lagrange remainder
- Conclusion: for `ContDiff ℝ (n+1) f` and `x₀ < x`, there is `ξ ∈ Ioo x₀ x` with
  `f x = (Taylor polynomial of order n at x₀) + f^{(n+1)}(ξ) * (x - x₀)^{n+1} / (n+1)!`.
- If Mathlib already provides the statement, quote it and say so in the PR; do not restate it with a
  different convention (the `k.factorial` and the division by `(n+1)!` must match exactly).

### B4 Relative error at the boundary point
- Premises: `ContDiff ℝ 2 f`, `s` the unique strict minimum on `(s, s+1]`, `0 < deriv f s`, `0 < g s`,
  `ContDiff ℝ 1 g`.
- Conclusion: `(∫ g e^{-λf}) / (g s e^{-λ f s} / (λ·deriv f s)) - 1 =O[atTop] (1/λ)`.
- Substitute `u = λ(t-s)`; the Lipschitz property of `g` and the second-order term of `f` each
  contribute `O(1/λ)`.

### B5 Second-term asymptotics at the boundary point
- Premises: `ContDiff ℝ 3 f`, `s` the unique strict minimum on `(s, s+1]`, `0 < deriv f s`, `0 < g s`,
  `ContDiff ℝ 2 g`.
- Conclusion: `(∫ g e^{-λf}) / (e^{-λ f s} · (A/λ + B/λ²)) - 1 =O[atTop] (1/λ²)`, where
  `A = g s / deriv f s` and
  `B = (deriv g s * deriv f s - g s * iteratedDeriv 2 f s) / (deriv f s) ^ 3`.
- Iterate once more on top of the B4 integration by parts:
  `λ ∫ q' e^{-λf} = (q'/f')|_s e^{-λ f s} - (q'/f')|_{s+δ} e^{-λ f (s+δ)} + ∫ (q'/f')' e^{-λf}`,
  `q := g / deriv f`; the tail and the remaining integral each contribute `O(1/λ²)`.
- The private helpers (`sq_mul_exp_neg_le`, `integral_exp_neg_mul_sub_le`, `boundary_ibp`) stay
  private to this subfield; do not export them and do not re-derive them in other subfields.

---

## 6. References

- Bender & Orszag, *Advanced Mathematical Methods for Scientists and Engineers*, Ch. 6.4
- Olver, *Asymptotics and Special Functions*, Ch. 4.2
- DLMF §2.3 (asymptotic approximations of integrals)