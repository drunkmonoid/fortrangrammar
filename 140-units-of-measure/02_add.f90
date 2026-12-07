! @build fail
! -----------------------------------------------------------------------------
! 02_add.f90 - metres plus seconds has no meaning
!
! Run:  scripts/run.sh 140-units-of-measure/02_add.f90
! -----------------------------------------------------------------------------
!
! No operator(+) is defined for these two types, so the statement is
! rejected. Adding the components would compile, and would be the wrong
! demonstration: the components are both real.

program add_metres_to_seconds
  implicit none (type, external)

  type :: metres
    real :: value
  end type metres

  type :: seconds
    real :: value
  end type seconds

  type(metres) :: distance
  type(seconds) :: time

  distance%value = 1.0
  time%value = 1.0
  print *, distance + time

end program add_metres_to_seconds
