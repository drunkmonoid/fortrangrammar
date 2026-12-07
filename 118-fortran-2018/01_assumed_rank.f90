! @flags -std=f2018
! -----------------------------------------------------------------------------
! 01_assumed_rank.f90 - assumed rank, select rank, implicit none (type, external)
!
! Run:  scripts/run.sh 118-fortran-2018/01_assumed_rank.f90
! -----------------------------------------------------------------------------
!
! An assumed-rank dummy is the Fortran side of a C descriptor
! (CFI_cdesc_t, chapter 58). select rank reads the rank the descriptor
! carried. implicit none (type, external) is the Fortran 2018 form: it
! also rejects an undeclared external procedure.

program assumed_rank
  implicit none (type, external)

  integer :: scalar, row(3)

  scalar = 4
  row = [1, 2, 3]
  call show(scalar)
  call show(row)

contains

  subroutine show(a)
    integer, intent(in) :: a(..)

    select rank (a)
    rank (0)
      print '(i0)', a
    rank (1)
      print '(i0)', sum(a)
    rank default
      print '(i0)', -1
    end select
  end subroutine show

end program assumed_rank

! Output:
! 4
! 6
