! -----------------------------------------------------------------------------
! 01_dual.f90 - forward-mode derivatives with overloaded arithmetic
!
! Run:  scripts/run.sh 131-dual-numbers/01_dual.f90
! -----------------------------------------------------------------------------
!
! A dual is a value and a derivative. The product rule and the chain rule
! are the operators. sin, exp and log are elemental and extend the
! intrinsics for this type. The polynomial x**2 + 3x + 1 at x = 2 has
! derivative 7 exactly. sin(exp(x)) at 0 is compared with a tolerance.

module dual_m
  use, intrinsic :: iso_fortran_env, only: real64
  implicit none (type, external)
  private
  public :: dual, sin, exp, log
  public :: operator(+), operator(-), operator(*), operator(/)

  type :: dual
    real(real64) :: v = 0.0_real64
    real(real64) :: d = 0.0_real64
  end type dual

  interface operator(+)
    module procedure add
  end interface
  interface operator(-)
    module procedure sub
  end interface
  interface operator(*)
    module procedure mul, mul_real
  end interface
  interface operator(/)
    module procedure div
  end interface
  interface sin
    module procedure sin_dual
  end interface
  interface exp
    module procedure exp_dual
  end interface
  interface log
    module procedure log_dual
  end interface

contains

  elemental type(dual) function add(a, b)
    type(dual), intent(in) :: a, b
    add%v = a%v + b%v
    add%d = a%d + b%d
  end function add

  elemental type(dual) function sub(a, b)
    type(dual), intent(in) :: a, b
    sub%v = a%v - b%v
    sub%d = a%d - b%d
  end function sub

  elemental type(dual) function mul(a, b)
    type(dual), intent(in) :: a, b
    mul%v = a%v * b%v
    mul%d = a%d * b%v + a%v * b%d
  end function mul

  elemental type(dual) function mul_real(a, b)
    real(real64), intent(in) :: a
    type(dual), intent(in) :: b
    mul_real%v = a * b%v
    mul_real%d = a * b%d
  end function mul_real

  elemental type(dual) function div(a, b)
    type(dual), intent(in) :: a, b
    div%v = a%v / b%v
    div%d = (a%d * b%v - a%v * b%d) / (b%v * b%v)
  end function div

  elemental type(dual) function sin_dual(a)
    type(dual), intent(in) :: a
    sin_dual%v = sin(a%v)
    sin_dual%d = a%d * cos(a%v)
  end function sin_dual

  elemental type(dual) function exp_dual(a)
    type(dual), intent(in) :: a
    exp_dual%v = exp(a%v)
    exp_dual%d = a%d * exp_dual%v
  end function exp_dual

  elemental type(dual) function log_dual(a)
    type(dual), intent(in) :: a
    log_dual%v = log(a%v)
    log_dual%d = a%d / a%v
  end function log_dual

end module dual_m

program dual_demo
  use, intrinsic :: iso_fortran_env, only: real64
  use dual_m, only: dual, sin, exp, operator(*), operator(+)
  implicit none (type, external)

  type(dual) :: x, poly, composed
  real(real64) :: expected

  x = dual(2.0_real64, 1.0_real64)
  poly = x * x + 3.0_real64 * x + dual(1.0_real64, 0.0_real64)
  x = dual(0.0_real64, 1.0_real64)
  composed = sin(exp(x))
  expected = cos(1.0_real64)
  print '(l1, 1x, l1)', poly%d == 7.0_real64, abs(composed%d - expected) < 1.0e-12_real64

end program dual_demo

! Output:
! T T
