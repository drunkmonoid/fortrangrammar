# 144 — Matrix type

A dense matrix owns an allocatable array. Multiplication checks the
inner dimensions and returns a status when they differ. A conforming
product is compared with intrinsic `matmul`. The entries are integers,
so the comparison does not depend on rounding.

`+` and `transpose` are the same shape of operation. The product is the
one the check is about, because that is where a shape error is silent
if you index it by hand.

## Examples

| File | Topic |
|---|---|
| [01_matrix.f90](01_matrix.f90) | A product that matches, and a shape that does not |
