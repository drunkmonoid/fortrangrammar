# 153 — Vectorisation

Compiled with gfortran 15.2 and

```
-O3 -fopt-info-vec-optimized -fopt-info-vec-missed
```

`01_traversal.f90` reports three vectorised loops. The column-major sum
at line 28 uses 16-byte vectors: the inner index is the one the entries
are stored in. The row-major sum at line 35 uses 8-byte vectors. `sum(a)`
at line 43 uses 16-byte vectors. The fill loop is absent from the report.
It carries a scalar counter, `k = k + 1`, and that dependence is what
keeps it scalar. The arrays are only 3 by 4, so a short trip count is
not the reason the two sums still vectorise.

The notes marked `missed` on that file are the `print` statements. A
write clobbers memory, so the vectoriser will not pull it into a loop.
That is the right outcome.

`02_contiguous_argument.f90` does not vectorise the `reshape` into `a`
at line 22. The note is "more than one data ref in stmt". Line 24, the
strided row passed to `double`, is reported as part of a basic block
vectorised with 8-byte vectors. The rest of the notes on that file are
the `print`.

`02_report/build.sh` repeats the compile and prints how many lines say
`loop vectorized`. That count is not checked. On this compiler it is 3,
and the same run also prints "basic block part vectorized", which the
script does not count.

The program in this chapter prints the checksum of the same traversal,
which is the 78 from chapter 39.

## Examples

| File | Topic |
|---|---|
| [01_checksum.f90](01_checksum.f90) | The sum of the 3×4 array |
| [02_report/build.sh](02_report/build.sh) | How many loops the vectoriser reported |
