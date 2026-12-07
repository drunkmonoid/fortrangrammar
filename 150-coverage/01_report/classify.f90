! -----------------------------------------------------------------------------
! classify.f90 - a sign function with one branch the test never takes
!
! The zero branch is the line gcov should report as unexecuted.
! -----------------------------------------------------------------------------

module classify_m
  implicit none (type, external)
  private
  public :: classify

contains

  integer function classify(n)
    integer, intent(in) :: n
    if (n > 0) then
      classify = 1
    else if (n < 0) then
      classify = -1
    else
      classify = 0
    end if
  end function classify

end module classify_m
