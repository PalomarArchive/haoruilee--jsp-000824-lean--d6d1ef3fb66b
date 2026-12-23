# Third-Party Notices and Attribution

This repository contains an original, clean-room Lean 4 formalization of **JSP-000824**
(Erdős Problem #991: spherical cap equidistribution and quantitative discrepancy bounds for
$n$-point Fekete configurations on $S^2 \subset \mathbb{R}^3$ maximizing $\prod_{i < j} |w_i - w_j|$).

## Upstream Lean Libraries & Verification Tooling

1. **`google-deepmind/formal-papers` (`PaperLib` — minimal vendored slice)**
   - URL: https://github.com/google-deepmind/formal-papers
   - Commit: `91adefe6461210c45db016e24d90cbff62062886`
   - License: Apache License 2.0 (Copyright 2026 Google LLC / The PaperLib contributors)
   - Vendoring: On the `palomar-v4.36.0` branch, the minimal unmodified transitive `PaperLib/`
     closure (14 `.lean` files under `PaperLib/` plus the empty `PaperLib.lean` module root, 0.7 MB) is vendored directly so verification
     does not pull the full `FormalPapers` monorepo (`cslib` / `cslib-frontier`). Key entry
     modules: `PaperLib.Geometry.Sphere.CapArea`, `PaperLib.Geometry.Sphere.CapDiscrepancy`,
     `PaperLib.Geometry.Sphere.SphericalEnergy`, and `PaperLib.Geometry.Sphere.VoronoiComparison`.

2. **`TauCetiProject/TauCeti`** (pinned directly via Lake)
   - URL: https://github.com/TauCetiProject/TauCeti
   - Revision: `v4.36.0` (`d91980bdc255e6e50506be147ad9bcb88eb9fcc0`)
   - License: Apache License 2.0
   - Used for the rotation-invariant uniform probability measure on unit spheres and its 1D Beta
     coordinate projection (`TauCeti.Probability.uniformSphereMeasure`,
     `TauCeti.Probability.map_inner_uniformSphereMeasure`).

3. **`leanprover-community/mathlib4`** (pinned directly via Lake)
   - URL: https://github.com/leanprover-community/mathlib4
   - Revision: `v4.36.0` (`fc4f59e577feb1a4956671bc04ac18aaaf8cd842`)
   - License: Apache License 2.0
   - Used for real/complex analysis, Jensen's circle-average formula
     (`Mathlib.Analysis.Complex.JensenFormula`), Hausdorff/Bochner integration, calculus, and
     asymptotics.

## Mathematical Sources Credited

- **Paul Erdős**, *Problems and results on diophantine approximations*, Compositio Mathematica,
  Vol. 16 (1964), pp. 52–65 (`[Er64b]`), recorded as Problem #991 at
  [erdosproblems.com/991](https://www.erdosproblems.com/991).
- **Johann S. Brauchart**, *Optimal logarithmic energy points on the unit sphere*, Mathematics of
  Computation, Vol. 77, No. 263 (2008), pp. 1599–1613 (`[Br08]`,
  https://doi.org/10.1090/S0025-5718-08-02085-1).
- **Thomas Wolff**, unpublished lecture notes proving the $O(n^{2/3})$ spherical cap discrepancy
  bound for logarithmic Fekete points on $S^2$ (cited in `[MaMa21]` and at
  [erdosproblems.com/991](https://www.erdosproblems.com/991)).
- **Jordi Marzo and Albert Mas**, *Discrepancy of minimal Riesz energy points*, Constructive
  Approximation, Vol. 54 (2021), pp. 473–506 (`[MaMa21]`,
  https://doi.org/10.1007/s00365-021-09534-5).

### Vendored `TauCeti` Minimal Slice (`palomar-v4.36.0`)

- **Source**: `https://github.com/TauCetiProject/TauCeti` at commit `d91980bdc255e6e50506be147ad9bcb88eb9fcc0`
- **License**: Apache License 2.0 (full license text copied to `licenses/TauCeti-Apache-2.0.txt`)
- **Scope**: **299** unmodified `.lean` files forming the exact transitive `TauCeti` import closure of `Solution` / `JSP000824` / `verification.SemanticBridge` (eliminating the full 33,922-file `TauCeti` repository dependency).
