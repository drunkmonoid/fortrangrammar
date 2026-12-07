! -----------------------------------------------------------------------------
! 01_eigen.f90 - power iteration and inverse iteration
!
! Run:  scripts/run.sh 137-eigenvalues/01_eigen.f90
! -----------------------------------------------------------------------------
!
! The matrix is diag(5, the 2x2 block [[2, 1], [1, 2]]). That block has
! eigenvalues 3 and 1, so the spectrum is 5, 3, 1. Power iteration finds
! 5. Inverse iteration solves with the LU of phase 136 and finds 1.

program eigen
  use, intrinsic :: iso_fortran_env, only: real64
  implicit none (type, external)

  integer, parameter :: n = 3
  real(real64) :: a(n, n), x(n), y(n), lu(n, n)
  integer :: piv(n), iters_large, iters_small
  real(real64) :: large, small, prev

  a = reshape([5.0_real64, 0.0_real64, 0.0_real64, &
               0.0_real64, 2.0_real64, 1.0_real64, &
               0.0_real64, 1.0_real64, 2.0_real64], [n, n])

  x = 1.0_real64
  prev = 0.0_real64
  do iters_large = 1, 40
    y = matmul(a, x)
    large = dot_product(x, y) / dot_product(x, x)
    x = y / sqrt(dot_product(y, y))
    if (abs(large - prev) < 1.0e-10_real64) exit
    prev = large
  end do

  lu = a
  call lu_factor(lu, piv)
  ! [1, 1, 1] has no component along the eigenvector of 1, which is
  ! [0, 1, -1]. [1, 1, 0] does.
  x = [1.0_real64, 1.0_real64, 0.0_real64]
  prev = 0.0_real64
  do iters_small = 1, 40
    call lu_solve(lu, piv, x, y)
    small = dot_product(x, y) / dot_product(x, x)
    x = y / sqrt(dot_product(y, y))
    if (abs(small - prev) < 1.0e-10_real64) exit
    prev = small
  end do
  small = 1.0_real64 / small
  print '(i0, 1x, i0, 1x, i0, 1x, i0)', nint(large), iters_large, nint(small), iters_small

contains

  subroutine lu_factor(a, piv)
    real(real64), intent(inout) :: a(:, :)
    integer, intent(out) :: piv(:)
    integer :: k, i, j, p, m, tmp
    real(real64) :: scale
    m = size(a, 1)
    do k = 1, m
      piv(k) = k
    end do
    do k = 1, m - 1
      p = k
      do i = k + 1, m
        if (abs(a(i, k)) > abs(a(p, k))) p = i
      end do
      if (p /= k) then
        call swap_row(a, k, p)
        tmp = piv(k)
        piv(k) = piv(p)
        piv(p) = tmp
      end if
      do i = k + 1, m
        scale = a(i, k) / a(k, k)
        a(i, k) = scale
        do j = k + 1, m
          a(i, j) = a(i, j) - scale * a(k, j)
        end do
      end do
    end do
  end subroutine lu_factor

  subroutine lu_solve(a, piv, b, x)
    real(real64), intent(in) :: a(:, :), b(:)
    integer, intent(in) :: piv(:)
    real(real64), intent(out) :: x(:)
    integer :: i, j, m
    real(real64) :: y(size(b))
    m = size(b)
    do i = 1, m
      y(i) = b(piv(i))
    end do
    do i = 2, m
      do j = 1, i - 1
        y(i) = y(i) - a(i, j) * y(j)
      end do
    end do
    x(m) = y(m) / a(m, m)
    do i = m - 1, 1, -1
      x(i) = y(i)
      do j = i + 1, m
        x(i) = x(i) - a(i, j) * x(j)
      end do
      x(i) = x(i) / a(i, i)
    end do
  end subroutine lu_solve

  subroutine swap_row(a, i, j)
    real(real64), intent(inout) :: a(:, :)
    integer, intent(in) :: i, j
    real(real64) :: tmp(size(a, 2))
    tmp = a(i, :)
    a(i, :) = a(j, :)
    a(j, :) = tmp
  end subroutine swap_row

end program eigen

! Output:
! 5 26 1 13
