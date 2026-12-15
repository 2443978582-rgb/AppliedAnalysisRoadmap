# Subfield: LargeDeviations (大偏差估计)

- Status: v0 — spec only, no code yet
- Maintainer: human-only file. AI is read-only and must not modify anything in this directory
- Parent area: [Laplace Method](../README.md)
- Corresponding code: `AppliedAnalysis/LaplaceMethod/LargeDeviations/` (to be created on first implementation PR)

---

## 1. Scope

The **analytic** form of large-deviation theory: exponential rates obtained from the Laplace
functional of a finite measure on `ℝ`. This is the direct continuation of the Laplace method —
`∫ e^{-λ f} ≈ e^{-λ min f}` read on the logarithmic scale.

- the Laplace functional (`mgf`) `θ ↦ ∫ e^{θ x} dμ` and its logarithmic convexity
- the Chernoff/Cramér upper bound `μ(Ici a) ≤ e^{-θ a} ∫ e^{θ x} dμ`
- the rate function `I a = sup_θ (θ a - log ∫ e^{θ x} dμ)`, its nonnegativity and convexity

**Out of scope**

- sequences of random variables, independence, empirical measures (no probability space is
  introduced at all in this subfield)
- Sanov's theorem, Mogul'skii's large-deviation principle, Varadhan's integral lemma in full
  generality
- the lower bound for `μ(Ici a)`, which needs a real-analytic argument on the tilted measure and is
  deliberately deferred (it is not part of LD1–LD3)

Vocabulary note: the measure `μ` is *any* finite (or probability) measure on `ℝ`; the word
"probability" never enters the Lean statements.

---

## 2. Notation and conventions

```
laplaceFunctional μ θ = ∫ x, Real.exp (θ * x) ∂μ
rateFunction μ a       = ⨆ θ : ℝ, (θ * a - Real.log (laplaceFunctional μ θ))
```

| Item | Convention |
|------|------------|
| Measure | `μ : Measure ℝ` with `[IsFiniteMeasure μ]` (use `IsProbabilityMeasure` only where the value `1` is needed) |
| Integrability | every `∫ e^{θx}` must carry its own `Integrable … μ` hypothesis; do not hide it behind `[IsFiniteMeasure μ]` |
| Supremum | `⨆ θ, …` in `ℝ` with `Real.log`, never `sSup` of a set |
| Bound shape | `μ (Set.Ici a) ≤ ENNReal.ofReal (Real.exp (-(θ * a)) * laplaceFunctional μ θ)` |
| Namespace | `AppliedAnalysis.Laplace` |

---

## 3. Available Mathlib foundations

| Capability | Location |
|-----------|----------|
| Lebesgue integral, `Integrable`, `IntegrableOn` | `Mathlib.MeasureTheory.Integral.*` |
| `lintegral`/`ofReal` arithmetic and `μ.real` | `Mathlib.MeasureTheory.Integral.Lebesgue`, `MeasureTheory.Measure.Real` |
| Convexity of `Real.log` and of integrals | `Real.convexOn_log`, `ConvexOn.map_integral_le` |
| `iSup` over `ℝ` | `ciSup_le_iff`, `le_ciSup` (`Mathlib.Order.ConditionallyCompleteLattice.*`) |
| Monotone convergence | `MeasureTheory.lintegral_iSup` |

`ProbabilityTheory.mgf` exists in Mathlib but is tied to its probability API; this subfield defines
`laplaceFunctional` itself so that the statements do not depend on `ProbabilityTheory`.

---

## 4. Delivery checklist

| # | Target | File | Main declarations | Difficulty |
|---|--------|------|------------------|------------|
| LD1 | Laplace functional and its logarithmic convexity | `AppliedAnalysis/LaplaceMethod/LargeDeviations/LaplaceFunctional.lean` | `laplaceFunctional` `laplaceFunctional_pos` `laplaceFunctional_log_convex` | L3 |
| LD2 | Chernoff/Cramér upper bound | `AppliedAnalysis/LaplaceMethod/LargeDeviations/Chernoff.lean` | `chernoff_bound` | L3 |
| LD3 | Rate function: nonnegativity and convexity | `AppliedAnalysis/LaplaceMethod/LargeDeviations/RateFunction.lean` | `rateFunction` `rateFunction_nonneg` `rateFunction_convex` | L4 |

> Authoritative signatures are in `Suggested.lean`; if the two disagree, `Suggested.lean` wins.

---

## 5. Per-item acceptance details

### LD1 Laplace functional and log-convexity
- `laplaceFunctional μ θ = ∫ x, Real.exp (θ * x) ∂μ`, defined for `μ : Measure ℝ`.
- `laplaceFunctional_pos`: for `[IsFiniteMeasure μ]`, `[NeZero μ]` and an integrable exponential,
  the value is strictly positive.
- `laplaceFunctional_log_convex`: `ConvexOn ℝ Set.univ (fun θ => Real.log (laplaceFunctional μ θ))`.
  Route: Hölder's inequality for the exponential kernel, then `Real.log` monotonicity — do **not**
  cite a general convexity-of-Laplace-transform theorem.

### LD2 Chernoff bound
- Conclusion: for `0 < θ`, `μ (Set.Ici a) ≤ ENNReal.ofReal (Real.exp (-(θ * a)) * laplaceFunctional μ θ)`.
- Route: pointwise `1_{x ≥ a} ≤ e^{θ(x-a)}` on `ℝ`, then integrate and pull out `e^{-θa}`.
- The bound must be stated with `ENNReal.ofReal`; a `ℝ`-valued `μ.real` version is a separate
  corollary and is not part of this item.

### LD3 Rate function
- `rateFunction μ a = ⨆ θ, (θ * a - Real.log (laplaceFunctional μ θ))`.
- `rateFunction_nonneg`: under `[IsProbabilityMeasure μ]`, `0 ≤ rateFunction μ a` — take `θ = 0`
  in the supremum.
- `rateFunction_convex`: `ConvexOn ℝ Set.univ (rateFunction μ)` — a supremum of affine functions.
- Do not attempt to prove `I a = 0 ↔ a = mean` here; that needs differentiation of the Laplace
  functional and is out of scope for this subfield.

---

## 6. References

- Dembo & Zeitouni, *Large Deviations Techniques and Applications*, Ch. 2 (Cramér)
- den Hollander, *Large Deviations*, Ch. 1–3
- DLMF §2.3 (Laplace method, exponential scale)