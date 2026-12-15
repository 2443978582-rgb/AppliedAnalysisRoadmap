# Subfield: WatsonLemma (Watson 引理)

- Status: v4 — A5, B3 implemented (2/2)
- Maintainer: human-only file. AI is read-only and must not modify anything in this directory
- Parent area: [Asymptotic Expansions](../README.md)
- Corresponding code: `AppliedAnalysis/AsymptoticExpansions/WatsonLemma/` in `AppliedAnalysis-Code`

---

## 1. Scope

Watson's lemma: an endpoint Taylor expansion of the amplitude determines the large-parameter
asymptotics of `∫₀^∞ e^{-λt} g t dt`.

- A5: first order — `g t = a + O(t)` at `0⁺` gives `∫₀^∞ e^{-λt} g ~ a/λ`
- B3: second order — `g t = a + b t + O(t²)` gives `a/λ + b/λ²`

**Out of scope**

- complex contours and the saddle-point method
- the general term of the expansion (`Σ aₖ λ^{-k-1}`) — only the first two orders are specified
- Watson's lemma for oscillatory kernels (`e^{iλt}`); that is stationary phase

---

## 2. Notation and conventions

| Item | Convention |
|------|------------|
| Kernel | `Real.exp (-(lam * t))`, `lam → atTop` |
| Domain | `∫ t in Set.Ioi (0 : ℝ), …` (Lebesgue, improper) |
| Local expansion | `(fun t => g t - a) =O[𝓝[>] (0 : ℝ)] (fun t => t)` |
| Global control | `∀ t, 0 ≤ t → ‖g t - a‖ ≤ K * t` (an explicit constant, not an existential) |
| Conclusion | `~[atTop]` with the main term `fun lam => a / lam` |
| Namespace | `AppliedAnalysis.Laplace` |

The global `O(t)` bound is **not** redundant: it is what makes the remainder `O(λ⁻²)` uniformly, and
it must not be weakened to "eventually".

---

## 3. Available Mathlib foundations

| Capability | Location |
|-----------|----------|
| `~[atTop]`, `=O[atTop]`, `=O[𝓝[>]]` | `Mathlib.Analysis.Asymptotics.AsymptoticEquivalent`, `...Lemmas` |
| Integrability of `e^{-λt}` tails | `Mathlib.Analysis.SpecialFunctions.Gamma.Basic` |
| Dominated convergence | `Mathlib.MeasureTheory.Integral.DominatedConvergence` |
| `∫₀^∞ t e^{-λt} = 1/λ²` | must be derived from the elementary power integral (A11) |

---

## 4. Delivery checklist

| # | Target | File | Main declarations | Difficulty |
|---|--------|------|------------------|------------|
| A5 | Watson's lemma, first order | `AppliedAnalysis/AsymptoticExpansions/WatsonLemma/FirstOrder.lean` | `watson_first_order` | L3 |
| B3 | Watson's lemma, second order | `AppliedAnalysis/AsymptoticExpansions/WatsonLemma/SecondOrder.lean` | `watson_second_order` | L3 |

> Authoritative signatures are in `Suggested.lean`; if the two disagree, `Suggested.lean` wins.

---

## 5. Per-item acceptance details

### A5 Watson's lemma, first order
- Premises: `a ≠ 0`; `g` measurable on `Set.Ioi 0`; locally `(fun t => g t - a) =O[𝓝[>] 0] (fun t => t)`.
- Global control: there is `K` with `‖g t - a‖ ≤ K * t` for all `t ≥ 0`.
- Conclusion: `(fun λ => ∫ t in Set.Ioi 0, e^{-(λt)} * g t) ~[atTop] (fun λ => a / λ)`.
- The global error bound must yield an `O(λ⁻²)` remainder, which is then compared with `a/λ`; both
  the upper and the lower inequality are needed (the lower one uses `a ≠ 0`).

### B3 Watson's lemma, second order
- Premises: `a ≠ 0`; `g` measurable on `Ioi 0`; `g t - (a + b t) = O[𝓝[>] 0] (t²)`; global
  `‖g t - (a + b t)‖ ≤ K t²`.
- Conclusion: `(fun λ => ∫_{Ioi 0} e^{-λt} g t) ~[atTop] (fun λ => a/λ + b/λ²)`.
- The global `O(t²)` bound gives an `O(λ⁻³)` remainder, compared with the main term `a/λ`;
  `a ≠ 0` guarantees the main term is eventually nonzero.
- B3 must not be proved by "quoting A5 with a modified amplitude" without checking the local
  hypothesis: the `O(t²)` control is strictly stronger and has to be used.

---

## 6. References

- de Bruijn, *Asymptotic Methods in Analysis*, Ch. 4
- Olver, *Asymptotics and Special Functions*, Ch. 4.1
- DLMF §2.3(iii)