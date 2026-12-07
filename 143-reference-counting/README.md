# 143 — Reference counting

The buffer is two pointers: a count and a value. Intrinsic assignment
would copy the addresses and then let two finals free the same memory.
Defined assignment releases the left-hand side and increments the count.
The final subroutine decrements it, and the release that reaches zero
deallocates.

Final subroutines do not run for the main program's variables, so the
copies are locals of a `block` (chapter 19). After the block, the buffer
has been freed once.

## Examples

| File | Topic |
|---|---|
| [01_shared.f90](01_shared.f90) | The count after each copy, then one release |
