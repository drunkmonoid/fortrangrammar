! -----------------------------------------------------------------------------
! 01_block.f90 - naive, reordered and blocked matrix products
!
! Run:  scripts/run.sh 154-cache-blocking/01_block.f90
! -----------------------------------------------------------------------------
!
! All three compute C = A B for the same 8x8 integer matrices and agree
! with matmul. The blocked loop keeps a b-by-b tile in the inner kernel.
! Timings are not printed: -fcheck=all and -g are the default flags, and
! a timed run wants -O3 without them. The README has that run.

program block_demo
  implicit none (type, external)

  integer, parameter :: n = 8, tile = 2
  integer :: a(n, n), b(n, n), naive(n, n), ordered(n, n), blocked(n, n)
  integer :: i, j

  do j = 1, n
    do i = 1, n
      a(i, j) = i + 2 * j
      b(i, j) = 3 * i + j
    end do
  end do

  call multiply_naive(a, b, naive)
  call multiply_ordered(a, b, ordered)
  call multiply_blocked(a, b, blocked, tile)
  print '(i0, 1x, l1, 1x, l1, 1x, l1)', sum(naive), &
      all(naive == matmul(a, b)), all(ordered == naive), all(blocked == naive)

contains

  subroutine multiply_naive(a, b, c)
    integer, intent(in) :: a(:, :), b(:, :)
    integer, intent(out) :: c(:, :)
    integer :: i, j, k
    c = 0
    do i = 1, size(c, 1)
      do j = 1, size(c, 2)
        do k = 1, size(a, 2)
          c(i, j) = c(i, j) + a(i, k) * b(k, j)
        end do
      end do
    end do
  end subroutine multiply_naive

  subroutine multiply_ordered(a, b, c)
    integer, intent(in) :: a(:, :), b(:, :)
    integer, intent(out) :: c(:, :)
    integer :: i, j, k
    c = 0
    do j = 1, size(c, 2)
      do k = 1, size(a, 2)
        do i = 1, size(c, 1)
          c(i, j) = c(i, j) + a(i, k) * b(k, j)
        end do
      end do
    end do
  end subroutine multiply_ordered

  subroutine multiply_blocked(a, b, c, tile)
    integer, intent(in) :: a(:, :), b(:, :), tile
    integer, intent(out) :: c(:, :)
    integer :: i, j, k, ii, jj, kk, i2, j2, k2
    c = 0
    do jj = 1, size(c, 2), tile
      do kk = 1, size(a, 2), tile
        do ii = 1, size(c, 1), tile
          i2 = min(ii + tile - 1, size(c, 1))
          j2 = min(jj + tile - 1, size(c, 2))
          k2 = min(kk + tile - 1, size(a, 2))
          do j = jj, j2
            do k = kk, k2
              do i = ii, i2
                c(i, j) = c(i, j) + a(i, k) * b(k, j)
              end do
            end do
          end do
        end do
      end do
    end do
  end subroutine multiply_blocked

end program block_demo

! Output:
! 140544 T T T

