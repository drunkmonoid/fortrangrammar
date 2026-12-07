# 154 — Cache blocking

Three products of the same 8×8 integer matrices: the `i, j, k` loop, the
`j, k, i` loop, and the same inner loop over 2×2 tiles. All three match
`matmul`, so one checksum is enough.

A timed comparison wants `-O3` and does not want `-fcheck=all`. With
`gfortran -O3` on a 256×256 product, three runs on this machine had the
same shape and not the same tenths of a second. The `i, j, k` loop was
the slow one each time, about 0.05 s to 0.08 s. The `j, k, i` loop and
the blocked loop with a tile of 32 were faster, and they traded places.
Tiles of 16, 32, 48 and 64 did not separate from each other.

The reordered loop walks a column of `A` while it updates a column of
`C`, which is the order the entries are stored in. Blocking is for a
matrix that does not fit in cache. 256×256 integers do not make the tile
size visible here. The checked program stays at 8×8 so the checksum is
the result, not a timer.

## Examples

| File | Topic |
|---|---|
| [01_block.f90](01_block.f90) | One checksum, and three agreements |
