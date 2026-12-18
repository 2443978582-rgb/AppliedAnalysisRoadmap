# Area: Differential Equations

- Status: v1 — `SingularPerturbation` and `BoundaryLayer` complete (6 items); `ODESolving` has `ODE1` only
- Maintainer: human-only file. AI is read-only and must not modify anything in this directory
- Corresponding code: `AppliedAnalysis/DifferentialEquations/` in `MathWorld-Code`

Third branch of the Applied Analysis classification: ordinary differential equations, their
**singular perturbations**, and the **boundary-layer analysis** that resolves them.

## Subfields

| Subfield | Status | Items | Code directory |
|----------|--------|-------|----------------|
| [ODESolving](ODESolving/README.md) | v1 — ODE1 implemented; ODE2, ODE3 spec only | 3 | `AppliedAnalysis/DifferentialEquations/ODESolving/` |
| [SingularPerturbation](SingularPerturbation/README.md) | v1 — SP1–SP3 implemented | 3 | `AppliedAnalysis/DifferentialEquations/SingularPerturbation/` |
| [BoundaryLayer](BoundaryLayer/README.md) | v1 — BL1–BL3 implemented | 3 | `AppliedAnalysis/DifferentialEquations/BoundaryLayer/` |

## Reading order

```
ODESolving  ──▶  SingularPerturbation  ──▶  BoundaryLayer
```

`ODESolving` fixes the existence/uniqueness and explicit-solution vocabulary; `SingularPerturbation`
introduces the model problem `ε y'' + y' = 1` with its inner and outer limits; `BoundaryLayer`
re-uses that same model problem and turns the limits into quantitative layer estimates.

## Shared conventions

| Item | Convention |
|------|------------|
| Namespace | `MathWorld.Laplace` (flat, shared with the other areas) |
| Derivative | `HasDerivAt` / `deriv` / `iteratedDeriv` — never a `y'`-style notation |
| Intervals | `Set.Ioo`, `Set.Icc`, `Set.Ioc` explicitly; no implicit "on a neighbourhood" |
| Perturbation parameter | `eps : ℝ` with `0 < eps`, limits taken along `𝓝[>] (0 : ℝ)` |
| Model problem | `singularPerturbationSolution eps t = t - (1 - e^{-t/eps}) / (1 - e^{-1/eps})`, owned by `SingularPerturbation` |
| Naming | `linear_ode_*`, `wronskian_*`, `singularPerturbationSolution_*` |

## Hard acceptance criteria for every PR of this area

- [ ] implements only one item of one subfield checklist (or an inseparable group within one file)
- [ ] no `sorry` / `admit` / `native_decide` / `set_option` / `maxHeartbeats`
- [ ] `#print axioms` contains only `propext` `Classical.choice` `Quot.sound`
- [ ] Mathlib and `.lake/` are unmodified
- [ ] the import in the root file `MathWorld.lean` is updated and `lake build --iofail` passes
- [ ] `../../MathWorldReview/scripts/source-guard.sh MathWorld` passes
- [ ] added ≤ 2000 lines, single file ≤ 1000 lines
- [ ] declaration names, parameter order, and conclusions match the subfield `Suggested.lean` exactly
- [ ] the code file lives in `AppliedAnalysis/DifferentialEquations/<Subfield>/`

## References

- Bender & Orszag, *Advanced Mathematical Methods for Scientists and Engineers*, Ch. 9 (perturbation methods)
- Hinch, *Perturbation Methods*, Ch. 1–2
- Nayfeh, *Perturbation Methods*, Ch. 4 (singular perturbations)
- Hartman, *Ordinary Differential Equations*, Ch. 1–3