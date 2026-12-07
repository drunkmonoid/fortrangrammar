! @flags -std=f2018
! -----------------------------------------------------------------------------
! 05_f2018.f90 - the same statistics, with the 2018 implicit none
!
! Run:  scripts/run.sh 120-one-program-five-revisions/05_f2018.f90
! -----------------------------------------------------------------------------
!
! implicit none (type, external) is the Fortran 2018 form. The mean is a
! pure function, and the empty-sample path is error stop, which a pure
! procedure may execute from this revision on. This run has four values.

module stats_f2018
  implicit none (type, external)

contains

  pure integer function mean_of(x)
    integer, intent(in) :: x(:)
    if (size(x) == 0) error stop 1
    mean_of = sum(x) / size(x)
  end function mean_of

  subroutine summarise(x)
    integer, intent(in) :: x(:)
    integer :: n, mean, var, unit, i, k, h1, h2, h3

    n = size(x)
    mean = mean_of(x)
    var = sum((x - mean)**2) / n
    open (newunit=unit, status='scratch')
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

end module stats_f2018

program f2018stats
  use stats_f2018, only: summarise
  implicit none (type, external)

  call summarise([2, 4, 4, 6])

end program f2018stats

! Output:
! n = 4
! mean = 4
! variance = 2
! histogram = 1 2 1
