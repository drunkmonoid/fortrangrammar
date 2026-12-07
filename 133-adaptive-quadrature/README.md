# 133 — Adaptive quadrature

Recursive adaptive Simpson on `1 / (1e-6 + x**2)` from -1 to 1. The
exact value is `2000*atan(1000)`. The peak is a few thousandths wide, so
a uniform Simpson rule (phase 45) refines the whole interval.

The acceptance test is the usual one: if the two half-intervals disagree
with the whole interval by at most `15*tol`, keep the Richardson
correction and stop. The depth limit is 24.

The fixed count is the number of evaluations in the panel size that
first meets the tolerance, not the panels that were tried and rejected.
The adaptive count includes every probe, including the ones on branches
that were then refined.

## Examples

| File | Topic |
|---|---|
| [01_adaptive.f90](01_adaptive.f90) | Error flag, evaluation counts, and which used fewer |
