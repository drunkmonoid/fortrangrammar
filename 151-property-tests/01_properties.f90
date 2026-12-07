! -----------------------------------------------------------------------------
! 01_properties.f90 - seeded checks for the sort and the rationals
!
! Run:  scripts/run.sh 151-property-tests/01_properties.f90
! -----------------------------------------------------------------------------
!
! random_seed(put=) fixes the stream (chapter 24). Twenty arrays are
! sorted with the insertion sort of phase 121: the result is ordered, and
! it is a permutation of the input. Twenty triples of small integers are
! added as the rationals of phase 125: addition associates, and every
! result is reduced with the sign on the numerator.

module rational_prop_m
  use, intrinsic :: iso_fortran_env, only: int64
  implicit none (type, external)
  private
  public :: rational, rat, operator(+), operator(==), normalised

  type :: rational
    integer(int64) :: num = 0_int64
    integer(int64) :: den = 1_int64
  end type rational

  interface operator(+)
    module procedure add
  end interface
  interface operator(==)
    module procedure eq
  end interface

contains

  pure integer(int64) function gcd(x, y)
    integer(int64), intent(in) :: x, y
    integer(int64) :: a, b, t
    a = abs(x)
    b = abs(y)
    do while (b /= 0_int64)
      t = mod(a, b)
      a = b
      b = t
    end do
    gcd = a
  end function gcd

  pure type(rational) function rat(num, den)
    integer(int64), intent(in) :: num, den
    integer(int64) :: g
    g = gcd(num, den)
    rat%num = num / g
    rat%den = den / g
    if (rat%den < 0_int64) then
      rat%num = -rat%num
      rat%den = -rat%den
    end if
  end function rat

  pure type(rational) function add(x, y) result(z)
    type(rational), intent(in) :: x, y
    z = rat(x%num * y%den + y%num * x%den, x%den * y%den)
  end function add

  pure logical function eq(x, y)
    type(rational), intent(in) :: x, y
    eq = x%num == y%num .and. x%den == y%den
  end function eq

  pure logical function normalised(x)
    type(rational), intent(in) :: x
    normalised = x%den > 0_int64 .and. gcd(x%num, x%den) == 1_int64
  end function normalised

end module rational_prop_m

program properties
  use, intrinsic :: iso_fortran_env, only: int64
  use rational_prop_m, only: rational, rat, operator(+), operator(==), normalised
  implicit none (type, external)

  integer :: seed_size, i, failures, cases, k
  integer, allocatable :: seed(:)
  integer :: values(8), sorted(8)
  integer(int64) :: a, b, c
  type(rational) :: left, right

  call random_seed(size=seed_size)
  allocate (seed(seed_size))
  seed = 42
  call random_seed(put=seed)

  failures = 0
  cases = 0
  do i = 1, 20
    do k = 1, 8
      values(k) = nint(random_unit() * 10.0)
    end do
    sorted = values
    call insertion(sorted)
    cases = cases + 1
    if (.not. ordered(sorted) .or. .not. same_bag(values, sorted)) failures = failures + 1
  end do

  do i = 1, 20
    a = int(1 + nint(random_unit() * 5.0), int64)
    b = int(1 + nint(random_unit() * 5.0), int64)
    c = int(1 + nint(random_unit() * 5.0), int64)
    left = (rat(a, 1_int64) + rat(b, 1_int64)) + rat(c, 1_int64)
    right = rat(a, 1_int64) + (rat(b, 1_int64) + rat(c, 1_int64))
    cases = cases + 1
    if (.not. (left == right) .or. .not. normalised(left)) failures = failures + 1
  end do
  print '(i0, 1x, i0)', cases, failures

contains

  real function random_unit()
    call random_number(random_unit)
  end function random_unit

  pure subroutine insertion(arr)
    integer, intent(inout) :: arr(:)
    integer :: i, j, key
    do i = 2, size(arr)
      key = arr(i)
      j = i - 1
      do while (j >= 1)
        if (arr(j) <= key) exit
        arr(j + 1) = arr(j)
        j = j - 1
      end do
      arr(j + 1) = key
    end do
  end subroutine insertion

  pure logical function ordered(arr)
    integer, intent(in) :: arr(:)
    integer :: i
    ordered = .true.
    do i = 2, size(arr)
      if (arr(i) < arr(i - 1)) ordered = .false.
    end do
  end function ordered

  pure logical function same_bag(x, y)
    integer, intent(in) :: x(:), y(:)
    integer :: i, j, used(size(y))
    logical :: found
    used = 0
    same_bag = .true.
    do i = 1, size(x)
      found = .false.
      do j = 1, size(y)
        if (used(j) == 0 .and. y(j) == x(i)) then
          used(j) = 1
          found = .true.
          exit
        end if
      end do
      if (.not. found) same_bag = .false.
    end do
  end function same_bag

end program properties

! Output:
! 40 0
