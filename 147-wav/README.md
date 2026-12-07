# 147 — WAV

A mono 16-bit PCM file: 44 bytes of header and eight samples of a sine
wave. The header integers are moved into bytes with `transfer` (chapter
26). Stream access (chapter 23) writes them and reads the rate, the
channel count and the data size back by position.

`transfer` uses the host byte order. The program checks that the integer
1 has 1 in its first byte, which is true on this little-endian machine,
and stops otherwise.

## Examples

| File | Topic |
|---|---|
| [01_wav.f90](01_wav.f90) | Sample rate, channels, and the number of samples |
