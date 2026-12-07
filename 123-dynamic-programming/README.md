# 123 — Dynamic programming

Longest common subsequence and Levenshtein distance, both by filling a
table. `kitten` and `sitting` share `ittn` (length 4) and differ by 3
edits. Against an empty string the subsequence has length 0 and the edit
distance is the other length.

The traceback prefers the first string when the two cells above and to
the left are equal, so the printed subsequence is one particular answer.

## Examples

| File | Topic |
|---|---|
| [01_lcs.f90](01_lcs.f90) | LCS, its traceback, and edit distance |
