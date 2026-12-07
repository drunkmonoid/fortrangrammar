! -----------------------------------------------------------------------------
! 01_stiff.f90 - explicit Euler grows, backward Euler does not
!
! Run:  scripts/run.sh 135-stiff-ode/01_stiff.f90
! -----------------------------------------------------------------------------
!
! y' = -1000 (y - cos(t)), started at y(0) = 1. The solution stays near
! cos(t). Explicit Euler with h = 0.01 multiplies the error by about -9
! at every step. Backward Euler solves the step with Newton. The
! derivative of the residual is 1 + 1000 h, so Newton finishes in one
! iteration; the loop is still the general one.

program stiff
  use, intrinsic :: iso_fortran_env, only: real64
  implicit none (type, external)

  real(real64), parameter :: h = 0.01_real64, rate = 1000.0_real64
  real(real64) :: t, y_explicit, y_implicit, guess, residual, slope
  integer :: n, iter
  logical :: explicit_bounded, implicit_close

  t = 0.0_real64
  y_explicit = 1.0_real64
  y_implicit = 1.0_real64
  do n = 1, 50
    y_explicit = y_explicit + h * (-rate * (y_explicit - cos(t)))
    t = t + h
    guess = y_implicit
    do iter = 1, 4
      residual = guess - y_implicit - h * (-rate * (guess - cos(t)))
      slope = 1.0_real64 + h * rate
      guess = guess - residual / slope
    end do
    y_implicit = guess
  end do
  explicit_bounded = abs(y_explicit) < 10.0_real64
  implicit_close = abs(y_implicit - cos(t)) < 1.0e-2_real64
  print '(l1, 1x, l1)', explicit_bounded, implicit_close

end program stiff

! Output:
! F T
