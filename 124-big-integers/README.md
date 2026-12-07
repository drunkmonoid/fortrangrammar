# 124 — Big integers

Non-negative integers as base-10⁹ limbs in an allocatable `int64` array,
least significant limb first. Addition is what turns 999999999 + 1
into a new limb. Multiplication by a small integer builds 30! and 2¹⁰⁰,
and the schoolbook product checks 2⁵⁰ × 2⁵⁰ against 2¹⁰⁰.

A single limb product is at most 10¹⁸, which still fits in a signed
64-bit integer, so the carry does not need a wider type.

## Examples

| File | Topic |
|---|---|
| [01_big.f90](01_big.f90) | 30! and 2¹⁰⁰ |
