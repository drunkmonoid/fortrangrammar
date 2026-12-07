# 150 — Coverage

`build.sh` compiles a one-function module with `--coverage`, runs a test
that calls it with a positive argument and a negative one, and reads the
gcov report. The zero branch is never taken. The script prints the
percentage of counted lines that ran, and the line numbers that did not.

gcov has to be on `PATH`. Without it the script exits 77.

On gfortran 15.2 the report for this file is 85 percent, and the only
unexecuted line is 21, which is `classify = 0`.

The sanitizer recipe in chapter 30 is the other half of this kind of
run: coverage says which source ran, and the sanitizer says whether that
run touched memory it should not have.

## Examples

| File | Topic |
|---|---|
| [01_report/build.sh](01_report/build.sh) | Percentage executed, and the lines that were not |
