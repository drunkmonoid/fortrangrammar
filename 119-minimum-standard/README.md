# 119 — Minimum standard

`01_probe/build.sh` compiles every top-level example in chapters 01–30
under `-std=f95`, `f2003`, `f2008`, `f2018` and `f2023`, oldest first,
and prints the first standard that accepts the file. `@build skip` and
`@build fail` are left out. Multi-file examples are left out too: they
are not one translation unit. The compile is `-fsyntax-only`, so a file
can pass here and still need a library at link time.

On gfortran 15 the counts are:

| Standard | Files |
|---|---|
| f95 | 0 |
| f2003 | 0 |
| f2008 | 1 |
| f2018 | 205 |
| f2023 | 4 |

The floor is the house style, not the algorithms. `implicit none (type, external)` is Fortran 2018 syntax, and 205 files use it. Strip that statement and many of them would be older; with it, `-std=f2008` rejects them.

The one `f2008` file is `01-getting-started/04_implicit_typing_trap.f90`. It has no `implicit none` on purpose. What keeps it out of Fortran 95 is the `g0` edit descriptor.

The four `f2023` files are the features gfortran 15 still calls Fortran 2023:

- `03-intrinsic-types/04_logical.f90` — `selected_logical_kind`
- `03-intrinsic-types/06_kind_arrays.f90` — `real16`
- `26-intrinsic-catalog/02_degree_trigonometry.f90` — `sind`
- `28-native-parallelism/03_do_concurrent_reduce.f90` — `do concurrent` `reduce`

Everything marked `@build skip` (templates, `split`, `import, all`, MPI) is absent from the table, so the count is 210 source files, not every file in those directories.
