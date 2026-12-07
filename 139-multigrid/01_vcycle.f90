! -----------------------------------------------------------------------------
! 01_vcycle.f90 - one-dimensional multigrid for the Poisson problem
!
! Run:  scripts/run.sh 139-multigrid/01_vcycle.f90
! -----------------------------------------------------------------------------
!
! The equation is phase 90's: -u'' = 1 on (0, 1), u(0) = u(1) = 0.
! Fifteen interior points, so the grids are 15, 7, 3 and 1. Weighted
! Jacobi uses omega = 2/3. Restriction is full weighting and the coarse
! correction is linear interpolation. The coarsest grid is one unknown
! and is solved directly. Each printed integer is the residual norm
! before the cycle divided by the norm after it.

program vcycle_demo
  use, intrinsic :: iso_fortran_env, only: real64
  implicit none (type, external)

  integer, parameter :: n = 15
  real(real64), parameter :: h = 1.0_real64 / 16.0_real64
  real(real64) :: u(n), b(n), before, after
  integer :: cycle, factors(8), used

  u = 0.0_real64
  b = 1.0_real64
  used = 0
  do cycle = 1, 8
    before = residual_norm(h, u, b)
    call vcycle(h, u, b)
    after = residual_norm(h, u, b)
    used = used + 1
    factors(used) = nint(before / after)
    if (after < 1.0e-6_real64) exit
  end do
  print '(i0, *(1x, i0))', factors(1:used)
  print '(i0)', used

contains

  real(real64) function residual_norm(h, u, b)
    real(real64), intent(in) :: h, u(:), b(:)
    real(real64) :: r(size(u))
    call residual(h, u, b, r)
    residual_norm = sqrt(sum(r * r))
  end function residual_norm

  subroutine residual(h, u, b, r)
    real(real64), intent(in) :: h, u(:), b(:)
    real(real64), intent(out) :: r(:)
    integer :: i, m
    m = size(u)
    if (m == 1) then
      r(1) = b(1) - 2.0_real64 * u(1) / (h * h)
      return
    end if
    r(1) = b(1) - (2.0_real64 * u(1) - u(2)) / (h * h)
    do i = 2, m - 1
      r(i) = b(i) - (2.0_real64 * u(i) - u(i - 1) - u(i + 1)) / (h * h)
    end do
    r(m) = b(m) - (2.0_real64 * u(m) - u(m - 1)) / (h * h)
  end subroutine residual

  subroutine smooth(h, u, b, passes)
    real(real64), intent(in) :: h, b(:)
    real(real64), intent(inout) :: u(:)
    integer, intent(in) :: passes
    real(real64) :: next(size(u)), au, omega
    integer :: pass, i, m
    omega = 2.0_real64 / 3.0_real64
    m = size(u)
    if (m == 1) then
      next(1) = u(1) + omega * (b(1) - 2.0_real64 * u(1) / (h * h)) * (h * h) / 2.0_real64
      u = next
      return
    end if
    do pass = 1, passes
      au = (2.0_real64 * u(1) - u(2)) / (h * h)
      next(1) = u(1) + omega * (b(1) - au) * (h * h) / 2.0_real64
      do i = 2, m - 1
        au = (2.0_real64 * u(i) - u(i - 1) - u(i + 1)) / (h * h)
        next(i) = u(i) + omega * (b(i) - au) * (h * h) / 2.0_real64
      end do
      au = (2.0_real64 * u(m) - u(m - 1)) / (h * h)
      next(m) = u(m) + omega * (b(m) - au) * (h * h) / 2.0_real64
      u = next
    end do
  end subroutine smooth

  recursive subroutine vcycle(h, u, b)
    real(real64), intent(in) :: h, b(:)
    real(real64), intent(inout) :: u(:)
    real(real64) :: r(size(u)), rc((size(u) - 1) / 2), ec((size(u) - 1) / 2)
    real(real64) :: fine(size(u))
    integer :: i, nc

    if (size(u) == 1) then
      u(1) = b(1) * h * h / 2.0_real64
      return
    end if
    call smooth(h, u, b, 2)
    call residual(h, u, b, r)
    nc = (size(u) - 1) / 2
    do i = 1, nc
      rc(i) = 0.25_real64 * r(2 * i - 1) + 0.5_real64 * r(2 * i) + &
          0.25_real64 * r(2 * i + 1)
    end do
    ec = 0.0_real64
    call vcycle(2.0_real64 * h, ec, rc)
    fine = 0.0_real64
    do i = 1, nc
      fine(2 * i) = ec(i)
      fine(2 * i - 1) = fine(2 * i - 1) + 0.5_real64 * ec(i)
      if (2 * i + 1 <= size(u)) fine(2 * i + 1) = fine(2 * i + 1) + 0.5_real64 * ec(i)
    end do
    u = u + fine
    call smooth(h, u, b, 2)
  end subroutine vcycle

end program vcycle_demo

! Output:
! 8 11 12 12 12 12 12
! 7
