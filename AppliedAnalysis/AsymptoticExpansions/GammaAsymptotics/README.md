# Subfield: GammaAsymptotics (Gamma 函数渐近)

- Status: v0 — spec only, no code yet
- Maintainer: human-only file. AI is read-only and must not modify anything in this directory
- Parent area: [Asymptotic Expansions](../README.md)
- Corresponding code: `AppliedAnalysis/AsymptoticExpansions/GammaAsymptotics/` (to be created on first implementation PR)

---

## 1. Scope

The continuous-parameter version of Stirling's formula, for `Real.Gamma`.

- GA1: `Γ(x) ~ √(2π/x) (x/e)^x` as `x → +∞`
- GA2: the logarithmic form with a `O(1/x)` error: `log Γ(x) - ((x - 1/2) log x - x + log √(2π)) = O(1/x)`
- GA3: ratio asymptotics `Γ(x+a)/Γ(x+b) ~ x^{a-b}` for fixed real `a, b`

**Out of scope**

- the full Bernoulli-number expansion of `log Γ`
- the reflection formula, the multiplication theorem, integral representations of `Γ`
- complex arguments; everything here is over `ℝ` and `x → +∞`

---

## 2. Notation and conventions

| Item | Convention |
|------|------------|
| Function | `Real.Gamma : ℝ → ℝ` (Mathlib; do not redefine) |
| Filter | `atTop` on `ℝ` |
| Main term (GA1) | `Real.sqrt (2 * Real.pi / x) * (x / Real.exp 1) ^ x` |
| Error term (GA2) | `=O[atTop] (fun x => 1 / x)` |
| Ratio (GA3) | `x ^ (a - b)` with `Real.rpow` |
| Namespace | `AppliedAnalysis.Laplace` |

Real powers need `0 < x`; the `atTop` filter makes that eventually true, but the `Real.rpow`
rewriting lemmas still require an explicit `0 < x` in each local argument.

---

## 3. Available Mathlib foundations

| Capability | Location |
|-----------|----------|
| `Real.Gamma`, `Gamma_nat_eq_factorial`, recurrence | `Mathlib.Analysis.SpecialFunctions.Gamma.Basic` |
| `Real.Gamma` asymptotics / Bohr–Mollerup | `Mathlib.Analysis.SpecialFunctions.Gamma.BohrMollerup` |
| `Real.rpow` and its asymptotics | `Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics` |
| `~[atTop]`, `=O[atTop]` | `Mathlib.Analysis.Asymptotics.AsymptoticEquivalent` |
| `Real.Gamma_mul_Gamma_one_sub` (reflection) | `Mathlib.Analysis.SpecialFunctions.Gamma.Basic` — out of scope, cited only if a proof route needs it |

Before implementing GA1, check whether `Mathlib.Analysis.SpecialFunctions.Stirling` already provides
the real-variable Stirling statement; if yes, GA1 becomes a citation item (as with A9).

---

## 4. Delivery checklist

| # | Target | File | Main declarations | Difficulty |
|---|--------|------|------------------|------------|
| GA1 | Stirling's formula for `Γ` | `AppliedAnalysis/AsymptoticExpansions/GammaAsymptotics/StirlingGamma.lean` | `gamma_stirling_equivalent` | L4 |
| GA2 | Logarithmic form with `O(1/x)` error | `AppliedAnalysis/AsymptoticExpansions/GammaAsymptotics/LogGamma.lean` | `log_gamma_asymptotic` | L4 |
| GA3 | Ratio asymptotics `Γ(x+a)/Γ(x+b)` | `AppliedAnalysis/AsymptoticExpansions/GammaAsymptotics/Ratio.lean` | `gamma_ratio_asymptotic` | L3 |

> Authoritative signatures are in `Suggested.lean`; if the two disagree, `Suggested.lean` wins.

---

## 5. Per-item acceptance details

### GA1 Stirling's formula for `Γ`
- Conclusion: `(fun x : ℝ => Real.Gamma x) ~[atTop] (fun x => Real.sqrt (2 * Real.pi / x) * (x / Real.exp 1) ^ x)`.
- `Real.Gamma` has a pole at `0` and is eventually positive, so the `~[atTop]` statement is well formed
  on `atTop`; the eventual positivity of both sides must be discharged, not assumed.
- Acceptable route: derive from A9 (`StirlingFormula`) through the Bohr–Mollerup/log-convexity
  characterisation, or quote an existing Mathlib statement. Proving "the same formula again" from
  scratch is acceptable only if no Mathlib result exists.

### GA2 Logarithmic form
- Conclusion: `(fun x => Real.log (Real.Gamma x) - ((x - 1/2) * Real.log x - x + Real.log (Real.sqrt (2 * Real.pi)))) =O[atTop] (fun x => 1 / x)`.
- Must be derived from GA1 by taking logarithms. **Do not** derive it from A10: A10 is the discrete
  case and would leave a `log n` error instead of the sharper `1/x`.

### GA3 Ratio asymptotics
- Conclusion: for fixed `a b : ℝ`, `(fun x => Real.Gamma (x + a) / Real.Gamma (x + b)) ~[atTop] (fun x => x ^ (a - b))`.
- Route: apply GA1 to numerator and denominator, then use `Real.rpow` arithmetic; the `a = b` case
  must come out as the constant `1` without a special case in the statement.
- GA3 may not assume `a, b` integral; the statement is for real parameters on purpose.

---

## 6. References

- DLMF §5.11 (asymptotic expansions of `Γ`)
- Olver, *Asymptotics and Special Functions*, Ch. 3.5
- Whittaker & Watson, *A Course of Modern Analysis*, §12.33