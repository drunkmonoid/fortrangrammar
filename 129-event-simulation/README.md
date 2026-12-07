# 129 — Discrete-event simulation

One server. Twenty customers arrive. The interarrival time is an integer
from 1 to 5 and the service time is an integer from 1 to 3, both taken
from phase 97's linear congruential generator (`a = 25173`, `c = 13849`,
`m = 65536`, seed 1). Events sit in a binary min-heap of the phase 77
shape. A departure is ordered before an arrival that shares its time.

The printed line is the number served and the total waiting time. Both
are integers, and the generator is fixed, so the line does not move.

## Examples

| File | Topic |
|---|---|
| [01_queue.f90](01_queue.f90) | Served customers and total waiting time |
