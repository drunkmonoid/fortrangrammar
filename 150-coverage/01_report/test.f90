! -----------------------------------------------------------------------------
! test.f90 - the positive argument and the negative one
!
! classify(0) is the branch this program does not take.
! -----------------------------------------------------------------------------

program test_classify
  use classify_m, only: classify
  implicit none (type, external)

  if (classify(2) /= 1) error stop 1
  if (classify(-3) /= -1) error stop 1

end program test_classify
