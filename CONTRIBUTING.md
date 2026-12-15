# Contributing a specification

This repository is **human-only**. AI agents may read it, never write it. That is the whole point: the specification must not be authored by the same party that implements it.

## 1. Add an area or a subfield

The layout is exactly two levels: `<Area>/<Subfield>/{README.md,Suggested.lean}`.

- **New area**: create `<Area>/README.md` (scope, subfield table, conventions, area-wide acceptance
  criteria) and add a row to the "Areas" table in the top-level `README.md`. An area directory holds
  no `Suggested.lean` of its own.
- **New subfield**:
  ```bash
  cp -r _template <Area>/MySubfield
  ```
  then fill in `<Area>/MySubfield/README.md` and `<Area>/MySubfield/Suggested.lean` using sections
  1–7 of the template, and add a row to the "Subfields" table of `<Area>/README.md`.

`_template/` is therefore the *subfield* template, not the area template.

## 2. Write the delivery checklist

Each row of the checklist must contain:

| Column | Requirement |
|--------|-------------|
| `#` | stable item id (`A1`, `B2`, …). Never renumber after implementation has started |
| Target | one sentence, the mathematical statement — not the proof strategy |
| File | exact path under `AppliedAnalysis/`, so one item never spans two files |
| Main declarations | the fully qualified names, matching `Suggested.lean` |
| Difficulty | `L1`–`L5`, used only for planning |

A row is ready for implementation only when all five columns are filled and the corresponding declaration exists in `Suggested.lean`.

## 3. Pin the signatures

`Suggested.lean` is the contract. Inside it:

- the file starts with `import` lines for exactly the Mathlib modules the signatures need;
- every declaration is `theorem … := by sorry` (or a `noncomputable def`) — the `sorry` is deliberate: this file only fixes interfaces and is **not** part of any build;
- names, parameter order, and conclusions are final; the implementer copies them verbatim;
- comment blocks (`/-! ## A1 … -/`) mirror the checklist groups.

## 4. Acceptance criteria

Every item needs, in prose:

- the exact conclusion shape (which asymptotic notation, which side is divided by which);
- the hypotheses that must **not** be strengthened or weakened, and why each one is there;
- the permitted proof route, if there is exactly one acceptable route (e.g. "must be derived from A9");
- the specific traps a reviewer should look for.

## 5. Review flow

1. **Spec PR** (this repository): adds or edits an item. Reviewed by a human.
2. **Implementation PR** (AppliedAnalysis): implements exactly one item, references the item id, and self-checks with `lake build --iofail` plus the guards from `AppliedAnalysisReview`.
3. **Adversarial review** (per `rubrics/`): default verdict is BLOCK; approval requires that no defect could be found.

A spec change requested after an implementation PR was opened means the implementation PR is closed, not patched.

## 6. Definition of done for an item

- [ ] the declaration appears in `Suggested.lean` with the final signature
- [ ] the checklist row exists with file target and main declarations
- [ ] the per-item acceptance section states the conclusion shape and the traps
- [ ] the area's status line in its `README.md` is updated when the item is merged in `AppliedAnalysis-Code`
