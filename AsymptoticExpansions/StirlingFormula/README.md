# Subfield: StirlingFormula (Stirling 公式)

- Status: v4 — A9, A10 implemented (2/2)
- Maintainer: human-only file. AI is read-only and must not modify anything in this directory
- Parent area: [Asymptotic Expansions](../README.md)
- Corresponding code: `AppliedAnalysis/AsymptoticExpansions/StirlingFormula/` in `AppliedAnalysis-Code`

---

## 1. Scope

Stirling's formula as a corollary of the Laplace method, and its logarithmic form.

- A9: `n! ~ √(2πn) (n/e)ⁿ`
- A10: `log n! - (n log n - n) = O(log n)`

**Out of scope**

- the full asymptotic series `log n! ~ (n+1/2) log n - n + log√(2π) + Σ B_{2k}/(…)`
- Ramanujan-type refinements and explicit error bounds of order `1/(12n)`
- the Gamma-function version (continuous parameter) — that is `GammaAsymptotics`

---

## 2. Notation and conventions

| Item | Convention |
|------|------------|
| Factorial | `(n.factorial : ℝ)`, sequences indexed by `ℕ` |
| Filter | `atTop` on `ℕ` (`Tendsto (…) atTop (𝓝 …)`), not on `ℝ` |
| Main term | `Real.sqrt (2 * Real.pi * n) * (n / Real.exp 1) ^ n` |
| Logarithmic form | error `=O[atTop] (fun n : ℕ => Real.log n)` |
| Namespace | `AppliedAnalysis.Laplace` |

Mixing the `ℕ` and `ℝ` filters is forbidden: an `atTop` on `ℝ` version would need an extra coercion
statement and is a different item.

---

## 3. Available Mathlib foundations

| Capability | Location |
|-----------|----------|
| `Nat.factorial`, `Real.exp`, `Real.log` | `Mathlib.Analysis.SpecialFunctions.*` |
| Stirling-type statements | `Mathlib.Analysis.SpecialFunctions.Stirling` — **check before proving** |
| `Real.Gamma_nat_eq_factorial` | `Mathlib.Analysis.SpecialFunctions.Gamma.Basic` |
| `~[atTop]` on `ℕ` | `Mathlib.Analysis.Asymptotics.AsymptoticEquivalent` |
| `Real.log_le_sub_one_of_pos`, `Real.log_pow` | `Mathlib.Analysis.SpecialFunctions.Log.Basic` |

If `Mathlib.Analysis.SpecialFunctions.Stirling` already gives A9, the item becomes a citation and the
PR must say so explicitly; the signature in `Suggested.lean` stays unchanged.

---

## 4. Delivery checklist

| # | Target | File | Main declarations | Difficulty |
|---|--------|------|------------------|------------|
| A9 | Stirling's formula | `AppliedAnalysis/AsymptoticExpansions/StirlingFormula/Stirling.lean` | `stirling_equivalent` | L3 |
| A10 | Asymptotics of the log factorial | `AppliedAnalysis/AsymptoticExpansions/StirlingFormula/LogFactorial.lean` | `log_factorial_asymptotic` | L2 |

> Authoritative signatures are in `Suggested.lean`; if the two disagree, `Suggested.lean` wins.

---

## 5. Per-item acceptance details

### A9 Stirling's formula
- **Check Mathlib first**: if an equivalent form of `Nat.factorial ~ √(2πn)(n/e)ⁿ` already exists,
  turn this item into a corollary citation and explain the choice in the PR.
- Otherwise: `(fun n : ℕ => (n.factorial : ℝ)) ~[atTop] (fun n => Real.sqrt (2 * Real.pi * n) * (n / Real.exp 1) ^ n)`.
- Either way the conclusion is stated with `~[atTop]` on `ℕ` and the exact main term above; an
  `IsBigO`-only version does not discharge the item.

### A10 Asymptotics of the log factorial
- Conclusion: `(fun n => Real.log n.factorial - (n * Real.log n - n)) =O[atTop] (fun n => Real.log n)`.
- Must be derived from A9 (take logarithms, use `Real.log` of the main term and `log (n/e) ^ n = n (log n - 1)`);
  do not prove it independently — the dependency chain stays one-directional.
- Watch the `n = 0` case: the statement must either restrict to `n ≥ 1` via a filter (`atTop` already
  does) or handle `log 0` explicitly; `Real.log 0 = 0` in Mathlib, so the error term is well defined,
  but the derivation must start from `n ≥ 1`.

---

## 6. References

- de Bruijn, *Asymptotic Methods in Analysis*, Ch. 1
- DLMF §5.11 (asymptotic expansion of `n!`)
- Robbins, *A remark on Stirling's formula* (Amer. Math. Monthly 62, 1955)