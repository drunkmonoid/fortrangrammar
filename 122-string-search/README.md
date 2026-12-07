# 122 — String search

A naive scan and Knuth–Morris–Pratt, both checked against repeated
`index` (chapter 10). On `ababcababc` the pattern `abab` starts at 1 and
6. On `aaa` the pattern `aa` starts at 1 and 2: after a hit, KMP resumes
from the failure table instead of the next character, and the `index`
loop does the same by starting one character later.

## Examples

| File | Topic |
|---|---|
| [01_search.f90](01_search.f90) | Naive search, KMP, and `index` |
