# Independent Multi-Kernel Verification Report — JSP-000824

## Summary

At immutable Proof Commit A **`c447055b006b0f7b46275cf8eb841e2f7898a909`** (`https://github.com/haoruilee/jsp-000824-lean`, release [`v1.0.0-proof`](https://github.com/haoruilee/jsp-000824-lean/releases/tag/v1.0.0-proof)), the exported transitive proof cone for `JSP000824.Main` was independently typechecked and accepted by **three distinct Lean 4 kernels** under the three standard Lean axioms `["propext", "Classical.choice", "Quot.sound"]` only:

1. **Lean 4 kernel (`leanprover/lean4:v4.36.0`)**: clean-source build + `lake env lean --trust=0 -DwarningAsError=true` + `lake exe axioms` + `skills/lean-verify/scripts/audit.py` (`exit 0`, `standard_axioms_only`).
2. **`con-ron --verified`** (independent formally verified Rust kernel bundled with Lean `v4.36.0` and used as Palomar Registry's mandatory second kernel): **`con-ron: accepted 61077 declarations (--verified)`** (`exit 0`, `17.5s`).
3. **`nanoda_bin 0.4.17`** (independent Rust kernel with `unpermitted_axiom_hard_error: true`, `permitted_axioms: ["propext", "Classical.choice", "Quot.sound"]`): **`Checked 63260 declarations with no typechecker errors, 1 pretty printer errors: [`** (`exit 0`, `28.9s`).

*(Note: this report is committed on `main` after Proof Commit A `c447055b006b0f7b46275cf8eb841e2f7898a909`; zero proof, manifest, or build files have changed since `c447055b006b0f7b46275cf8eb841e2f7898a909`.)*

## Audited Target Declarations

- `Erdos991.erdos_991`
- `Erdos991.erdos_991_brauchart`
- `Erdos991.erdos_991_two_thirds_log`
- `JSP000824.exists_isMaxDistProdFinset`

## Export Provenance & Reproduction Commands

- **Proof Commit A**: `c447055b006b0f7b46275cf8eb841e2f7898a909`
- **Export command**: `lake env leanexport JSP000824.Main -- Erdos991.erdos_991 Erdos991.erdos_991_brauchart Erdos991.erdos_991_two_thirds_log JSP000824.exists_isMaxDistProdFinset > /tmp/JSP-000824.ndjson`
- **Export size**: `450.5 MiB`
- **Export SHA-256**: `743beae04f77e793ae92bb54255d7e85e276f854eadfcb1a29850e533d573dee`
- **Verification date**: `2026-12-18` (UTC)

### `con-ron --verified`
```bash
con-ron --verified --jobs=8 /tmp/JSP-000824.ndjson
```
Output (`exit 0`, `17.5s`):
```text
con-ron: accepted 61077 declarations (--verified)

con-ron: 1 inductive blocks modelled in-process: Lean.Syntax (30 generated records, checked by the fold as declarations and not counted as records of the file)
```

### `nanoda_bin 0.4.17`
```bash
nanoda_bin nanoda_config.json
```
(`permitted_axioms: ["propext", "Classical.choice", "Quot.sound"]`, `unpermitted_axiom_hard_error: true`, `nat_extension: true`, `string_extension: true`)

Output (`exit 0`, `28.9s`):
```text
Checked 63260 declarations with no typechecker errors, 1 pretty printer errors: [
    "Unable to print axioms",
]
```
