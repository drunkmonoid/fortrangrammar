# 148 — UTF-8

The bytes are written out, not stored as `ISO_10646` characters (chapter
10). The string is `A`, U+00E9, U+20AC and U+1D11E: 10 bytes, 4 code
points. Encoding those code points again produces the same bytes.

A lone continuation byte is rejected. Leads C0 and C1 are rejected too:
they would be overlong encodings of ASCII.

## Examples

| File | Topic |
|---|---|
| [01_utf8.f90](01_utf8.f90) | A round trip, and one malformed byte |
