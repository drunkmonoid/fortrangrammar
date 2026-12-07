# 118 — Fortran 2018

Compiled with `-std=f2018`. This revision adds assumed rank and
`select rank`, `implicit none (type, external)`, collectives (`co_sum`),
events, `random_init`, and `error stop` inside a pure procedure. An
assumed-rank dummy is the Fortran view of a C descriptor
(`CFI_cdesc_t`, chapter 58).

`form team` is part of the same revision. Under `-fcoarray=single` it
returns before the team runs, so the working example stays in chapter 28
as `@run no`.

`sind` is Fortran 2023. `04_sind.f90` is `@build fail`.

## Examples

| File | Topic |
|---|---|
| [01_assumed_rank.f90](01_assumed_rank.f90) | Assumed rank and `select rank` |
| [02_collectives.f90](02_collectives.f90) | `co_sum` and one event, one image |
| [03_pure_random.f90](03_pure_random.f90) | `random_init`, `error stop` in a pure procedure |
| [04_sind.f90](04_sind.f90) | `sind`, rejected by `-std=f2018` |
