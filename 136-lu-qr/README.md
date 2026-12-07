# 136 — LU and QR by hand

Doolittle LU with partial pivoting, then forward and back substitution,
and modified Gram–Schmidt. The matrix is the 4×4 tridiagonal with 2 on
the diagonal and 1 on the off-diagonals. The right-hand side is that
matrix times `[1, 2, 3, 4]`.

Phase 43 asks LAPACK (`dgesv`, and a QR behind `dgels`) for the same
jobs and checks a residual. The loops here are the same arithmetic, with
the pivot search written out. The printed logicals are the residual of
the solve and the departure of `Q^T Q` from `I`.

## Examples

| File | Topic |
|---|---|
| [01_factor.f90](01_factor.f90) | A tiny residual, and an orthogonal `Q` |
