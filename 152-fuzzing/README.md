# 152 — Fuzzing

`build.sh` takes the module out of `83-lexer/01_lexer.f90` and feeds it
2000 strings. Each string is zero to eight bytes from the phase 97
generator, seed 1. The length is taken from the high byte. The low bits
of that modulus have a short cycle, and a length taken from them is the
same for every string. `tokenize` has to return a status. This seed
accepts 332 strings and rejects 1668.

A sanitizer run is the same program with the flags from chapter 30,
`-fsanitize=address,undefined`, added to `FFLAGS`. This chapter does not
pass those flags itself: the default `check_all.sh` flags already include
`-fcheck=all`.

## Examples

| File | Topic |
|---|---|
| [01_fuzz/build.sh](01_fuzz/build.sh) | Accepted and rejected strings |
