# 126 — Dijkstra

Shortest paths from vertex 1. The min-heap is the phase 77 layout, and
the adjacency list is the phase 80 layout with a weight on the edge.
Both are local copies.

| Edge | Weight |
|---|---|
| 1–2 | 1 |
| 2–3 | 2 |
| 1–4 | 4 |
| 3–4 | 1 |

Vertex 5 is never reached. Its distance is the sentinel `-1`.

## Examples

| File | Topic |
|---|---|
| [01_dijkstra.f90](01_dijkstra.f90) | Distances, including one unreachable vertex |
