# 149 — Logging

A level, a destination and a prefix, twice. The module version keeps one
threshold for the program: info is dropped, warn is kept. The object
carries its own threshold, so it can record info while the module does
not. Chapter 14 is the comparison between module state and a value you
pass around.

Both write into a character buffer. The program prints the buffers, so
the output does not depend on a log file or on the unit number.

## Examples

| File | Topic |
|---|---|
| [01_log.f90](01_log.f90) | The module line and the object line |
