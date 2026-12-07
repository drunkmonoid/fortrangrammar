# 135 — Stiff ODE

`y' = -1000 (y - cos t)`, started at `y(0) = 1`. The solution stays near
`cos t`. Explicit Euler with step `0.01` multiplies the error by about
`-9` every step, so fifty steps leave the value unbounded. Backward
Euler writes the step as a scalar residual and solves it with Newton.
The residual is linear, so the derivative `1 + 1000 h` finishes the
solve on the first iteration. The loop still looks like the general one.

## Examples

| File | Topic |
|---|---|
| [01_stiff.f90](01_stiff.f90) | Whether each method stayed near the solution |
