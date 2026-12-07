# Reading orders

Four ways through the chapters that are already in the tree. Each line
is why that chapter comes next. Every planned phase has a directory.

## Language

The language itself, then the generic, error, and parsing chapters that
sit on top of it.

1. **01** — compile a program and turn implicit typing off.
2. **02** — how the source is read: names, comments, continuation.
3. **03** — the five intrinsic types and their kinds.
4. **04** — declarations and attributes.
5. **05** — expressions, and the fact that `.and.` does not stop early.
6. **06** — `if`, `select case`, and `do`.
7. **07** — array shape, order, and sections.
8. **08** — allocation and argument shape.
9. **09** — the array intrinsics, including `matmul` and `reduce`.
10. **10** — character length, substrings, and `split`.
11. **11** — procedures, `intent`, and `optional`.
12. **12** — interfaces and generics.
13. **13** — `pure`, `elemental`, and recursion.
14. **14** — modules.
15. **15** — submodules.
16. **16** — derived types.
17. **17** — parameterized types.
18. **18** — extension and `select type`.
19. **19** — abstract types and finalizers.
20. **20** — `class(*)`.
21. **21** — pointers and targets.
22. **22** — formats.
23. **23** — files, scratch files, and namelists.
24. **24** — `stat`, `iostat`, and the environment.
25. **25** — the numeric model and IEEE arithmetic.
26. **26** — the intrinsic catalogue.
27. **27** — `iso_c_binding`.
28. **28** — `do concurrent` and coarrays.
29. **29** — OpenMP, OpenACC, and MPI.
30. **30** — fpm, CMake, and tests.
31. **31** — fixed form, so old source is readable.
32. **32** — `common` and `equivalence`.
33. **33** — statement functions, `entry`, `forall`, labelled `do`.
34. **34** — the forms gfortran 15 rejects.
35. **35** — a Fortran 77 program beside the modern one.
36. **36** — what the standard leaves undefined.
37. **49** — one kernel for three real kinds, without templates.
38. **68** — a result type instead of an exception.
39. **82** — a string buffer that does not copy on every append.
40. **83** — tokens for `2 * (a + 10)`.
41. **84** — the parse tree of that expression.
42. **85** — the value of the tree.
43. **115** — the Fortran 95 features, compiled as Fortran 95.
44. **116** — type-bound procedures and stream I/O, compiled as Fortran 2003.
45. **117** — `block`, submodules, and one coarray image, compiled as Fortran 2008.
46. **118** — assumed rank and `co_sum`, compiled as Fortran 2018.
47. **119** — the oldest `-std` that still accepts each early example.
48. **120** — one statistics program written five ways, with the same output.
49. **140** — a speed, and a sum the compiler rejects.
50. **141** — events driving a table of procedure pointers.
51. **142** — two handlers on one bus.
52. **143** — a buffer freed once.
53. **144** — a matrix product checked against `matmul`.
54. **145** — an iterator that skips odd keys.

## Numerics

From kinds and arrays to the small solvers.

1. **03** — real kinds, because every later tolerance depends on them.
2. **07** — column-major layout.
3. **08** — allocatable work arrays.
4. **09** — reductions and `matmul`.
5. **25** — what a floating-point number actually is.
6. **39** — traversal order and a noncontiguous argument.
7. **40** — decimal fractions and `ieee_fma`.
8. **44** — a sparse matrix-vector product and Jacobi.
9. **45** — quadrature and a scalar root.
10. **46** — Euler and RK4 on a known solution.
11. **89** — interpolation on `x**2`.
12. **90** — a 1-D Poisson problem, solved directly.
13. **91** — one heat step that must not move a linear profile.
14. **92** — upwind advection at CFL 1.
15. **93** — conjugate gradient on the chapter 44 matrix.
16. **94** — Newton on a 2×2 system.
17. **95** — a least-squares line from the normal equations.
18. **96** — one Richardson step.
19. **97** — a fixed generator, not `random_number`.
20. **98** — a product Simpson rule.
21. **99** — series for `exp` and `erf`.
22. **100** — golden-section search.
23. **131** — a derivative carried beside the value.
24. **132** — a sum of tenths that contains 1.
25. **133** — adaptive Simpson on a narrow peak.
26. **134** — a step size that changes.
27. **135** — explicit Euler leaves a stiff equation.
28. **136** — LU and QR written as loops.
29. **137** — the largest and smallest eigenvalues.
30. **138** — a radix-2 FFT beside the direct sum.
31. **139** — a V-cycle on the phase 90 Poisson problem.

## Applications

Data in, a structure, a small model.

1. **50** — CSV, including a quoted comma.
2. **51** — a namelist default and one environment override.
3. **75** — a stack that grows with `move_alloc`.
4. **76** — an arena of integer indices.
5. **77** — a binary heap.
6. **78** — an open-addressed map.
7. **79** — union-find.
8. **80** — breadth-first search.
9. **81** — a sorted table.
10. **101** — one generation of a blinker.
11. **102** — escape counts.
12. **103** — one Euler step of a circular orbit.
13. **104** — slope and intercept of a line.
14. **105** — one k-means update.
15. **106** — an SIR step whose compartments still sum to `N`.
16. **107** — a 2×2 PPM round trip.
17. **108** — a segment that hits the unit circle, and one that misses.
18. **121** — four sorts of one array.
19. **122** — substring search checked against `index`.
20. **123** — a subsequence and an edit distance.
21. **124** — 30! with no rounding.
22. **125** — the sum of 1/k as a fraction.
23. **126** — shortest paths, one vertex left unreachable.
24. **127** — a build order, then a cycle.
25. **128** — a bit set, and the primes below 10 000.
26. **129** — a queue with a fixed generator.
27. **130** — a Julian day and the weekday of a known date.
28. **146** — lines, words, and bytes of one file.
29. **147** — a WAV header written and read back.
30. **148** — UTF-8 bytes and the code points they name.
31. **149** — a log line that a threshold can drop.

## Quality

What a run covers, and what the compiler did with the loops.

1. **150** — the branch a test never takes.
2. **151** — forty seeded cases, and how many failed.
3. **152** — byte strings the lexer has to survive.
4. **153** — which loops in chapter 39 vectorise.
5. **154** — three products, one checksum.
