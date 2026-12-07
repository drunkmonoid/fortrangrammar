# 151 — Property tests

`random_seed(put=)` (chapter 24) fixes the stream. Twenty arrays of eight
integers are sorted with the insertion sort from phase 121. The result
has to be ordered, and it has to be a permutation of the input. Twenty
triples of integers from 1 to 6 are added as the rationals from phase
125. Addition has to associate, and the result has to be reduced, with a
positive denominator.

The printed line is the number of cases and the number of failures.

## Examples

| File | Topic |
|---|---|
| [01_properties.f90](01_properties.f90) | Forty cases, and how many failed |
