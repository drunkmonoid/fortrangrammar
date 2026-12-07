# 120 — One program, five revisions

One sample, four lines of output, five times. The values are 2, 4, 4, 6.
The mean is 4 and the population variance is 2. Each value is written to
a scratch unit and binned on the way back in: at most 2, at most 4, and
the rest, so the histogram is 1 2 1.

| File | Standard | What changed |
|---|---|---|
| [01_f77.f](01_f77.f) | `-std=legacy` | Fixed form, labelled `do`, no module. There is no `-std=f77` |
| [02_f90.f90](02_f90.f90) | `-std=f95` | Free form, a module, `sum`, `(/ /)` |
| [03_f2003.f90](03_f2003.f90) | `-std=f2003` | A derived type with an allocatable component and a type-bound `report` |
| [04_f2008.f90](04_f2008.f90) | `-std=f2008` | `newunit`, `block`, `do concurrent` over the bins |
| [05_f2018.f90](05_f2018.f90) | `-std=f2018` | `implicit none (type, external)`, and `error stop` in a pure function |

## Examples

| File | Topic |
|---|---|
| [01_f77.f](01_f77.f) | Fixed form |
| [02_f90.f90](02_f90.f90) | A module and array expressions |
| [03_f2003.f90](03_f2003.f90) | A type-bound procedure |
| [04_f2008.f90](04_f2008.f90) | `block` and `do concurrent` |
| [05_f2018.f90](05_f2018.f90) | The 2018 `implicit none` |
