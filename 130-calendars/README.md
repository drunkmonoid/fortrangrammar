# 130 — Calendars

Gregorian leap years, a weekday with Sunday as 0, the Julian day number
and its inverse, and the number of days between two dates.

2000-01-01 is a Saturday, so the weekday is 6, and its Julian day number
is 2451545. Eleven January minus the first is 10 days. 1900 is not a
leap year; 2000 is.

`date_and_time` (chapter 24) is checked only for a round trip: today's
year, month and day must come back from the Julian day number. The date
itself is not printed.

## Examples

| File | Topic |
|---|---|
| [01_calendar.f90](01_calendar.f90) | Leap years, a weekday, a Julian day, a span |
