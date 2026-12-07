! -----------------------------------------------------------------------------
! 01_walk.f90 - an abstract iterator and a filter wrapped around it
!
! Run:  scripts/run.sh 145-iterators/01_walk.f90
! -----------------------------------------------------------------------------
!
! The table is the phase 81 shape: pairs kept in key order. The iterator
! only walks. The filter holds that iterator and skips keys that are odd.
! A plain do loop over the array would name the index. This names the
! question instead: is there another key, and what is it.

module iter_m
  implicit none (type, external)
  private
  public :: iterator, table_iter, filter_iter, pair

  type :: pair
    integer :: key = 0
    integer :: value = 0
  end type pair

  type, abstract :: iterator
  contains
    procedure(has_i), deferred :: has_next
    procedure(next_i), deferred :: next
  end type iterator

  abstract interface
    logical function has_i(self)
      import :: iterator
      class(iterator), intent(inout) :: self
    end function has_i

    integer function next_i(self)
      import :: iterator
      class(iterator), intent(inout) :: self
    end function next_i
  end interface

  type, extends(iterator) :: table_iter
    type(pair), pointer :: entries(:) => null()
    integer :: n = 0
    integer :: index = 1
  contains
    procedure :: has_next => table_has
    procedure :: next => table_next
  end type table_iter

  type, extends(iterator) :: filter_iter
    class(iterator), allocatable :: inner
    integer :: cached = 0
    logical :: have = .false.
  contains
    procedure :: has_next => filter_has
    procedure :: next => filter_next
  end type filter_iter

contains

  logical function table_has(self)
    class(table_iter), intent(inout) :: self
    table_has = self%index <= self%n
  end function table_has

  integer function table_next(self)
    class(table_iter), intent(inout) :: self
    table_next = self%entries(self%index)%key
    self%index = self%index + 1
  end function table_next

  recursive logical function filter_has(self) result(has)
    class(filter_iter), intent(inout) :: self
    integer :: key
    if (self%have) then
      has = .true.
      return
    end if
    has = .false.
    do while (self%inner%has_next())
      key = self%inner%next()
      if (mod(key, 2) == 0) then
        self%cached = key
        self%have = .true.
        has = .true.
        return
      end if
    end do
  end function filter_has

  integer function filter_next(self)
    class(filter_iter), intent(inout) :: self
    if (.not. self%has_next()) error stop 1
    filter_next = self%cached
    self%have = .false.
  end function filter_next

end module iter_m

program walk
  use iter_m, only: pair, table_iter, filter_iter
  implicit none (type, external)

  type(pair), target :: entries(4)
  type(table_iter) :: rows
  type(filter_iter) :: evens

  entries = [pair(1, 10), pair(2, 20), pair(3, 30), pair(4, 40)]
  rows%entries => entries
  rows%n = 4
  allocate (evens%inner, source=rows)
  do while (evens%has_next())
    print '(i0)', evens%next()
  end do

end program walk

! Output:
! 2
! 4
