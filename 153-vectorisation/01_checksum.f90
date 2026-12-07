! -----------------------------------------------------------------------------
! 01_checksum.f90 - the chapter 39 traversal, reduced to a checksum
!
! Run:  scripts/run.sh 153-vectorisation/01_checksum.f90
! -----------------------------------------------------------------------------
!
! The loops are the ones in 39-array-performance/01_traversal.f90. Their
! vectorisation report depends on the compiler, so it is in the README.
! This program only prints the sum, which does not.

program checksum
  implicit none (type, external)

  integer, parameter :: m = 3, n = 4
  integer :: a(m, n), i, j, k, total

  k = 0
  do j = 1, n
    do i = 1, m
      k = k + 1
      a(i, j) = k
    end do
  end do

  total = 0
  do j = 1, n
    do i = 1, m
      total = total + a(i, j)
    end do
  end do
  print '(i0)', total

end program checksum

! Output:
! 78
