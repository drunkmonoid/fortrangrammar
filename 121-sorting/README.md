# 121 — Sorting

Insertion sort, a top-down merge sort with a work array, quicksort with a
median-of-three pivot, and a stable insertion sort over indices. All four
see `[3, 1, 2, 1, 5, 4]`. The two equal keys are at positions 2 and 4;
the index sort keeps that order.

gfortran 15 still requires `recursive` on a procedure that calls itself,
including these sorts.

## Examples

| File | Topic |
|---|---|
| [01_sorts.f90](01_sorts.f90) | Four sorts, one array |
