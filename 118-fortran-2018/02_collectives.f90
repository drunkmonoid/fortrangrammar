! @flags -std=f2018 -fcoarray=single
! -----------------------------------------------------------------------------
! 02_collectives.f90 - co_sum and one event, on a single image
!
! Run:  scripts/run.sh 118-fortran-2018/02_collectives.f90
! -----------------------------------------------------------------------------
!
! co_sum and event post / event wait are Fortran 2018. With one image the
! sum is the value itself, and the event the image posts is the event it
! waits for. event_query under -fcoarray=single does not store a count
! (the variable comes back untouched), so this program stops at the wait.
! form team is also Fortran 2018; under -fcoarray=single it returns
! without running the team, so it stays in chapter 28 as @run no.

program collectives
  use, intrinsic :: iso_fortran_env, only: event_type
  implicit none (type, external)

  type(event_type) :: ready[*]
  integer :: total

  total = this_image() + 6
  call co_sum(total)
  event post (ready[1])
  event wait (ready, until_count=1)
  print '(i0, 1x, i0)', total, num_images()

end program collectives

! Output:
! 7 1
