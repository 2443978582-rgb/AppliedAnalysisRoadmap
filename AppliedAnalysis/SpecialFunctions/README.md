# Area: Special Functions

- Status: v1 — one item per subfield implemented (`BES1`, `LEG1`, `HGF1`); 3 of 9 items overall
- Maintainer: human-only file. AI is read-only and must not modify anything in this directory
- Corresponding code: `AppliedAnalysis/SpecialFunctions/` in `MathWorld-Code`

Fourth branch of the Applied Analysis classification: the classical special functions that the
asymptotic methods of the other three areas are applied to.

## Subfields

| Subfield | Status | Items | Code directory |
|----------|--------|-------|----------------|
| [Bessel](Bessel/README.md) | v1 — BES1 implemented; BES2, BES3 spec only | 3 | `AppliedAnalysis/SpecialFunctions/Bessel/` |
| [Legendre](Legendre/README.md) | v1 — LEG1 implemented; LEG2, LEG3 spec only | 3 | `AppliedAnalysis/SpecialFunctions/Legendre/` |
| [Hypergeometric](Hypergeometric/README.md) | v1 — HGF1 implemented; HGF2, HGF3 spec only | 3 | `AppliedAnalysis/SpecialFunctions/Hypergeometric/` |

## Reading order

```
Hypergeometric  ──▶  Bessel
                 └─▶  Legendre
```

`Hypergeometric` supplies the series and the Gauss summation; `Bessel` and `Legendre` are independent
of each other and both may cite it. Only the direction `Hypergeometric → {Bessel, Legendre}` is
allowed for imports.

## Shared conventions

| Item | Convention |
|------|------------|
| Namespace | `MathWorld.Laplace` (flat, shared with the other areas) |
| Definition | a special function is defined here only when Mathlib has no usable version; otherwise Mathlib's is used and the item becomes an interface lemma |
| Series | `∑' n : ℕ, …` (`tsum`), with an explicit `Summable`/`HasSum` convergence item |
| Equations | stated with `iteratedDeriv 2` and `deriv`, not with a `y''`-style notation |
| Asymptotics | `~[atTop]`, with the oscillatory factor carried explicitly (no "up to a phase" shortcuts) |
| Naming | `besselJ`, `legendrePoly`, `ordinaryHypergeometric` (imported), `…_asymptotic`, `…_ode` |

## Available in Mathlib (checked in the pinned version of this repository)

| Object | Status in Mathlib | Consequence |
|--------|-------------------|-------------|
| hypergeometric `₂F₁` | `ordinaryHypergeometric` in `Mathlib.Analysis.SpecialFunctions.OrdinaryHypergeometric` (top-level name, no namespace) | use it, do not redefine the series as the primary object |
| Legendre polynomials | `Polynomial.shiftedLegendre` in `Mathlib.RingTheory.Polynomial.ShiftedLegendre` | available, but Rodrigues-form statements still need their own lemma |
| Bessel functions | **absent** | `besselJ` must be defined in this repository |
| Gamma | `Real.Gamma` (see `AsymptoticExpansions/GammaAsymptotics`) | use it |

## Hard acceptance criteria for every PR of this area

- [ ] implements only one item of one subfield checklist (or an inseparable group within one file)
- [ ] no `sorry` / `admit` / `native_decide` / `set_option` / `maxHeartbeats`
- [ ] `#print axioms` contains only `propext` `Classical.choice` `Quot.sound`
- [ ] Mathlib and `.lake/` are unmodified
- [ ] the import in the root file `MathWorld.lean` is updated and `lake build --iofail` passes
- [ ] `../../MathWorldReview/scripts/source-guard.sh MathWorld` passes
- [ ] added ≤ 2000 lines, single file ≤ 1000 lines
- [ ] declaration names, parameter order, and conclusions match the subfield `Suggested.lean` exactly
- [ ] the code file lives in `AppliedAnalysis/SpecialFunctions/<Subfield>/`

## References

- DLMF Ch. 10 (Bessel), Ch. 14 (Legendre), Ch. 15 (hypergeometric)
- Whittaker & Watson, *A Course of Modern Analysis*, Ch. 14–17
- Olver, *Asymptotics and Special Functions*, Ch. 6–7