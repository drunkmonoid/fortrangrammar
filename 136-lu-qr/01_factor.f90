! -----------------------------------------------------------------------------
! 01_factor.f90 - LU with partial pivoting, and modified Gram-Schmidt
!
! Run:  scripts/run.sh 136-lu-qr/01_factor.f90
! -----------------------------------------------------------------------------
!
! Phase 43 asks LAPACK for the same factorisations. This file builds them
! from the loops. The system is the 4x4 tridiagonal matrix of 2 on the
! diagonal and -1... no, 2 and 1, times [1, 2, 3, 4]. The residual is
! A x_hat - b. Q from modified Gram-Schmidt is checked by Q^T Q.

program factor
  use, intrinsic :: iso_fortran_env, only: real64
  implicit none (type, external)

  integer, parameter :: n = 4
  real(real64) :: a(n, n), lu(n, n), b(n), x(n), q(n, n), gram(n, n)
  integer :: piv(n), i
  real(real64) :: residual, ortho

  a = reshape([2.0_real64, 1.0_real64, 0.0_real64, 0.0_real64, &
               1.0_real64, 2.0_real64, 1.0_real64, 0.0_real64, &
               0.0_real64, 1.0_real64, 2.0_real64, 1.0_real64, &
               0.0_real64, 0.0_real64, 1.0_real64, 2.0_real64], [n, n])
  x = [1.0_real64, 2.0_real64, 3.0_real64, 4.0_real64]
  b = matmul(a, x)
  lu = a
  call lu_factor(lu, piv)
  call lu_solve(lu, piv, b, x)
  residual = maxval(abs(matmul(a, x) - b))

  call mgs(a, q)
  gram = matmul(transpose(q), q)
  ortho = 0.0_real64
  do i = 1, n
    gram(i, i) = gram(i, i) - 1.0_real64
  end do
  ortho = maxval(abs(gram))
  print '(l1, 1x, l1)', residual < 1.0e-10_real64, ortho < 1.0e-10_real64

contains

  subroutine lu_factor(a, piv)
    real(real64), intent(inout) :: a(:, :)
    integer, intent(out) :: piv(:)
    integer :: k, i, j, p, m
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
        i = piv(k)
        piv(k) = piv(p)
        piv(p) = i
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
    real(real64), intent(in) :: a(:, :)
    integer, intent(in) :: piv(:)
    real(real64), intent(in) :: b(:)
    real(real64), intent(out) :: x(:)
    integer :: i, j, m
    real(real64) :: y(size(b))
    m = size(b)
    y = b
    ! piv records where row k came from, applied as we swapped, so the
    ! right-hand side must be permuted by the same swaps, in order.
    ! Replaying the swaps needs the partner stored at the time of the swap.
    ! The permutation vector above is the current location map, not the
    ! swap list. Apply it as a composition: row i of the factored matrix
    ! came from original row piv(i) only if piv is a full permutation of
    ! the final row order. It is: after all swaps, piv(i) is the original
    ! row now sitting in position i.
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

  subroutine mgs(a, q)
    real(real64), intent(in) :: a(:, :)
    real(real64), intent(out) :: q(:, :)
    integer :: i, j, m
    real(real64) :: v(size(a, 1)), r
    m = size(a, 1)
    do j = 1, m
      v = a(:, j)
      do i = 1, j - 1
        r = dot_product(q(:, i), v)
        v = v - r * q(:, i)
      end do
      r = sqrt(dot_product(v, v))
      q(:, j) = v / r
    end do
  end subroutine mgs

end program factor

! Output:
! T T
