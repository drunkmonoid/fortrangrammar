! -----------------------------------------------------------------------------
! 01_bus.f90 - an abstract handler and a fixed-capacity bus
!
! Run:  scripts/run.sh 142-observers/01_bus.f90
! -----------------------------------------------------------------------------
!
! The bus stores handlers in a fixed array of wrapper types. Growing an
! array of polymorphic components is what chapter 20 found gfortran 15
! mishandles, so the capacity is four and it is not reallocated.

module bus_m
  implicit none (type, external)
  private
  public :: handler, counter, recorder, slot, publish

  type, abstract :: handler
  contains
    procedure(notify_i), deferred :: notify
  end type handler

  abstract interface
    subroutine notify_i(self, event)
      import :: handler
      class(handler), intent(inout) :: self
      integer, intent(in) :: event
    end subroutine notify_i
  end interface

  type, extends(handler) :: counter
    integer :: n = 0
  contains
    procedure :: notify => count_up
  end type counter

  type, extends(handler) :: recorder
    integer :: last = 0
  contains
    procedure :: notify => record
  end type recorder

  type :: slot
    class(handler), allocatable :: item
  end type slot

contains

  subroutine count_up(self, event)
    class(counter), intent(inout) :: self
    integer, intent(in) :: event
    self%n = self%n + 1
  end subroutine count_up

  subroutine record(self, event)
    class(recorder), intent(inout) :: self
    integer, intent(in) :: event
    self%last = event
  end subroutine record

  subroutine publish(bus, n, event)
    type(slot), intent(inout) :: bus(:)
    integer, intent(in) :: n, event
    integer :: i
    do i = 1, n
      call bus(i)%item%notify(event)
    end do
  end subroutine publish

end module bus_m

program bus_demo
  use bus_m, only: counter, recorder, slot, publish
  implicit none (type, external)

  type(slot) :: bus(4)
  type(counter) :: counted
  type(recorder) :: recorded
  integer :: n, events(3), i, total, last

  allocate (bus(1)%item, source=counted)
  allocate (bus(2)%item, source=recorded)
  n = 2
  events = [3, 1, 4]
  do i = 1, size(events)
    call publish(bus, n, events(i))
  end do

  total = 0
  last = 0
  select type (item => bus(1)%item)
  type is (counter)
    total = item%n
  end select
  select type (item => bus(2)%item)
  type is (recorder)
    last = item%last
  end select
  print '(i0, 1x, i0)', total, last

end program bus_demo

! Output:
! 3 4
