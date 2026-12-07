! -----------------------------------------------------------------------------
! 01_calendar.f90 - leap years, weekdays, Julian day numbers
!
! Run:  scripts/run.sh 130-calendars/01_calendar.f90
! -----------------------------------------------------------------------------
!
! The Julian day number is the integer day count at noon, Gregorian.
! Weekday 0 is Sunday. 2000-01-01 is a Saturday, JDN 2451545.
! date_and_time is used only to check that today's date survives a round
! trip through the same functions. The printed numbers are the fixed ones.

program calendar
  implicit none (type, external)

  integer :: values(8), y, m, d
  logical :: today

  print '(l1, 3(1x, l1))', is_leap(1900), is_leap(2000), is_leap(2023), is_leap(2024)
  print '(i0)', weekday(2000, 1, 1)
  print '(i0)', julian_day(2000, 1, 1)
  print '(i0)', julian_day(2000, 1, 11) - julian_day(2000, 1, 1)

  call date_and_time(values=values)
  y = values(1)
  m = values(2)
  d = values(3)
  call from_julian(julian_day(y, m, d), y, m, d)
  today = y == values(1) .and. m == values(2) .and. d == values(3)
  print '(a, l1)', 'today: ', today

contains

  pure logical function is_leap(year)
    integer, intent(in) :: year
    is_leap = mod(year, 4) == 0 .and. &
        (mod(year, 100) /= 0 .or. mod(year, 400) == 0)
  end function is_leap

  pure integer function julian_day(year, month, day) result(jdn)
    integer, intent(in) :: year, month, day
    integer :: a, y, m
    a = (14 - month) / 12
    y = year + 4800 - a
    m = month + 12 * a - 3
    jdn = day + (153 * m + 2) / 5 + 365 * y + y / 4 - y / 100 + y / 400 - 32045
  end function julian_day

  pure integer function weekday(year, month, day)
    integer, intent(in) :: year, month, day
    weekday = modulo(julian_day(year, month, day) + 1, 7)
  end function weekday

  pure subroutine from_julian(jdn, year, month, day)
    integer, intent(in) :: jdn
    integer, intent(out) :: year, month, day
    integer :: a, b, c, d, e, m

    a = jdn + 32044
    b = (4 * a + 3) / 146097
    c = a - (146097 * b) / 4
    d = (4 * c + 3) / 1461
    e = c - (1461 * d) / 4
    m = (5 * e + 2) / 153
    day = e - (153 * m + 2) / 5 + 1
    month = m + 3 - 12 * (m / 10)
    year = 100 * b + d - 4800 + m / 10
  end subroutine from_julian

end program calendar

! Output:
! F T F T
! 6
! 2451545
! 10
! today: T
