# Subfield: Legendre (Legendre 多项式)

- Status: v0 — spec only, no code yet
- Maintainer: human-only file. AI is read-only and must not modify anything in this directory
- Parent area: [Special Functions](../README.md)
- Corresponding code: `AppliedAnalysis/SpecialFunctions/Legendre/` (to be created on first implementation PR)

---

## 1. Scope

The classical Legendre polynomials on `[-1, 1]`, built from their Rodrigues formula:

- `legendrePoly n = (2^n n!)⁻¹ · (d/dx)^n (x² - 1)^n` as a polynomial over `ℝ`, with degree `n`
- orthogonality `∫_{-1}^{1} P_m P_n = 0` for `m ≠ n`, and the norm `∫_{-1}^{1} P_n² = 2/(2n+1)`
- Legendre's equation `(1 - x²) P_n'' - 2x P_n' + n(n+1) P_n = 0`

**Out of scope**

- large-`n` asymptotics (Laplace–Heine formula `P_n(cos θ) ≈ √(2/(πn sin θ)) cos((n+½)θ - π/4)`);
  it is a natural continuation of this subfield but needs its own item and is deliberately deferred
- associated Legendre functions `P_n^m`, spherical harmonics
- the generating function `1/√(1 - 2xt + t²) = ∑ P_n(x) t^n`
- Gaussian quadrature and the roots of `P_n`

**Mathlib note.** `Polynomial.shiftedLegendre` exists (`Mathlib.RingTheory.Polynomial.ShiftedLegendre`)
but it is a `ℤ[X]` polynomial *shifted to* `[0, 1]` (i.e. `P_n(2x - 1)`). It therefore does **not**
give the `[-1, 1]` normalisation used here, and no Rodrigues-form lemma for it exists in Mathlib.
This subfield consequently defines `legendrePoly` itself; `shiftedLegendre` may be used only as a
proof device (via `shiftedLegendre_eval_symm`), never as the definition.

---

## 2. Notation and conventions

```
legendrePoly n = C ((2 ^ n * n ! : ℝ)⁻¹) * (Polynomial.derivative^[n]) ((X ^ 2 - 1) ^ n)
```

| Item | Convention |
|------|------------|
| Carrier | `ℝ[X]` (`Polynomial ℝ`); evaluation is written `(legendrePoly n).eval x` |
| Definition | Rodrigues form above; `Polynomial.derivative^[n]` is the `n`-fold iterate, not `n`-th `iterateDeriv` |
| Integrals | interval integral `∫ x in (-1)..1, …` (Bochner/interval integral), never a set integral on `Set.Icc` |
| Equation | `iteratedDeriv 2` for the second derivative of the *function* `fun y => (legendrePoly n).eval y` |
| Namespace | `AppliedAnalysis.Laplace` (flat, shared with the other areas) |
| Naming | `legendrePoly`, `legendrePoly_natDegree`, `legendrePoly_orthogonal`, `legendrePoly_norm_sq`, `legendrePoly_ode` |

The `n = 0` case is deliberately *not* excluded anywhere: `legendrePoly 0 = 1` and both integral
identities must hold for it.

---

## 3. Available Mathlib foundations

| Capability | Location |
|-----------|----------|
| `Polynomial`, `Polynomial.derivative`, `derivative^[n]` | `Mathlib.Algebra.Polynomial.Derivative` |
| `Polynomial.natDegree`, `natDegree_iterate_derivative` | `Mathlib.Algebra.Polynomial.Degree.*` |
| `Polynomial.eval`, `Polynomial.eval_mul`, `Polynomial.eval_pow` | `Mathlib.Algebra.Polynomial.Eval.Defs` |
| interval integral `∫ x in a..b, f x` | `Mathlib.MeasureTheory.Integral.IntervalIntegral.*` |
| integration by parts for interval integrals | `intervalIntegral.integral_deriv_mul_eq_sub` |
| `shiftedLegendre` (shifted, ℤ[X]) | `Mathlib.RingTheory.Polynomial.ShiftedLegendre` |
| `iteratedDeriv`, `deriv` of polynomial functions | `Mathlib.Analysis.Calculus.IteratedDeriv`, `Polynomial.deriv` |

There is no ready-made `∫ P_m P_n = 0` lemma for either `legendrePoly` or `shiftedLegendre`; the
orthogonality must be proved by integration by parts `n` times (the standard argument).

---

## 4. Delivery checklist

| # | Target | File | Main declarations | Difficulty |
|---|--------|------|------------------|------------|
| LEG1 | Rodrigues definition and degree | `AppliedAnalysis/SpecialFunctions/Legendre/Rodrigues.lean` | `legendrePoly` `legendrePoly_natDegree` | L2 |
| LEG2 | Orthogonality and norm | `AppliedAnalysis/SpecialFunctions/Legendre/Orthogonality.lean` | `legendrePoly_orthogonal` `legendrePoly_norm_sq` | L4 |
| LEG3 | Legendre's equation | `AppliedAnalysis/SpecialFunctions/Legendre/LegendreODE.lean` | `legendrePoly_ode` | L3 |

> Authoritative signatures are in `Suggested.lean`; if the two disagree, `Suggested.lean` wins.

Dependency: LEG2 and LEG3 both need LEG1. LEG2 and LEG3 are independent of each other. LEG1 is the
only cheap item and should be the first PR of this subfield.

---

## 5. Per-item acceptance details

### LEG1 Rodrigues definition and degree
- `legendrePoly n` is exactly the Rodrigues expression in §2; the scalar is
  `Polynomial.C ((2 ^ n * n.factorial : ℝ)⁻¹)`, i.e. a polynomial constant, not an `ℝ`-scalar
  multiplication hidden by coercion.
- The base polynomial is `(Polynomial.X ^ 2 - 1 : ℝ[X]) ^ n`; do not replace it by
  `(Polynomial.X - 1) ^ n * (Polynomial.X + 1) ^ n` in the *definition* (it may of course be used in
  the proof).
- `legendrePoly_natDegree n : (legendrePoly n).natDegree = n`. Route: `natDegree_iterate_derivative`
  gives `≤ n`; the `= n` direction needs the leading coefficient of `(X² - 1)^n` and the fact that
  `2^n n! ≠ 0` in `ℝ`. `n = 0` must be handled (`(X² - 1)^0 = 1`, `derivative^[0] = id`).
- `legendrePoly 0 = 1` is a required sanity consequence and should be derivable by `simp`.

### LEG2 Orthogonality and norm
- `legendrePoly_orthogonal : ∀ {m n : ℕ}, m ≠ n → ∫ x in (-1)..1, (legendrePoly m).eval x * (legendrePoly n).eval x = 0`.
- `legendrePoly_norm_sq : ∀ n : ℕ, ∫ x in (-1)..1, ((legendrePoly n).eval x) ^ 2 = 2 / (2 * (n : ℝ) + 1)`.
- Both integrals are over `(-1)..1` (interval integral). A `∫ x in Set.Icc (-1) 1` formulation is a
  different statement and is not accepted for these two names.
- Route for orthogonality: assume `m < n`, write `P_n = c · (d/dx)^n (x²-1)^n`, integrate by parts
  `m` times against `P_m`, and use that `(d/dx)^m (x²-1)^n` vanishes at `±1` for `m < n`.
  Explicitly: the boundary terms must be shown to vanish, not merely asserted.
- Route for the norm: the same integration by parts with `m = n` reduces to
  `c² ∫ (x²-1)^n (d/dx)^{2n} (x²-1)^n`; the constant `2/(2n+1)` must come out of the computation,
  it may not be postulated. Do not prove `legendrePoly_norm_sq` by citing the orthogonality of
  `shiftedLegendre`.

### LEG3 Legendre's equation
- Conclusion: for every `x : ℝ`,
  `(1 - x ^ 2) * iteratedDeriv 2 (fun y => (legendrePoly n).eval y) x
     - 2 * x * deriv (fun y => (legendrePoly n).eval y) x
     + (n : ℝ) * ((n : ℝ) + 1) * (legendrePoly n).eval x = 0`.
- The coefficient is `n * (n + 1)` (not `n ^ 2`) and the middle sign is `-` (not `+`); swapping them
  gives the associated-Legendre equation and is a different item.
- Route: differentiate `(x² - 1) · (d/dx) (d/dx)^n (x²-1)^n = (n+1) · …`-style Leibniz identities for
  `(x²-1) · (d/dx)^{n+1} (x²-1)^n`, then translate the polynomial identity to functions via
  `Polynomial.deriv`/`iteratedDeriv` of `Polynomial.eval`. The polynomial-level identity
  `(1 - X²) * derivative² p - 2X * derivative p + n(n+1) p = 0` should be proved first, then pushed
  through `eval`.
- `n = 0` and `n = 1` must both be checked explicitly in the proof (`P_0 = 1`, `P_1 = X`).

---

## 6. References

- DLMF §14.7 (Rodrigues formula), §14.2 (differential equation), §18.3 (orthogonality, table 18.3.1)
- Whittaker & Watson, *A Course of Modern Analysis*, §15.1–15.2
- Szegő, *Orthogonal Polynomials*, Ch. 4
- Olver, *Asymptotics and Special Functions*, Ch. 6.6 (deferred asymptotics)