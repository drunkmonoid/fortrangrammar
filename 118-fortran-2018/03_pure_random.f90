! @flags -std=f2018
! -----------------------------------------------------------------------------
! 03_pure_random.f90 - random_init, and error stop inside a pure procedure
!
! Run:  scripts/run.sh 118-fortran-2018/03_pure_random.f90
! -----------------------------------------------------------------------------
!
! Fortran 2018 allows error stop in a pure procedure. The stop is the
! failure path; this run takes the other one. random_init asks for a
! repeatable stream. The value still depends on the compiler, so the
! program prints only that it landed in [0, 1).

module check_m
  implicit none (type, external)

contains

  pure integer function next(n)
    integer, intent(in) :: n
    if (n < 0) error stop 1
    next = n + 1
  end function next

end module check_m

program pure_random
  use, intrinsic :: iso_fortran_env, only: real64
  use check_m, only: next
  implicit none (type, external)

  real(real64) :: x

  call random_init(repeatable=.true., image_distinct=.true.)
  call random_number(x)
  print '(l1, 1x, l1)', x >= 0.0_real64 .and. x < 1.0_real64, next(4) == 5

end program pure_random

! Output:
! T T
