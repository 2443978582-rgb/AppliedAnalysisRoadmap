# Subfield: Bessel (Bessel 函数)

- Status: v0 — spec only, no code yet
- Maintainer: human-only file. AI is read-only and must not modify anything in this directory
- Parent area: [Special Functions](../README.md)
- Corresponding code: `AppliedAnalysis/SpecialFunctions/Bessel/` (to be created on first implementation PR)

---

## 1. Scope

The integer-order Bessel function of the first kind, defined **in this repository** because the
pinned Mathlib version has no Bessel function at all:

- the series `J_n(x) = ∑_k (-1)^k / (k! (k+n)!) (x/2)^(2k+n)` and its convergence for every `x`
- Bessel's equation `x² y'' + x y' + (x² - n²) y = 0` satisfied by `J_n`
- the leading large-argument asymptotics of `J_0` at `+∞` (the `cos(x - π/4)` oscillation with the
  `√(2/(πx))` amplitude)

**Out of scope**

- Bessel functions of the second kind (`Y_n`), modified Bessel functions (`I_n`, `K_n`)
- non-integer order (`J_ν` for `ν : ℝ`) and the Gamma-factor normalisation
- uniform asymptotics in `n` (Debye expansions), zeros of `J_n`, and the orthogonality relations
- complex arguments: everything here is stated over `ℝ`

---

## 2. Notation and conventions

```
besselJ n x = ∑' k : ℕ, ((-1 : ℝ) ^ k / ((k ! : ℝ) * ((k + n) ! : ℝ))) * (x / 2) ^ (2 * k + n)
```

| Item | Convention |
|------|------------|
| Order | `n : ℕ` only (integer order); no negative or real order in this subfield |
| Definition | `noncomputable def besselJ (n : ℕ) (x : ℝ) : ℝ`, a `tsum`; no `PowerSeries` object is introduced |
| Convergence | every use of `besselJ` rests on `besselJ_summable`, stated for arbitrary `x : ℝ` |
| Equation | stated with `iteratedDeriv 2` and `deriv`, not with `y''` notation |
| Asymptotics | `~[atTop]` between two explicit `ℝ → ℝ` functions; the cosine phase is written out |
| Namespace | `AppliedAnalysis.Laplace` (flat, shared with the other areas) |
| Naming | `besselJ`, `besselJ_summable`, `besselJ_ode`, `besselJ_zero_asymptotic` |

Because Mathlib has no Bessel function, the *definition* is part of the specification here. Any
implementation that instead postulates `besselJ` (axiom, `opaque`, `constant`) is invalid.

---

## 3. Available Mathlib foundations

| Capability | Location |
|-----------|----------|
| `tsum`, `Summable`, `HasSum` | `Mathlib.Topology.Algebra.InfiniteSum.Basic` |
| ratio test for `∑ x^k / k!`-type series | `Mathlib.Analysis.SpecificLimits.Basic`, `NormedSpace.expSeries` machinery |
| `Real.exp`, `Real.cos`, `Real.sqrt`, `Real.pi` | `Mathlib.Analysis.SpecialFunctions.*` |
| `iteratedDeriv`, `deriv`, term-by-term differentiation of `tsum` | `Mathlib.Analysis.Calculus.IteratedDeriv`, `Mathlib.Analysis.Calculus.Series` |
| `~[atTop]` (`Asymptotics.IsEquivalent`) | `Mathlib.Analysis.Asymptotics.Asymptotics` |
| `Polynomial`, factorials, `Nat.factorial` casts | `Mathlib.Data.Nat.Factorial.*`, `Mathlib.Algebra.Polynomial.*` |

Term-by-term differentiation must be justified with an explicit locally-uniform convergence
argument on a compact interval; there is no ready-made "differentiate a power series of this shape"
lemma to cite.

---

## 4. Delivery checklist

| # | Target | File | Main declarations | Difficulty |
|---|--------|------|------------------|------------|
| BES1 | Series definition and convergence | `AppliedAnalysis/SpecialFunctions/Bessel/BesselJ.lean` | `besselJ` `besselJ_summable` | L3 |
| BES2 | Bessel's equation for integer order | `AppliedAnalysis/SpecialFunctions/Bessel/BesselODE.lean` | `besselJ_ode` | L4 |
| BES3 | Large-argument asymptotics of `J_0` | `AppliedAnalysis/SpecialFunctions/Bessel/BesselAsymptotic.lean` | `besselJ_zero_asymptotic` | L5 |

> Authoritative signatures are in `Suggested.lean`; if the two disagree, `Suggested.lean` wins.

Dependency: BES2 and BES3 both need BES1; BES3 does not need BES2 (`n = 0` is a special case of the
definition only). BES3 is the hardest item of the whole area and may be postponed; it must not be
weakened to an `IsBigO` statement in order to land earlier.

---

## 5. Per-item acceptance details

### BES1 Series definition and convergence
- `besselJ n x` is exactly the `tsum` in §2, with `(-1 : ℝ) ^ k` and `(x / 2) ^ (2 * k + n)`; the
  exponent `2 * k + n` is a `ℕ`-exponent (never `Real.rpow`).
- `besselJ_summable`: `Summable (fun k : ℕ => ((-1 : ℝ) ^ k / ((k ! : ℝ) * ((k + n) ! : ℝ))) * (x / 2) ^ (2 * k + n))`
  for every `x : ℝ`. Route: quotient of consecutive terms tends to `0`, then comparison with a
  geometric series — do not cite a general "entire function" theorem.
- The two factorials must stay as `(k ! : ℝ)` casts of `Nat.factorial`; a `Real.Gamma`-based
  reformulation is a different item and is not part of BES1.

### BES2 Bessel's equation
- Conclusion: for `0 < x`,
  `x ^ 2 * iteratedDeriv 2 (besselJ n) x + x * deriv (besselJ n) x + (x ^ 2 - (n : ℝ) ^ 2) * besselJ n x = 0`.
- The point `x = 0` is excluded on purpose: the identity is an equality of continuous functions but
  the division-free form above is only needed on `Set.Ioi 0`, and restricting keeps the proof honest.
- Route: differentiate the series termwise twice (BES1 gives the domination), shift the summation
  index in the two resulting series, and cancel factorials by `Nat.factorial_succ`. Every index shift
  must be exhibited; `ring` alone will not close it.

### BES3 Large-argument asymptotics of `J_0`
- Conclusion:
  `(fun x : ℝ => besselJ 0 x) ~[atTop] (fun x : ℝ => Real.sqrt (2 / (Real.pi * x)) * Real.cos (x - Real.pi / 4))`.
- The right-hand side is fixed by the specification: amplitude `Real.sqrt (2 / (Real.pi * x))`, phase
  `x - Real.pi / 4`. Changing the phase to `x` or dropping `Real.pi / 4` is a different (false)
  statement and will be rejected.
- Route: the integral representation `J_0(x) = (1/π) ∫_0^π cos (x sin θ) dθ` followed by stationary
  phase at `θ = π/2`; the integral representation itself must be proved from BES1, and the
  stationary-phase estimate must be an explicit two-sided bound. Citing DLMF 10.17.3 is not a proof.
- Any attempt to state the asymptotics with `IsBigO` / `IsTheta` instead of `~[atTop]` is a weakened
  statement and is rejected by §7 of `../../../../AppliedAnalysis-Code/AGENTS.md`.

---

## 6. References

- DLMF §10.2 (series), §10.8 (Bessel's equation), §10.17 (large-argument asymptotics)
- Whittaker & Watson, *A Course of Modern Analysis*, §17.2–17.6
- Olver, *Asymptotics and Special Functions*, Ch. 4 (stationary phase)
- Bender & Orszag, *Advanced Mathematical Methods*, Ch. 6.4