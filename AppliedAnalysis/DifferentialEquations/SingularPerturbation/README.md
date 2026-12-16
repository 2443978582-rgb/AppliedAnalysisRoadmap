# Subfield: SingularPerturbation (奇异摄动)

- Status: v0 — spec only, no code yet
- Maintainer: human-only file. AI is read-only and must not modify anything in this directory
- Parent area: [Differential Equations](../README.md)
- Corresponding code: `AppliedAnalysis/DifferentialEquations/SingularPerturbation/` (to be created on first implementation PR)

---

## 1. Scope

One model singularly perturbed boundary value problem, carried all the way: the explicit solution,
the outer limit, and the inner (stretched-variable) limit.

```
ε y'' + y' = 1,   y 0 = 0,   y 1 = 0,   0 < ε ≪ 1
```

- SP1: the explicit solution `y_ε t = t - (1 - e^{-t/ε}) / (1 - e^{-1/ε})` solves the problem
- SP2: **outer limit** — away from `t = 0` the solution is exponentially close to `t - 1`
- SP3: **inner limit** — with `t = ε s`, `y_ε (ε s) → e^{-s} - 1`

**Out of scope**

- the general theory of singular perturbations (matched asymptotic expansions to arbitrary order)
- turning points, interior layers, `ε y'' + a(t) y' + b(t) y = f(t)` with variable coefficients
- numerical solution and stiffness

The model problem itself is *owned* by this subfield (`singularPerturbationSolution` is defined here);
`BoundaryLayer` re-uses it and must import it instead of redefining it.

---

## 2. Notation and conventions

```
singularPerturbationSolution eps t = t - (1 - Real.exp (-(t / eps))) / (1 - Real.exp (-(1 / eps)))
```

| Item | Convention |
|------|------------|
| Parameter | `eps : ℝ`, `0 < eps`; limits along `𝓝[>] (0 : ℝ)` |
| Outer solution | `fun t => t - 1` (the solution of `y' = 1` with `y 1 = 0`) |
| Inner variable | `s = t / eps`, so the stretched function is `fun eps => y_ε (eps * s)` |
| Error measure | `|y_ε t - outer t|`, `Real.exp`-decaying in `t / eps` |
| Namespace | `AppliedAnalysis.Laplace` |

---

## 3. Available Mathlib foundations

| Capability | Location |
|-----------|----------|
| `iteratedDeriv`, `deriv`, `HasDerivAt` | `Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas` |
| `Real.exp` derivative and algebra | `Mathlib.Analysis.SpecialFunctions.ExpDeriv`, `...Exp` |
| `Tendsto` along `𝓝[>]`, `atTop` | `Mathlib.Topology.Algebra.Order.Field`, `...Order.LiminfLimsup` |
| `Filter.Eventually` arithmetic | `Mathlib.Order.Filter.Basic` |
| `abs` and `Real.exp_pos` | `Mathlib.Analysis.SpecialFunctions.Exp` |

Everything in this subfield is elementary: no ODE existence theory is used, only differentiation and
limits of explicit expressions.

---

## 4. Delivery checklist

| # | Target | File | Main declarations | Difficulty |
|---|--------|------|------------------|------------|
| SP1 | The explicit solution solves the BVP | `AppliedAnalysis/DifferentialEquations/SingularPerturbation/Solution.lean` | `singularPerturbationSolution` `singularPerturbationSolution_solves` | L3 |
| SP2 | Outer limit away from the layer | `AppliedAnalysis/DifferentialEquations/SingularPerturbation/Outer.lean` | `singularPerturbationSolution_outer` | L3 |
| SP3 | Inner limit in the stretched variable | `AppliedAnalysis/DifferentialEquations/SingularPerturbation/Inner.lean` | `singularPerturbationSolution_inner` | L3 |

> Authoritative signatures are in `Suggested.lean`; if the two disagree, `Suggested.lean` wins.

---

## 5. Per-item acceptance details

### SP1 The explicit solution
- Conclusion: for `0 < eps`, `∀ t ∈ Ioo 0 1`,
  `eps * iteratedDeriv 2 y_ε t + deriv y_ε t = 1`, together with `y_ε 0 = 0` and `y_ε 1 = 0`.
- The denominators `1 - e^{-1/eps}` must be shown nonzero (`0 < eps` gives `e^{-1/eps} ≠ 1`); the
  equation is only required on the **open** interval, the boundary values separately.

### SP2 Outer limit
- Conclusion: for `0 < δ`, eventually in `eps`,
  `∀ t ∈ Icc δ 1, |y_ε t - (t - 1)| ≤ 2 * Real.exp (-(δ / eps))`.
- The constant `2` is part of the signature: it absorbs the factor `1/(1 - e^{-1/eps})`, which is only
  eventually `≤ 2`. Do not "improve" it to `1` — that statement is false.
- Derivation: `y_ε t - (t - 1) = (e^{-t/eps} - e^{-1/eps}) / (1 - e^{-1/eps})`.

### SP3 Inner limit
- Conclusion: for `0 ≤ s`, `Tendsto (fun eps => y_ε (eps * s)) (𝓝[>] 0) (𝓝 (Real.exp (-s) - 1))`.
- Derivation: `y_ε (eps s) = eps s - (1 - e^{-s}) / (1 - e^{-1/eps})` and `e^{-1/eps} → 0`.
- The limit is `e^{-s} - 1`, **not** `s - 1 + e^{-s}`; the `eps s` term vanishes. A statement with
  the wrong limit must be rejected in review, not patched.

---

## 6. References

- Bender & Orszag, *Advanced Mathematical Methods for Scientists and Engineers*, Ch. 9.1
- Hinch, *Perturbation Methods*, Ch. 1.3
- Nayfeh, *Perturbation Methods*, Ch. 4.1