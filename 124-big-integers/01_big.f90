! -----------------------------------------------------------------------------
! 01_big.f90 - non-negative integers in base 10**9
!
! Run:  scripts/run.sh 124-big-integers/01_big.f90
! -----------------------------------------------------------------------------
!
! Each limb is an int64 in 0 .. 10**9-1, least significant limb first.
! 30! is repeated multiplication by a small integer. 2**50 * 2**50 uses
! the full product and must equal 2**100. A limb product fits in int64:
! 10**9 * 10**9 is 10**18, and signed int64 holds up to about 9*10**18.

module big_m
  use, intrinsic :: iso_fortran_env, only: int64
  implicit none (type, external)
  private
  public :: big, from_int, add, mul_small, mul, to_decimal

  integer(int64), parameter :: base = 1000000000_int64

  type :: big
    integer(int64), allocatable :: limb(:)
  end type big

contains

  function from_int(n) result(b)
    integer(int64), intent(in) :: n
    type(big) :: b
    allocate (b%limb(1))
    b%limb(1) = n
  end function from_int

  subroutine push(b, value)
    type(big), intent(inout) :: b
    integer(int64), intent(in) :: value
    integer(int64), allocatable :: tmp(:)

    allocate (tmp(size(b%limb) + 1))
    tmp(1:size(b%limb)) = b%limb
    tmp(size(tmp)) = value
    call move_alloc(tmp, b%limb)
  end subroutine push

  subroutine trim_zero(b)
    type(big), intent(inout) :: b
    integer :: n

    n = size(b%limb)
    do while (n > 1 .and. b%limb(n) == 0_int64)
      n = n - 1
    end do
    if (n < size(b%limb)) b%limb = b%limb(1:n)
  end subroutine trim_zero

  subroutine mul_small(b, k)
    type(big), intent(inout) :: b
    integer(int64), intent(in) :: k
    integer(int64) :: carry, prod
    integer :: i

    carry = 0_int64
    do i = 1, size(b%limb)
      prod = b%limb(i) * k + carry
      b%limb(i) = mod(prod, base)
      carry = prod / base
    end do
    do while (carry > 0_int64)
      call push(b, mod(carry, base))
      carry = carry / base
    end do
  end subroutine mul_small

  function add(a, b) result(c)
    type(big), intent(in) :: a, b
    type(big) :: c
    integer(int64) :: carry, sum
    integer :: i, n

    n = max(size(a%limb), size(b%limb))
    allocate (c%limb(n))
    c%limb = 0_int64
    carry = 0_int64
    do i = 1, n
      sum = carry
      if (i <= size(a%limb)) sum = sum + a%limb(i)
      if (i <= size(b%limb)) sum = sum + b%limb(i)
      c%limb(i) = mod(sum, base)
      carry = sum / base
    end do
    if (carry > 0_int64) call push(c, carry)
  end function add

  function mul(a, b) result(c)
    type(big), intent(in) :: a, b
    type(big) :: c
    integer(int64) :: acc, carry
    integer :: i, j

    allocate (c%limb(size(a%limb) + size(b%limb)))
    c%limb = 0_int64
    do i = 1, size(a%limb)
      carry = 0_int64
      do j = 1, size(b%limb)
        acc = c%limb(i + j - 1) + a%limb(i) * b%limb(j) + carry
        c%limb(i + j - 1) = mod(acc, base)
        carry = acc / base
      end do
      c%limb(i + size(b%limb)) = c%limb(i + size(b%limb)) + carry
    end do
    call trim_zero(c)
  end function mul

  function to_decimal(b) result(text)
    type(big), intent(in) :: b
    character(len=:), allocatable :: text
    character(len=16) :: piece
    character(len=80) :: buf
    integer :: n, i, w

    write (piece, '(i0)') b%limb(size(b%limb))
    piece = adjustl(piece)
    w = len_trim(piece)
    buf(1:w) = piece(1:w)
    n = w
    do i = size(b%limb) - 1, 1, -1
      write (piece, '(i9.9)') b%limb(i)
      buf(n + 1:n + 9) = piece(1:9)
      n = n + 9
    end do
    text = buf(1:n)
  end function to_decimal

end module big_m

program big_demo
  use, intrinsic :: iso_fortran_env, only: int64
  use big_m, only: big, from_int, add, mul_small, mul, to_decimal
  implicit none (type, external)

  type(big) :: fact, pow, half, squared, carried
  integer :: i

  fact = from_int(1_int64)
  do i = 2, 30
    call mul_small(fact, int(i, int64))
  end do

  pow = from_int(1_int64)
  do i = 1, 100
    call mul_small(pow, 2_int64)
  end do

  half = from_int(1_int64)
  do i = 1, 50
    call mul_small(half, 2_int64)
  end do
  squared = mul(half, half)
  carried = add(from_int(999999999_int64), from_int(1_int64))

  print '(a)', to_decimal(fact)
  print '(a)', to_decimal(pow)
  print '(l1)', to_decimal(squared) == to_decimal(pow) .and. &
      to_decimal(carried) == '1000000000'

end program big_demo

! Output:
! 265252859812191058636308480000000
! 1267650600228229401496703205376
! T
