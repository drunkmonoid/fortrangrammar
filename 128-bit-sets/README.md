# 128 — Bit sets

A set is a list of `integer(int64)` words. Bit `i` of word `i/64+1` is
member `i`. `popcnt` is the size. Union and intersection are `ior` and
`iand` on those words.

The sieve stores composites the same way and counts the unset bits from
2 to 9999. That count is the number of primes below 10 000.

## Examples

| File | Topic |
|---|---|
| [01_bits.f90](01_bits.f90) | Insert, remove, union, intersection, and the sieve |
