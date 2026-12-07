! -----------------------------------------------------------------------------
! 01_interval.f90 - addition and multiplication with directed rounding
!
! Run:  scripts/run.sh 132-interval-arithmetic/01_interval.f90
! -----------------------------------------------------------------------------
!
! The lower endpoint is rounded down and the upper endpoint is rounded up,
! inside the operator, before the procedure returns and the rounding mode
! is restored (chapter 25). Each copy of 0.1 is the interval that contains
! the real tenth, built as 1/10 in both modes. ieee_rint is not used.

module interval_m
  use, intrinsic :: ieee_arithmetic, only: ieee_round_type, ieee_down, ieee_up, &
      ieee_get_rounding_mode, ieee_set_rounding_mode
  use, intrinsic :: iso_fortran_env, only: real64
  implicit none (type, external)
  private
  public :: interval, operator(+), operator(*)

  type :: interval
    real(real64) :: lo = 0.0_real64
    real(real64) :: hi = 0.0_real64
  end type interval

  interface operator(+)
    module procedure add
  end interface
  interface operator(*)
    module procedure mul
  end interface

contains

  type(interval) function add(a, b)
    type(interval), intent(in) :: a, b
    type(ieee_round_type) :: saved
    real(real64), volatile :: lo, hi

    call ieee_get_rounding_mode(saved)
    call ieee_set_rounding_mode(ieee_down)
    lo = a%lo + b%lo
    call ieee_set_rounding_mode(ieee_up)
    hi = a%hi + b%hi
    call ieee_set_rounding_mode(saved)
    add%lo = lo
    add%hi = hi
  end function add

  type(interval) function mul(a, b)
    type(interval), intent(in) :: a, b
    type(ieee_round_type) :: saved
    real(real64), volatile :: p, lo, hi
    real(real64) :: xs(2), ys(2)
    integer :: i, j

    xs(1) = a%lo
    xs(2) = a%hi
    ys(1) = b%lo
    ys(2) = b%hi
    call ieee_get_rounding_mode(saved)
    call ieee_set_rounding_mode(ieee_down)
    lo = xs(1) * ys(1)
    do i = 1, 2
      do j = 1, 2
        p = xs(i) * ys(j)
        if (p < lo) lo = p
      end do
    end do
    call ieee_set_rounding_mode(ieee_up)
    hi = xs(1) * ys(1)
    do i = 1, 2
      do j = 1, 2
        p = xs(i) * ys(j)
        if (p > hi) hi = p
      end do
    end do
    call ieee_set_rounding_mode(saved)
    mul%lo = lo
    mul%hi = hi
  end function mul

end module interval_m

program interval_demo
  use, intrinsic :: ieee_arithmetic, only: ieee_round_type, ieee_down, ieee_up, &
      ieee_get_rounding_mode, ieee_set_rounding_mode
  use, intrinsic :: iso_fortran_env, only: real64
  use interval_m, only: interval, operator(+)
  implicit none (type, external)

  type(interval) :: tenth, sum
  type(ieee_round_type) :: saved
  real(real64), volatile :: lo, hi
  integer :: i

  call ieee_get_rounding_mode(saved)
  call ieee_set_rounding_mode(ieee_down)
  lo = 1.0_real64 / 10.0_real64
  call ieee_set_rounding_mode(ieee_up)
  hi = 1.0_real64 / 10.0_real64
  call ieee_set_rounding_mode(saved)
  tenth%lo = lo
  tenth%hi = hi

  sum = tenth
  do i = 2, 10
    sum = sum + tenth
  end do
  print '(l1, 1x, l1)', sum%lo <= 1.0_real64 .and. sum%hi >= 1.0_real64, &
      (sum%hi - sum%lo) < 20.0_real64 * spacing(1.0_real64)

end program interval_demo

! Output:
! T T
