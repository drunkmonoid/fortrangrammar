! @flags -std=f95
! -----------------------------------------------------------------------------
! 02_f90.f90 - the same statistics, as a Fortran 95 module
!
! Run:  scripts/run.sh 120-one-program-five-revisions/02_f90.f90
! -----------------------------------------------------------------------------
!
! Free form, a module, and whole-array sum. implicit none has no
! (type, external) specifier yet. The array constructor is (/ /).
! newunit is later, so the scratch file is unit 10.

module stats_f90
  implicit none

contains

  subroutine summarise(x)
    integer, intent(in) :: x(:)
    integer :: n, mean, var, h1, h2, h3, i, k, unit

    n = size(x)
    mean = sum(x) / n
    var = sum((x - mean)**2) / n
    open (unit=10, status='scratch')
    unit = 10
    write (unit, '(i2)') (x(i), i = 1, n)
    rewind (unit)
    h1 = 0
    h2 = 0
    h3 = 0
    do i = 1, n
      read (unit, '(i2)') k
      if (k <= 2) h1 = h1 + 1
      if (k > 2 .and. k <= 4) h2 = h2 + 1
      if (k > 4) h3 = h3 + 1
    end do
    close (unit)
    write (*, '(a, i0)') 'n = ', n
    write (*, '(a, i0)') 'mean = ', mean
    write (*, '(a, i0)') 'variance = ', var
    write (*, '(a, 3(1x, i0))') 'histogram =', h1, h2, h3
  end subroutine summarise

end module stats_f90

program f90stats
  use stats_f90
  implicit none

  integer :: x(4)

  x = (/ 2, 4, 4, 6 /)
  call summarise(x)

end program f90stats

! Output:
! n = 4
! mean = 4
! variance = 2
! histogram = 1 2 1
