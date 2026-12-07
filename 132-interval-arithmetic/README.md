# 132 — Interval arithmetic

`+` and `*` round the lower endpoint down and the upper endpoint up with
`ieee_set_rounding_mode` (chapter 25). The mode is set inside the
operator, because a procedure restores the mode on return. `ieee_rint` is
not used.

The value being summed is not the literal `0.1_real64`. That literal is
already one rounding of a tenth. The program builds the tenth as `1/10`
in both directed modes, so the interval contains the real number, and
adds it ten times.

## Examples

| File | Topic |
|---|---|
| [01_interval.f90](01_interval.f90) | Ten tenths, and whether the interval contains 1 |
