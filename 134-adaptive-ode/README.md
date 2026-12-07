# 134 — Adaptive ODE

Bogacki–Shampine, the embedded 3(2) pair. The third-order value is the
step that is kept. The difference from the second-order value is the
error estimate, and the next step grows or shrinks with that estimate.

`y' = -y` is integrated to 1, where the solution is `exp(-1)`. The orbit
`x' = v`, `v' = -x` starts at `(1, 0)` and runs for one period. A rejected
step does not change the state.

## Examples

| File | Topic |
|---|---|
| [01_rk.f90](01_rk.f90) | Accepted steps, rejected steps, and the error flag |
