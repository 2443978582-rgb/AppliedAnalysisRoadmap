# AppliedAnalysisRoadmap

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
AppliedAnalysisRoadmap  ──(read)──▶  AppliedAnalysis-Code  ──(checked by)──▶  AppliedAnalysisReview
```

## Layout

```
AppliedAnalysisRoadmap/
├── README.md              # this file: rules and index
├── CONTRIBUTING.md        # how to write a spec item
├── <Area>/                # one directory per mathematical area
│   ├── README.md          #   scope, conventions, delivery checklist, acceptance criteria
│   └── Suggested.lean     #   authoritative signatures (with `sorry`, not built)
├── rubrics/               # adversarial review criteria (human judgement)
└── _template/             # copy this to start a new area
```

## Areas

| Area | Status | Items | Code in |
|------|--------|-------|---------|
| [LaplaceMethod](LaplaceMethod/README.md) | v4 — implemented | 15 (A1–A10, B1–B5) | `AppliedAnalysis/` — 7 subfield directories |

## Rules

1. **One item, one signature.** Every checklist row has exactly one authoritative declaration in `Suggested.lean` (or an explicitly inseparable group within one file).
2. **`Suggested.lean` wins.** If `README.md` and `Suggested.lean` disagree, the `Suggested.lean` signature is the contract; fix the prose in a separate PR.
3. **No retro-spec.** Do not rewrite a spec to match code that was already written the wrong way. Reject the code instead.
4. **Out of scope is out of scope.** Each area lists explicit non-goals; "while we are at it" additions are rejected in review.
5. **Every item is checkable.** A row without a concrete statement shape, an acceptance criterion, and a file target is not a deliverable yet.
