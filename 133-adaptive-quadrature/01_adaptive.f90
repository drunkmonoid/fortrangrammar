! -----------------------------------------------------------------------------
! 01_adaptive.f90 - recursive adaptive Simpson on a sharp peak
!
! Run:  scripts/run.sh 133-adaptive-quadrature/01_adaptive.f90
! -----------------------------------------------------------------------------
!
! f(x) = 1 / (1e-6 + x**2) on [-1, 1]. The antiderivative is
! (1/0.001) arctan(x/0.001), so the integral is 2000*atan(1000).
! The peak at zero is a few thousandths wide. A uniform Simpson rule
! has to refine the whole interval to see it.

program adaptive
  use, intrinsic :: iso_fortran_env, only: real64
  implicit none (type, external)

  real(real64), parameter :: tol = 1.0e-4_real64
  real(real64) :: exact, estimate, fa, fm, fb
  integer :: adaptive_evals, fixed_evals, panels
  logical :: under, fewer

  exact = 2000.0_real64 * atan(1000.0_real64)
  adaptive_evals = 0
  fa = f(-1.0_real64)
  fm = f(0.0_real64)
  fb = f(1.0_real64)
  estimate = adapt(-1.0_real64, 1.0_real64, fa, fm, fb, tol, 24)
  under = abs(estimate - exact) < tol

  fixed_evals = 0
  panels = 2
  do
    fixed_evals = panels + 1
    if (abs(fixed_simpson(panels) - exact) < tol .or. panels >= 262144) exit
    panels = panels * 2
  end do
  fewer = adaptive_evals < fixed_evals
  print '(l1, 1x, i0, 1x, i0, 1x, l1)', under, adaptive_evals, fixed_evals, fewer

contains

  real(real64) function f(x)
    real(real64), intent(in) :: x
    adaptive_evals = adaptive_evals + 1
    f = peak(x)
  end function f

  pure real(real64) function peak(x)
    real(real64), intent(in) :: x
    peak = 1.0_real64 / (1.0e-6_real64 + x * x)
  end function peak

  real(real64) function simpson(a, b, fa, fm, fb)
    real(real64), intent(in) :: a, b, fa, fm, fb
    simpson = (b - a) / 6.0_real64 * (fa + 4.0_real64 * fm + fb)
  end function simpson

  recursive function adapt(a, b, fa, fm, fb, local_tol, depth) result(total)
    real(real64), intent(in) :: a, b, fa, fm, fb, local_tol
    integer, intent(in) :: depth
    real(real64) :: total, mid, m1, m2, fm1, fm2, left, right, whole
    mid = 0.5_real64 * (a + b)
    m1 = 0.5_real64 * (a + mid)
    m2 = 0.5_real64 * (mid + b)
    fm1 = f(m1)
    fm2 = f(m2)
    left = simpson(a, mid, fa, fm1, fm)
    right = simpson(mid, b, fm, fm2, fb)
    whole = simpson(a, b, fa, fm, fb)
    if (depth <= 0 .or. abs(left + right - whole) <= 15.0_real64 * local_tol) then
      total = left + right + (left + right - whole) / 15.0_real64
    else
      total = adapt(a, mid, fa, fm1, fm, 0.5_real64 * local_tol, depth - 1) + &
          adapt(mid, b, fm, fm2, fb, 0.5_real64 * local_tol, depth - 1)
    end if
  end function adapt

  real(real64) function fixed_simpson(npanels) result(total)
    integer, intent(in) :: npanels
    real(real64) :: h, x
    integer :: i
    h = 2.0_real64 / real(npanels, real64)
    total = peak(-1.0_real64) + peak(1.0_real64)
    do i = 1, npanels - 1, 2
      x = -1.0_real64 + real(i, real64) * h
      total = total + 4.0_real64 * peak(x)
    end do
    do i = 2, npanels - 2, 2
      x = -1.0_real64 + real(i, real64) * h
      total = total + 2.0_real64 * peak(x)
    end do
    total = total * h / 3.0_real64
  end function fixed_simpson

end program adaptive

! Output:
! T 1985 16385 T
