# 146 — wc

Lines, words and bytes of each file named on the command line. `! @args`
names `sample.txt`, whose text is `one two`, a newline, `three`, and a
newline: 2 lines, 3 words, 14 bytes.

The count of lines is the count of newline characters. A word is a run of
bytes that are not a space, a tab or a newline. The file is opened with
stream access, so the byte count is the size `inquire` reports.

## Examples

| File | Topic |
|---|---|
| [01_wc.f90](01_wc.f90) | One file, three counts |
| [sample.txt](sample.txt) | The file the program is given |
