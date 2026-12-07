# 127 — Topological sort

Kahn's algorithm on the build order of chapter 14's three modules.
`constants` (1) depends on nothing, `physics` (2) uses `constants`, and
`main` (3) uses both. The only ready vertex at each step is the next
module, so the order is 1 2 3.

An edge from `main` back to `constants` leaves every in-degree positive.
Kahn then stops short, and the cycle flag is true.

## Examples

| File | Topic |
|---|---|
| [01_kahn.f90](01_kahn.f90) | A DAG, then the same graph with one extra edge |
