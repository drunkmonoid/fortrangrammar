# 139 — Multigrid

A 1-D V-cycle for the Poisson problem of phase 90, `-u'' = 1` on
`(0, 1)` with zero boundary values. Fifteen interior points give grids
of 15, 7, 3 and 1 unknown. Smoothing is weighted Jacobi with
`ω = 2/3`, two passes before restriction and two after the correction.
Restriction is full weighting. The coarse correction is linear
interpolation. The single unknown on the coarsest grid is solved
directly.

Each integer on the first line is the residual norm before that cycle
divided by the norm after it, rounded. The second line is how many
cycles were needed to push the residual under `1e-6`.

## Examples

| File | Topic |
|---|---|
| [01_vcycle.f90](01_vcycle.f90) | Residual reduction per cycle |
