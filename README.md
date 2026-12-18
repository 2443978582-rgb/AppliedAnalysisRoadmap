# MathWorldRoadmap

Human-owned specifications for the MathWorld formalization project — **the only place where "what to prove" is decided**.

AI reads this repository and implements; it never edits it. Review rules (`rubrics/`) live here too, because they are human judgement, not mechanical automation.

## Relationship to the other repositories

| Repository | Content | Owner |
|------------|---------|-------|
| [MathWorld-Code](https://github.com/2443978582-rgb/MathWorld-Code) | Lean 4 proof code | AI writes, human reviews |
| `MathWorldRoadmap` (this one) | Markdown roadmap, target signatures, rubrics | human |
| [MathWorldReview](https://github.com/2443978582-rgb/MathWorldReview) | guard scripts, CI configuration | infrastructure |

The dependency direction is one-way and must stay that way:

```
MathWorldRoadmap  ──(read)──▶  MathWorld-Code  ──(checked by)──▶  MathWorldReview
```

## Layout

```
MathWorldRoadmap/
├── README.md              # this file: rules and index
├── CONTRIBUTING.md        # how to write a spec item
├── AppliedAnalysis/       # areas 1–4 of «3. 应用分析 / Applied Analysis»
│   └── <Area>/            #   one directory per area
│       └── <Subfield>/    #   one directory per subfield; the name IS the subfield name
│           ├── README.md      # scope, delivery checklist, per-item acceptance details
│           └── Suggested.lean # authoritative signatures (with `sorry`, not built)
├── ProbabilityStatistics/ # area 5 («6. 概率论与数理统计»), no area wrapper directory
│   └── <Subfield>/        #   README.md + Suggested.lean
├── rubrics/               # adversarial review criteria (human judgement)
└── _template/             # copy this to start a new area / subfield
```

Never deeper than an area: an area directory contains only `README.md` and subfield directories; a
subfield directory contains exactly one `README.md` and one `Suggested.lean`. Areas 1–4 are grouped
under `AppliedAnalysis/`, area 5 sits at the root; the grouping directory itself holds no files. Material inside a
subfield is organized by *item* (one checklist row ⇄ one file in the code repository), not by a
further directory level.

## Areas

The areas follow the uploaded classification figure: the four branches of
«3. 应用分析 / Applied Analysis» plus «6. 概率论与数理统计 / Probability & Statistics». Every subfield
of the figure has its own directory; the ones that had no code yet are specified here first and
implemented later.

| Area | Subfields | Status | Items | Code in |
|------|-----------|--------|-------|---------|
| [LaplaceMethod](AppliedAnalysis/LaplaceMethod/README.md) | ElementaryIntegrals, LaplaceAsymptotics, LargeDeviations | v6 — 14 of 15 items implemented (`EI2` pending) | 15 | `AppliedAnalysis/LaplaceMethod/` |
| [AsymptoticExpansions](AppliedAnalysis/AsymptoticExpansions/README.md) | TaylorRemainder, WatsonLemma, StirlingFormula, GammaAsymptotics | v5 — all 4 subfields implemented (10 of 10) | 10 | `AppliedAnalysis/AsymptoticExpansions/` |
| [DifferentialEquations](AppliedAnalysis/DifferentialEquations/README.md) | ODESolving, SingularPerturbation, BoundaryLayer | v1 — 7 of 9 items implemented | 9 | `AppliedAnalysis/DifferentialEquations/` |
| [SpecialFunctions](AppliedAnalysis/SpecialFunctions/README.md) | Bessel, Legendre, Hypergeometric | v1 — 3 of 9 items implemented (one per subfield) | 9 | `AppliedAnalysis/SpecialFunctions/` |
| [ProbabilityStatistics](ProbabilityStatistics/README.md) | ProbabilitySpace, LimitTheorems, StatisticalInference | v1 — all 3 subfields implemented (10 of 10) | 10 | `ProbabilityStatistics/` |

Old item identifiers (`A1`–`A11`, `B1`–`B5`) are kept as-is for traceability and now live in the
subfield directories listed above; new subfields use short prefixes (`EI`, `LD`, `TR`, `GA`, `ODE`,
`SP`, `BL`, `BES`, `LEG`, `HGF`, `PS`, `LT`, `SI`).

## Rules

1. **One item, one signature.** Every checklist row has exactly one authoritative declaration in `Suggested.lean` (or an explicitly inseparable group within one file).
2. **`Suggested.lean` wins.** If `README.md` and `Suggested.lean` disagree, the `Suggested.lean` signature is the contract; fix the prose in a separate PR.
3. **No retro-spec.** Do not rewrite a spec to match code that was already written the wrong way. Reject the code instead.
4. **Out of scope is out of scope.** Each area lists explicit non-goals; "while we are at it" additions are rejected in review.
5. **Every item is checkable.** A row without a concrete statement shape, an acceptance criterion, and a file target is not a deliverable yet.
