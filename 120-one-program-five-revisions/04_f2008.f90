! @flags -std=f2008
! -----------------------------------------------------------------------------
! 04_f2008.f90 - the same statistics, with block, newunit, and do concurrent
!
! Run:  scripts/run.sh 120-one-program-five-revisions/04_f2008.f90
! -----------------------------------------------------------------------------
!
! The three counts exist only inside block. do concurrent writes one
! bin per value, after the scratch file has been read back. The scratch
! file takes the next free unit.

module stats_f2008
  implicit none

contains

  subroutine summarise(x)
    integer, intent(in) :: x(:)
    integer :: n, mean, var, unit, i
    integer :: values(size(x)), bin(size(x))

    n = size(x)
    mean = sum(x) / n
    var = sum((x - mean)**2) / n
    open (newunit=unit, status='scratch')
    write (unit, '(i2)') (x(i), i = 1, n)
    rewind (unit)
    do i = 1, n
      read (unit, '(i2)') values(i)
    end do
    close (unit)
    ! One iteration writes one bin. A read in here would be a shared unit.
    do concurrent (i = 1:n)
      if (values(i) <= 2) then
        bin(i) = 1
      else if (values(i) <= 4) then
        bin(i) = 2
      else
        bin(i) = 3
      end if
    end do
    block
      integer :: h1, h2, h3
      h1 = count(bin == 1)
      h2 = count(bin == 2)
      h3 = count(bin == 3)
      write (*, '(a, i0)') 'n = ', n
      write (*, '(a, i0)') 'mean = ', mean
      write (*, '(a, i0)') 'variance = ', var
      write (*, '(a, 3(1x, i0))') 'histogram =', h1, h2, h3
    end block
  end subroutine summarise

end module stats_f2008

program f2008stats
  use stats_f2008
  implicit none

  call summarise([2, 4, 4, 6])

end program f2008stats

! Output:
! n = 4
! mean = 4
! variance = 2
! histogram = 1 2 1
