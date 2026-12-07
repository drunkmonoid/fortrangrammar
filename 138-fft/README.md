# 138 — FFT

An iterative radix-2 transform: bit reversal, then butterflies of length
2, 4 and 8. It is checked against a direct sum, and the inverse is
checked by transforming back. Phase 47 does the same job with FFTW.

The signal is `cos(2πn/8) + 0.25 cos(4πn/8)`. Bin 1 and bin 7 have the
same magnitude. The index printed is the smaller one, counting from 0.

## Examples

| File | Topic |
|---|---|
| [01_fft.f90](01_fft.f90) | Direct DFT, inverse, and the dominant bin |
