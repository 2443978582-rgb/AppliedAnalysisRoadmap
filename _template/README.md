# Subfield: <Subfield name> (<中文名>)

- Status: v0 (draft — no item implemented)
- Maintainer: human-only file. AI is read-only and must not modify anything in this directory
- Parent area: [<Area name>](../README.md)
- Corresponding code: `AppliedAnalysis/<Area>/<Subfield>/` (to be created on first implementation PR)

---

## 1. Scope

One paragraph: which mathematical tools this subfield formalizes, and why they belong together.

- bullet list of what is included
- keep each bullet coarse; details go into section 5

**Out of scope** (do not do these incidentally):

- …

---

## 2. Notation and conventions

```
<the central definition, written in Lean-like notation>
```

| Item | Convention |
|------|------------|
| … | … |

Hard requirements: any structural constraint the implementer must respect (naming conventions, banned tricks, mandated proof style).

---

## 3. Available Mathlib foundations

| Capability | Location |
|------------|----------|
| … | `Mathlib.…` |

If a target theorem already exists in Mathlib, say so here: **do not reprove it**; downgrade the item to a corollary in the PR.

---

## 4. Delivery checklist

| # | Target | File | Main declarations | Difficulty |
|---|--------|------|-------------------|------------|
| A1 | … | `AppliedAnalysis/<Area>/<Subfield>/Defs.lean` | `…` | L1 |

> Authoritative signatures are in `Suggested.lean`; if the two disagree, `Suggested.lean` wins, and open a PR to fix this file.

---

## 5. Per-item acceptance details

### A1 <title>

- exact conclusion shape
- hypotheses that may not be strengthened or weakened
- permitted proof route, if unique
- the traps a reviewer should check

---

## 6. Hard acceptance criteria for every PR

- [ ] implements only one item of the checklist (or an inseparable group within the same file)
- [ ] no `sorry` / `admit` / `native_decide` / `set_option` / `maxHeartbeats`
- [ ] `#print axioms` contains only `propext` `Classical.choice` `Quot.sound`
- [ ] Mathlib and `.lake/` are unmodified
- [ ] the import in the root file `AppliedAnalysis.lean` is updated and `lake build --iofail` passes
- [ ] `../AppliedAnalysisReview/scripts/source-guard.sh AppliedAnalysis` passes
- [ ] added ≤ 2000 lines, single file ≤ 1000
- [ ] declaration names match `Suggested.lean` exactly
- [ ] the code file lives in `AppliedAnalysis/<Area>/<Subfield>/`

---

## 7. References

- …
