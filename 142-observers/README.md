# 142 — Observers

`handler` is abstract and `notify` is deferred (chapter 19). A counter
and a recorder extend it. The bus holds them in a fixed array of
wrappers, each wrapper carrying one `class(handler), allocatable`
component. Chapter 20 is why the array does not grow: reallocating an
array of those components is something gfortran 15 does not do reliably.

Three events are published. The counter has seen three. The recorder's
last event is 4.

## Examples

| File | Topic |
|---|---|
| [01_bus.f90](01_bus.f90) | Two handlers after a fixed sequence |
