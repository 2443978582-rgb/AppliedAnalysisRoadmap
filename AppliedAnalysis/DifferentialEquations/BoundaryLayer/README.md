# Subfield: BoundaryLayer (边界层分析)

- Status: v0 — spec only, no code yet
- Maintainer: human-only file. AI is read-only and must not modify anything in this directory
- Parent area: [Differential Equations](../README.md)
- Corresponding code: `AppliedAnalysis/DifferentialEquations/BoundaryLayer/` (to be created on first implementation PR)

---

## 1. Scope

Quantitative boundary-layer analysis of the model problem already owned by
[SingularPerturbation](../SingularPerturbation/README.md):

```
ε y'' + y' = 1,   y 0 = 0,   y 1 = 0,   0 < ε ≪ 1
```

- BL1: the layer is `O(e^{-t/ε})` thick — an explicit pointwise bound on `|y_ε t - (t - 1)|`
- BL2: the layer is a genuine singularity — `deriv y_ε 0 → -∞`
- BL3: the matched composite expansion `t - 1 + e^{-t/ε}` is uniformly `O(e^{-1/ε})` accurate

**Out of scope**

- higher-order matched expansions and their uniform validity proofs
- variable-coefficient layers, interior layers, turning points
- the outer/inner *limits* themselves — those are SP2 and SP3 of `SingularPerturbation`

**Ownership note**: `singularPerturbationSolution` is defined in
`SingularPerturbation/Suggested.lean` and implemented in that subfield's code directory. The
definition is repeated below only so that this file's signatures are self-contained; the
implementation must import it, never redefine it.

---

## 2. Notation and conventions

```
layerProfile eps t   = Real.exp (-(t / eps)) / (1 - Real.exp (-(1 / eps)))
compositeSolution eps t = t - 1 + Real.exp (-(t / eps))
```

| Item | Convention |
|------|------------|
| Layer variable | `t / eps`, bounded by `1` on `Icc 0 1` |
| Error measure | pointwise `|…|` bound on `Set.Icc 0 1`, no `Tendsto` of a supremum unless stated |
| Derivative blow-up | `Tendsto (fun eps => deriv (y_ε) 0) (𝓝[>] 0) atBot` |
| Parameter | `eps : ℝ` with `0 < eps` |
| Namespace | `AppliedAnalysis.Laplace` |

---

## 3. Available Mathlib foundations

| Capability | Location |
|-----------|----------|
| `deriv`, `HasDerivAt`, `iteratedDeriv` | `Mathlib.Analysis.Calculus.Deriv.Basic`, `...IteratedDeriv.Lemmas` |
| `Real.exp` bounds (`exp_le_one_iff`, `Real.exp_pos`) | `Mathlib.Analysis.SpecialFunctions.Exp` |
| `Tendsto … atBot` and division asymptotics | `Mathlib.Topology.Algebra.Order.Field`, `Mathlib.Analysis.Asymptotics.AsymptoticEquivalent` |
| `abs` inequalities, `div_le_iff` | `Mathlib.Algebra.Order.Field.Basic` |

---

## 4. Delivery checklist

| # | Target | File | Main declarations | Difficulty |
|---|--------|------|------------------|------------|
| BL1 | Pointwise layer bound | `AppliedAnalysis/DifferentialEquations/BoundaryLayer/LayerBound.lean` | `singularPerturbationSolution_layer_bound` | L3 |
| BL2 | Derivative blow-up at the layer | `AppliedAnalysis/DifferentialEquations/BoundaryLayer/BlowUp.lean` | `singularPerturbationSolution_deriv_zero_tendsto` | L3 |
| BL3 | Composite expansion error | `AppliedAnalysis/DifferentialEquations/BoundaryLayer/Composite.lean` | `singularPerturbationSolution_composite` | L4 |

> Authoritative signatures are in `Suggested.lean`; if the two disagree, `Suggested.lean` wins.

---

## 5. Per-item acceptance details

### BL1 Pointwise layer bound
- Conclusion: for `0 < eps` and `t ∈ Icc 0 1`,
  `|y_ε t - (t - 1)| ≤ Real.exp (-(t / eps)) / (1 - Real.exp (-(1 / eps)))`.
- Derivation: `y_ε t - (t - 1) = (e^{-t/eps} - e^{-1/eps}) / (1 - e^{-1/eps})`, and the numerator is
  bounded by `e^{-t/eps}`. The denominator must be shown positive, not assumed.
- This is the *quantitative* statement; SP2 is its *eventual* corollary with the constant `2`. Both
  must exist; neither may be derived by restating the other.

### BL2 Derivative blow-up
- Conclusion: `Tendsto (fun eps => deriv (singularPerturbationSolution eps) 0) (𝓝[>] 0) atBot`.
- Derivation: `(y_ε)' 0 = 1 - (1/eps) / (1 - e^{-1/eps})`, and `(1/eps) / (1 - e^{-1/eps}) → +∞`.
  The `1/eps` factor is what makes this a genuine layer; do **not** state that `deriv` is bounded.
- `atBot` (not `atTop` with a minus sign) is part of the contract.

### BL3 Composite expansion error
- Conclusion: for `0 < eps` and `t ∈ Icc 0 1`,
  `|y_ε t - (t - 1 + e^{-t/eps})| ≤ e^{-1/eps} / (1 - e^{-1/eps})`.
- Derivation: `y_ε t - (t - 1 + e^{-t/eps}) = -e^{-1/eps} (1 - e^{-t/eps}) / (1 - e^{-1/eps})`.
- The composite expansion is `outer + inner - common part = (t - 1) + (e^{-t/eps} - 1) + 1`; the
  "+1 −1" cancellation must be visible in the proof, otherwise the uniform `O(e^{-1/ε})` order is lost.

---

## 6. References

- Bender & Orszag, *Advanced Mathematical Methods for Scientists and Engineers*, Ch. 9.2–9.3
- Hinch, *Perturbation Methods*, Ch. 1.4 (matching)
- Nayfeh, *Perturbation Methods*, Ch. 4.2