! -----------------------------------------------------------------------------
! 01_rational.f90 - exact rational arithmetic
!
! Run:  scripts/run.sh 125-rationals/01_rational.f90
! -----------------------------------------------------------------------------
!
! The sign lives in the numerator. The denominator stays positive, and
! gcd has already divided both. The operators are type-bound generics,
! the same shape as chapter 19.

module rational_m
  use, intrinsic :: iso_fortran_env, only: int64
  implicit none (type, external)
  private
  public :: rational, rat

  type :: rational
    integer(int64) :: num = 0_int64
    integer(int64) :: den = 1_int64
  contains
    procedure, private :: add, sub, mul, div, eq, lt
    generic :: operator(+) => add
    generic :: operator(-) => sub
    generic :: operator(*) => mul
    generic :: operator(/) => div
    generic :: operator(==) => eq
    generic :: operator(<) => lt
  end type rational

contains

  pure integer(int64) function gcd(a, b)
    integer(int64), intent(in) :: a, b
    integer(int64) :: x, y, t

    x = abs(a)
    y = abs(b)
    do while (y /= 0_int64)
      t = mod(x, y)
      x = y
      y = t
    end do
    gcd = x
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

  pure type(rational) function add(a, b) result(c)
    class(rational), intent(in) :: a
    class(rational), intent(in) :: b
    c = rat(a%num * b%den + b%num * a%den, a%den * b%den)
  end function add

  pure type(rational) function sub(a, b) result(c)
    class(rational), intent(in) :: a
    class(rational), intent(in) :: b
    c = rat(a%num * b%den - b%num * a%den, a%den * b%den)
  end function sub

  pure type(rational) function mul(a, b) result(c)
    class(rational), intent(in) :: a
    class(rational), intent(in) :: b
    c = rat(a%num * b%num, a%den * b%den)
  end function mul

  pure type(rational) function div(a, b) result(c)
    class(rational), intent(in) :: a
    class(rational), intent(in) :: b
    c = rat(a%num * b%den, a%den * b%num)
  end function div

  pure logical function eq(a, b)
    class(rational), intent(in) :: a, b
    eq = a%num == b%num .and. a%den == b%den
  end function eq

  pure logical function lt(a, b)
    class(rational), intent(in) :: a, b
    lt = a%num * b%den < b%num * a%den
  end function lt

end module rational_m

program rational_demo
  use, intrinsic :: iso_fortran_env, only: int64
  use rational_m, only: rational, rat
  implicit none (type, external)

  type(rational) :: sum
  integer :: k

  sum = rat(0_int64, 1_int64)
  do k = 1, 10
    sum = sum + rat(1_int64, int(k, int64))
  end do
  print '(i0, a, i0)', sum%num, '/', sum%den

end program rational_demo

! Output:
! 7381/2520
