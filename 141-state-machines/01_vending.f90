! -----------------------------------------------------------------------------
! 01_vending.f90 - a transition table of procedure pointers
!
! Run:  scripts/run.sh 141-state-machines/01_vending.f90
! -----------------------------------------------------------------------------
!
! The states and events are enum, bind(c) constants (chapter 04): plain
! integers, not a new type. The table is indexed by the current state and
! the event. A missing transition leaves the state alone.

program vending
  implicit none (type, external)

  enum, bind(c)
    enumerator :: st_idle = 1, st_paid, st_vend
  end enum

  enum, bind(c)
    enumerator :: ev_coin = 1, ev_select, ev_take
  end enum

  abstract interface
    subroutine transition(state)
      integer, intent(inout) :: state
    end subroutine transition
  end interface

  type :: trans_p
    procedure(transition), pointer, nopass :: p => null()
  end type trans_p

  type(trans_p) :: table(3, 3)
  integer :: events(4), state, i

  table(st_idle, ev_coin)%p => pay
  table(st_paid, ev_select)%p => choose
  table(st_vend, ev_take)%p => dispense

  events = [ev_coin, ev_select, ev_take, ev_coin]
  state = st_idle
  do i = 1, size(events)
    if (associated(table(state, events(i))%p)) then
      call table(state, events(i))%p(state)
    end if
    print '(i0)', state
  end do

contains

  subroutine pay(state)
    integer, intent(inout) :: state
    state = st_paid
  end subroutine pay

  subroutine choose(state)
    integer, intent(inout) :: state
    state = st_vend
  end subroutine choose

  subroutine dispense(state)
    integer, intent(inout) :: state
    state = st_idle
  end subroutine dispense

end program vending

! Output:
! 2
! 3
! 1
! 2
