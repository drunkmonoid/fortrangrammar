! @build fail
! @flags -std=f2018
! -----------------------------------------------------------------------------
! 04_sind.f90 - sind is Fortran 2023
!
! Run:  scripts/run.sh 118-fortran-2018/04_sind.f90
! -----------------------------------------------------------------------------
!
! gfortran 15 implements sind. -std=f2018 rejects it. The degree functions
! that do compile are in chapter 26, under the default -std=f2023.

program uses_sind
  use, intrinsic :: iso_fortran_env, only: real64
  implicit none (type, external)

  print '(f0.1)', sind(30.0_real64)

end program uses_sind
