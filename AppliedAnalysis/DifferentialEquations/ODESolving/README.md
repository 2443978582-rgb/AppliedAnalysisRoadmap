# Subfield: ODESolving (常微分方程求解)

- Status: v0 — spec only, no code yet
- Maintainer: human-only file. AI is read-only and must not modify anything in this directory
- Parent area: [Differential Equations](../README.md)
- Corresponding code: `AppliedAnalysis/DifferentialEquations/ODESolving/` (to be created on first implementation PR)

---

## 1. Scope

The minimal ODE toolkit that the perturbation subfields need, stated with `HasDerivAt` only:

- ODE1: uniqueness for the first-order linear initial value problem `y' = a y + b`, `y t₀ = y₀`
- ODE2: an explicit integrating-factor solution of the same problem, verified by differentiation
- ODE3: linear independence of the two exponentials `e^{r₁t}`, `e^{r₂t}` for `r₁ ≠ r₂`
  (the Wronskian criterion, second-order constant coefficients)

**Out of scope**

- the Picard–Lindelöf existence theorem in full generality (fixed points, Lipschitz hypotheses)
- systems of ODEs, matrix exponentials, Sturm–Liouville theory
- proving that the explicit solution of ODE2 is the *only* solution (that is ODE1 plus a glue lemma,
  and it is deliberately a separate item)

---

## 2. Notation and conventions

| Item | Convention |
|------|------------|
| Derivative | `HasDerivAt y (a t * y t + b t) t`; `deriv` for the function `t ↦ deriv y t` |
| Domain | `I : Set ℝ` with `IsOpen I` and `t₀ ∈ I`; for ODE1 additionally `I.OrdConnected` (see §5) |
| Coefficient regularity | `ContinuousOn a I`, `ContinuousOn b I` — no differentiability |
| Second order | `iteratedDeriv 2` in the equation, `deriv` in statements about `y'` |
| Namespace | `AppliedAnalysis.Laplace` |

---

## 3. Available Mathlib foundations

| Capability | Location |
|-----------|----------|
| `HasDerivAt`, `deriv`, `iteratedDeriv` | `Mathlib.Analysis.Calculus.Deriv.Basic`, `...IteratedDeriv.Lemmas` |
| Mean value inequality / Grönwall-type estimates | `Mathlib.Analysis.Calculus.MeanValue`, `Mathlib.Analysis.Calculus.Deriv.MeanValue` |
| `Real.exp` derivative and `exp` identities | `Mathlib.Analysis.SpecialFunctions.ExpDeriv` |
| Interval integrals and FTC for the integrating factor | `Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus` |

Mathlib has **no** general ODE uniqueness theorem for linear equations in this form; ODE1 must be
proved from a Grönwall-type inequality (`HasDerivAt` + mean value inequality), and that route must be
mentioned in the implementation PR.

---

## 4. Delivery checklist

| # | Target | File | Main declarations | Difficulty |
|---|--------|------|------------------|------------|
| ODE1 | Uniqueness for the linear first-order IVP | `AppliedAnalysis/DifferentialEquations/ODESolving/Uniqueness.lean` | `linear_ode_unique` | L4 |
| ODE2 | Explicit integrating-factor solution | `AppliedAnalysis/DifferentialEquations/ODESolving/IntegratingFactor.lean` | `linear_ode_solution` | L3 |
| ODE3 | Independence of two exponentials (`r₁ ≠ r₂`) | `AppliedAnalysis/DifferentialEquations/ODESolving/Independence.lean` | `exp_independent` | L2 |

> Authoritative signatures are in `Suggested.lean`; if the two disagree, `Suggested.lean` wins.

---

## 5. Per-item acceptance details

### ODE1 Uniqueness
- Premises: `IsOpen I`, `I.OrdConnected`, `t₀ ∈ I`, `ContinuousOn a I`, `ContinuousOn b I`, and two
  solutions `y, z` with `HasDerivAt` equations on `I` and the same initial value.
- Conclusion: `∀ t ∈ I, y t = z t`.
- Route: `w = y - z` satisfies `w' = a w` with `w t₀ = 0`; the Wronskian
  `F t = w t · exp (-∫_{t₀}^{t} a)` has `F' = 0`, so it is constant on the segment `uIcc t₀ t` and
  vanishes at `t₀`. Do **not** assume `a` bounded on `I` globally — only on the compact subinterval used.
- **Correction (v1).** Earlier revisions omitted `I.OrdConnected`. Without it the statement is false:
  for `I = {t | 1 < |t|}`, `a = b = 0`, `t₀ = 3/2`, `y = 0` and `z = 0` on `(1, ∞)`, `z = 1` on
  `(-∞, -1)` both solve the IVP on `I` but differ at `t = -3/2`. The hypothesis is therefore part of
  the statement, not an implementation convenience.

### ODE2 Explicit solution
- Conclusion: the function
  `t ↦ exp (∫_{t₀}^{t} a) * (y₀ + ∫_{t₀}^{t} exp (-(∫_{t₀}^{s} a)) * b s ds)` has derivative
  `a t * y t + b t` at every `t ∈ I` and takes the value `y₀` at `t₀`.
- The derivative must be computed with `HasDerivAt` lemmas, not by "differentiating an expression" in
  prose; the two interval integrals require `ContinuousOn` hypotheses on `a` and `b` restricted to the
  compact interval between `t₀` and `t`.

### ODE3 Independence
- Conclusion: if `∀ t, c₁ e^{r₁t} + c₂ e^{r₂t} = 0` and `r₁ ≠ r₂`, then `c₁ = 0 ∧ c₂ = 0`.
- Route: evaluate the combination and its derivative at `t = 0`, or divide by `e^{r₂t}` and let
  `t → +∞` (which requires `r₁ < r₂` after relabelling). Both routes are acceptable; the Wronskian
  language may appear only in comments.
- The statement is **not** allowed to assume `r₁, r₂` are roots of a characteristic polynomial: the
  independence lemma is stated for arbitrary distinct reals, and the characteristic-polynomial
  corollary is part of the same item's acceptance discussion, not of the signature.

---

## 6. References

- Hartman, *Ordinary Differential Equations*, Ch. 1–3
- Coddington & Levinson, *Theory of Ordinary Differential Equations*, Ch. 1–2
- DLMF §1.13 (differential equations)