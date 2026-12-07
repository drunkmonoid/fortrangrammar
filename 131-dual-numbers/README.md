# 131 — Dual numbers

A dual number carries a value and a derivative. `+` and `*` implement the
sum rule and the product rule, and elemental `sin`, `exp` and `log`
extend the intrinsics.

`x**2 + 3x + 1` at `x = 2` has derivative 7, with no rounding. The
derivative of `sin(exp(x))` at 0 is `cos(1)`, checked to `1e-12`.

## Examples

| File | Topic |
|---|---|
| [01_dual.f90](01_dual.f90) | A polynomial and a composite function |
