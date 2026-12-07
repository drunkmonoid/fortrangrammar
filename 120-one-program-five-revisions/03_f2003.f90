! @flags -std=f2003
! -----------------------------------------------------------------------------
! 03_f2003.f90 - the same statistics, with a derived type
!
! Run:  scripts/run.sh 120-one-program-five-revisions/03_f2003.f90
! -----------------------------------------------------------------------------
!
! The sample is a type with an allocatable component, and the routine
! that prints it is type-bound. Both are Fortran 2003. The source form
! is still free of block and newunit.

module stats_f2003
  implicit none

  type :: sample
    integer, allocatable :: x(:)
  contains
    procedure :: report
  end type sample

contains

  subroutine report(self)
    class(sample), intent(in) :: self
    integer :: n, mean, var, h1, h2, h3, i, k

    n = size(self%x)
    mean = sum(self%x) / n
    var = sum((self%x - mean)**2) / n
    open (unit=10, status='scratch')
    write (10, '(i2)') (self%x(i), i = 1, n)
    rewind (10)
    h1 = 0
    h2 = 0
    h3 = 0
    do i = 1, n
      read (10, '(i2)') k
      if (k <= 2) h1 = h1 + 1
      if (k > 2 .and. k <= 4) h2 = h2 + 1
      if (k > 4) h3 = h3 + 1
    end do
    close (10)
    write (*, '(a, i0)') 'n = ', n
    write (*, '(a, i0)') 'mean = ', mean
    write (*, '(a, i0)') 'variance = ', var
    write (*, '(a, 3(1x, i0))') 'histogram =', h1, h2, h3
  end subroutine report

end module stats_f2003

program f2003stats
  use stats_f2003
  implicit none

  type(sample) :: s

  s%x = (/ 2, 4, 4, 6 /)
  call s%report()

end program f2003stats

! Output:
! n = 4
! mean = 4
! variance = 2
! histogram = 1 2 1
