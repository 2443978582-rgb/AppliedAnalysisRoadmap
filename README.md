# MathWorldRoadmap

Human-owned specifications for the AppliedAnalysis formalization project — **the only place where "what to prove" is decided**.

AI reads this repository and implements; it never edits it. Review rules (`rubrics/`) live here too, because they are human judgement, not mechanical automation.

## Relationship to the other repositories

| Repository | Content | Owner |
|------------|---------|-------|
| [AppliedAnalysis-Code](https://github.com/2443978582-rgb/AppliedAnalysis-Code) | Lean 4 proof code | AI writes, human reviews |
| `AppliedAnalysisRoadmap` (this one) | Markdown roadmap, target signatures, rubrics | human |
| [AppliedAnalysisReview](https://github.com/2443978582-rgb/AppliedAnalysisReview) | guard scripts, CI configuration | infrastructure |

The dependency direction is one-way and must stay that way:

```
MathWorldRoadmap  ──(read)──▶  MathWorld-Code  ──(checked by)──▶  MathWorldReview
```

## Layout

```
AppliedAnalysisRoadmap/
├── README.md              # this file: rules and index
├── CONTRIBUTING.md        # how to write a spec item
├── <Area>/                # one directory per mathematical area (4 of them)
│   ├── README.md          #   area scope, conventions, per-area acceptance criteria
│   └── <Subfield>/        #   one directory per subfield; the directory name IS the subfield name
│       ├── README.md      #     scope, delivery checklist, per-item acceptance details
│       └── Suggested.lean #     authoritative signatures (with `sorry`, not built)
├── rubrics/               # adversarial review criteria (human judgement)
└── _template/             # copy this to start a new area / subfield
```

Two levels, never three: an area directory contains only `README.md` and subfield directories; a
subfield directory contains exactly one `README.md` and one `Suggested.lean`. Material inside a
subfield is organized by *item* (one checklist row ⇄ one file in the code repository), not by a
further directory level.

## Areas

The areas follow the uploaded classification figure: the four branches of
«3. 应用分析 / Applied Analysis» plus «6. 概率论与数理统计 / Probability & Statistics». Every subfield
of the figure has its own directory; the ones that had no code yet are specified here first and
implemented later.

| Area | Subfields | Status | Items | Code in |
|------|-----------|--------|-------|---------|
| [LaplaceMethod](AppliedAnalysis/LaplaceMethod/README.md) | ElementaryIntegrals, LaplaceAsymptotics, LargeDeviations | v5 — 2 of 3 subfields implemented | 15 | `AppliedAnalysis/LaplaceMethod/` |
| [AsymptoticExpansions](AppliedAnalysis/AsymptoticExpansions/README.md) | TaylorRemainder, WatsonLemma, StirlingFormula, GammaAsymptotics | v4 — 3 of 4 subfields implemented | 10 | `AppliedAnalysis/AsymptoticExpansions/` |
| [DifferentialEquations](AppliedAnalysis/DifferentialEquations/README.md) | ODESolving, SingularPerturbation, BoundaryLayer | v0 — spec only, no code yet | 9 | not created yet |
| [SpecialFunctions](AppliedAnalysis/SpecialFunctions/README.md) | Bessel, Legendre, Hypergeometric | v0 — spec only, no code yet | 9 | not created yet |
| [Probability&Statistics](AppliedAnalysis/Probability&Statistics/README.md) | ProbabilitySpace, LimitTheorems, StatisticalInference | v0 — spec only, no code yet | 10 | not created yet |

Old item identifiers (`A1`–`A11`, `B1`–`B5`) are kept as-is for traceability and now live in the
subfield directories listed above; new subfields use short prefixes (`EI`, `LD`, `TR`, `GA`, `ODE`,
`SP`, `BL`, `BES`, `LEG`, `HGF`, `PS`, `LT`, `SI`).

## Rules

1. **One item, one signature.** Every checklist row has exactly one authoritative declaration in `Suggested.lean` (or an explicitly inseparable group within one file).
2. **`Suggested.lean` wins.** If `README.md` and `Suggested.lean` disagree, the `Suggested.lean` signature is the contract; fix the prose in a separate PR.
3. **No retro-spec.** Do not rewrite a spec to match code that was already written the wrong way. Reject the code instead.
4. **Out of scope is out of scope.** Each area lists explicit non-goals; "while we are at it" additions are rejected in review.
5. **Every item is checkable.** A row without a concrete statement shape, an acceptance criterion, and a file target is not a deliverable yet.
