# Area: Asymptotic Expansions

- Status: v4 — `WatsonLemma`, `TaylorRemainder`, `StirlingFormula` implemented; `GammaAsymptotics` spec only
- Maintainer: human-only file. AI is read-only and must not modify anything in this directory
- Corresponding code: `AppliedAnalysis/AsymptoticExpansions/` in the `AppliedAnalysis-Code` repository

Second branch of the Applied Analysis classification: the **general machinery** that turns local
information about a function into an asymptotic expansion (Taylor remainder, Watson's lemma) and the
standard expansions that come out of it (Stirling, Gamma).

## Subfields

| Subfield | Status | Items | Code directory |
|----------|--------|-------|----------------|
| [TaylorRemainder](TaylorRemainder/README.md) | v4 — B4, B5 implemented; TR1 spec only | 3 | `AppliedAnalysis/AsymptoticExpansions/TaylorRemainder/` |
| [WatsonLemma](WatsonLemma/README.md) | v4 — A5, B3 implemented | 2 | `AppliedAnalysis/AsymptoticExpansions/WatsonLemma/` |
| [StirlingFormula](StirlingFormula/README.md) | v4 — A9, A10 implemented | 2 | `AppliedAnalysis/AsymptoticExpansions/StirlingFormula/` |
| [GammaAsymptotics](GammaAsymptotics/README.md) | v0 — spec only, no code yet | 3 | not created yet |

## Reading order

```
TaylorRemainder  ──▶  WatsonLemma  ──▶  StirlingFormula  ──▶  GammaAsymptotics
```

`TaylorRemainder` supplies the error control every later subfield uses; `WatsonLemma` feeds
`StirlingFormula` (via the Euler–Maclaurin/Laplace route chosen at implementation time), and
`GammaAsymptotics` is the continuous-parameter version of Stirling. Imports follow this direction
only.

## Shared conventions

| Item | Convention |
|------|------------|
| Namespace | `AppliedAnalysis.Laplace` (flat, shared with the other areas) |
| Expansion order | an error of order `λ^{-(n+1)}` is written `=O[atTop] (fun λ => 1 / λ ^ (n + 1))` |
| Relative error | `(f λ / g λ) - 1 =O[atTop] (fun λ => 1 / λ ^ n)` — never `f - g =O[atTop] …` when the *relative* order is meant |
| Equivalence | `~[atTop]` only when both sides are eventually nonzero; the nonzero side must be proved |
| Naming | `taylor_*`, `watson_*`, `laplace_leading_boundary_*`, `stirling_*`, `log_factorial_*`, `gamma_*` |

## Hard acceptance criteria for every PR of this area

- [ ] implements only one item of one subfield checklist (or an inseparable group within one file)
- [ ] no `sorry` / `admit` / `native_decide` / `set_option` / `maxHeartbeats`
- [ ] `#print axioms` contains only `propext` `Classical.choice` `Quot.sound`
- [ ] Mathlib and `.lake/` are unmodified
- [ ] the import in the root file `AppliedAnalysis.lean` is updated and `lake build --iofail` passes
- [ ] `../../AppliedAnalysisReview/scripts/source-guard.sh AppliedAnalysis` passes
- [ ] added ≤ 2000 lines, single file ≤ 1000 lines
- [ ] declaration names, parameter order, and conclusions match the subfield `Suggested.lean` exactly
- [ ] the code file lives in `AppliedAnalysis/AsymptoticExpansions/<Subfield>/`

## References

- Bender & Orszag, *Advanced Mathematical Methods for Scientists and Engineers*, Ch. 6–8
- de Bruijn, *Asymptotic Methods in Analysis*, Ch. 4–6
- Olver, *Asymptotics and Special Functions*, Ch. 3–4
- DLMF §5.11 (Gamma function asymptotics)