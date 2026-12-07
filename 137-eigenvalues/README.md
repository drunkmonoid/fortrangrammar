# 137 — Eigenvalues

Power iteration for the largest eigenvalue and inverse iteration for the
smallest. The matrix is diagonal in the first row and column, with the
block `[[2, 1], [1, 2]]` in the corner. That block has eigenvalues 3 and
1, so the spectrum is 5, 3 and 1.

The eigenvector for 1 is `[0, 1, -1]`. The start `[1, 1, 1]` has no
component along it, so inverse iteration is started at `[1, 1, 0]`. Each
inverse step solves with the LU factorisation from phase 136. The
printed numbers are the rounded eigenvalues and the iteration counts.

## Examples

| File | Topic |
|---|---|
| [01_eigen.f90](01_eigen.f90) | Largest and smallest eigenvalues |
