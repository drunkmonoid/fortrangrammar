# 140 — Units of measure

`metres`, `seconds` and `metres_per_second` are different types. The only
operator defined here is length divided by time. Ten metres over two
seconds is five metres per second.

`02_add.f90` adds a length to a time. Nothing defines that operator, so
the file is `@build fail`.

## Examples

| File | Topic |
|---|---|
| [01_speed.f90](01_speed.f90) | A division that is a speed |
| [02_add.f90](02_add.f90) | Metres plus seconds, rejected |
