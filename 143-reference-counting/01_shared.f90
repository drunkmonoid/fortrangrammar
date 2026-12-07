! -----------------------------------------------------------------------------
! 01_shared.f90 - a buffer released by final procedures
!
! Run:  scripts/run.sh 143-reference-counting/01_shared.f90
! -----------------------------------------------------------------------------
!
! The count and the value are pointers, so assignment would copy the
! address and lose the buffer. Defined assignment does the increment, and
! the final subroutine does the decrement (chapter 19). The last release
! is the one that deallocates. Locals of the main program are not
! finalized, so the copies live in a block.

module shared_m
  implicit none (type, external)
  private
  public :: shared, create, n_freed, assignment(=)

  integer :: n_freed = 0

  type :: shared
    integer, pointer :: count => null()
    integer, pointer :: value => null()
  contains
    final :: drop
  end type shared

  interface assignment(=)
    module procedure assign
  end interface

contains

  subroutine create(item, value)
    type(shared), intent(out) :: item
    integer, intent(in) :: value
    allocate (item%count, item%value)
    item%count = 1
    item%value = value
  end subroutine create

  subroutine release(item)
    type(shared), intent(inout) :: item
    if (.not. associated(item%count)) return
    item%count = item%count - 1
    if (item%count == 0) then
      deallocate (item%count, item%value)
      n_freed = n_freed + 1
    end if
    nullify (item%count, item%value)
  end subroutine release

  subroutine drop(item)
    type(shared), intent(inout) :: item
    call release(item)
  end subroutine drop

  subroutine assign(lhs, rhs)
    type(shared), intent(inout) :: lhs
    type(shared), intent(in) :: rhs
    if (associated(lhs%count, rhs%count)) return
    call release(lhs)
    if (.not. associated(rhs%count)) return
    lhs%count => rhs%count
    lhs%value => rhs%value
    lhs%count = lhs%count + 1
  end subroutine assign

end module shared_m

program shared_demo
  use shared_m, only: shared, create, n_freed, assignment(=)
  implicit none (type, external)

  block
    type(shared) :: a, b, c
    call create(a, 6)
    print '(i0)', a%count
    b = a
    print '(i0)', a%count
    c = b
    print '(i0)', a%count
  end block
  print '(i0)', n_freed

end program shared_demo

! Output:
! 1
! 2
! 3
! 1
