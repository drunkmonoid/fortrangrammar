# 125 — Rationals

`type(rational)` keeps an `int64` numerator and denominator. `gcd`
normalises every result, and a negative sign stays on the numerator.
`+`, `-`, `*`, `/`, `==` and `<` are type-bound generics (chapter 19).

The harmonic sum 1 + 1/2 + … + 1/10 is 7381/2520.

## Examples

| File | Topic |
|---|---|
| [01_rational.f90](01_rational.f90) | The exact sum of 1/k |
