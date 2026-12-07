# 141 — State machines

States and events are `enum, bind(c)` constants (chapter 04). They are
integers, so the transition table is an ordinary array of procedure
pointers (chapter 12).

The machine starts idle. A coin moves it to paid, a selection to vending,
and taking the item back to idle. A second coin pays again. An entry
whose pointer was never set is not called, and the state stays where it is.

gfortran 15 rejects `procedure(...), pointer :: table(3, 3)`. Each entry
is a small type that holds one pointer.

## Examples

| File | Topic |
|---|---|
| [01_vending.f90](01_vending.f90) | The state after each event |
