! -----------------------------------------------------------------------------
! 01_speed.f90 - metres divided by seconds is a speed
!
! Run:  scripts/run.sh 140-units-of-measure/01_speed.f90
! -----------------------------------------------------------------------------
!
! Only the division that means something is defined. There is no + that
! accepts a length and a time. That program is 02_add.f90, and it does
! not compile.

module units_m
  use, intrinsic :: iso_fortran_env, only: real64
  implicit none (type, external)
  private
  public :: metres, seconds, metres_per_second, operator(/)

  type :: metres
    real(real64) :: value = 0.0_real64
  end type metres

  type :: seconds
    real(real64) :: value = 0.0_real64
  end type seconds

  type :: metres_per_second
    real(real64) :: value = 0.0_real64
  end type metres_per_second

  interface operator(/)
    module procedure divide
  end interface

contains

  pure type(metres_per_second) function divide(distance, time)
    type(metres), intent(in) :: distance
    type(seconds), intent(in) :: time
    divide%value = distance%value / time%value
  end function divide

end module units_m

program speed
  use, intrinsic :: iso_fortran_env, only: real64
  use units_m, only: metres, seconds, metres_per_second, operator(/)
  implicit none (type, external)

  type(metres) :: distance
  type(seconds) :: time
  type(metres_per_second) :: result

  distance%value = 10.0_real64
  time%value = 2.0_real64
  result = distance / time
  print '(i0)', nint(result%value)

end program speed

! Output:
! 5
