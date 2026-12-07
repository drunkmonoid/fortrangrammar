! -----------------------------------------------------------------------------
! 01_queue.f90 - one server, arrivals and departures in a binary heap
!
! Run:  scripts/run.sh 129-event-simulation/01_queue.f90
! -----------------------------------------------------------------------------
!
! The generator is phase 97's 16-bit LCG, seed 1. An interarrival is
! 1..5 and a service is 1..3, both from the next state, so the run does
! not depend on real rounding. The heap is the phase 77 min-heap. Priority
! is the event time, and a departure sorts before an arrival at the same
! time so the server is free before the next customer is considered.

program queue
  use, intrinsic :: iso_fortran_env, only: int64
  implicit none (type, external)

  integer, parameter :: n_customers = 20
  integer, parameter :: arrival = 1, departure = 0
  integer(int64) :: state
  integer :: heap_t(64), heap_k(64), heap_n
    integer :: served, waiting, server_free, t, kind, span, n_arrivals, arrived

  state = 1_int64
  heap_n = 0
  served = 0
  waiting = 0
  server_free = 0
  n_arrivals = 0
  call push(span_of(5), arrival)

  do while (heap_n > 0)
    call pop(t, kind)
    if (kind == departure) then
      cycle
    end if
    n_arrivals = n_arrivals + 1
    arrived = t
    if (t < server_free) then
      waiting = waiting + (server_free - t)
      t = server_free
    end if
    span = span_of(3)
    server_free = t + span
    call push(server_free, departure)
    served = served + 1
    if (n_arrivals < n_customers) call push(arrived + span_of(5), arrival)
  end do
  print '(i0, 1x, i0)', served, waiting

contains

  integer function span_of(limit)
    integer, intent(in) :: limit
    state = mod(25173_int64 * state + 13849_int64, 65536_int64)
    span_of = 1 + int(mod(state, int(limit, int64)))
  end function span_of

  subroutine push(time, kind)
    integer, intent(in) :: time, kind
    integer :: i, parent
    heap_n = heap_n + 1
    heap_t(heap_n) = time
    heap_k(heap_n) = kind
    i = heap_n
    do while (i > 1)
      parent = i / 2
      if (before(i, parent)) then
        call swap(i, parent)
        i = parent
      else
        exit
      end if
    end do
  end subroutine push

  subroutine pop(time, kind)
    integer, intent(out) :: time, kind
    integer :: i, left, right, best
    time = heap_t(1)
    kind = heap_k(1)
    heap_t(1) = heap_t(heap_n)
    heap_k(1) = heap_k(heap_n)
    heap_n = heap_n - 1
    i = 1
    do while (2 * i <= heap_n)
      left = 2 * i
      right = left + 1
      best = i
      if (before(left, best)) best = left
      if (right <= heap_n) then
        if (before(right, best)) best = right
      end if
      if (best == i) exit
      call swap(i, best)
      i = best
    end do
  end subroutine pop

  logical function before(i, j)
    integer, intent(in) :: i, j
    if (heap_t(i) /= heap_t(j)) then
      before = heap_t(i) < heap_t(j)
    else
      before = heap_k(i) < heap_k(j)
    end if
  end function before

  subroutine swap(i, j)
    integer, intent(in) :: i, j
    integer :: tt, tk
    tt = heap_t(i)
    tk = heap_k(i)
    heap_t(i) = heap_t(j)
    heap_k(i) = heap_k(j)
    heap_t(j) = tt
    heap_k(j) = tk
  end subroutine swap

end program queue

! Output:
! 20 19
