! -----------------------------------------------------------------------------
! 01_bits.f90 - sets packed in int64 words, and a bit sieve
!
! Run:  scripts/run.sh 128-bit-sets/01_bits.f90
! -----------------------------------------------------------------------------
!
! Bit i of word i/64+1 is member i. popcnt is the size (chapter 26).
! The sieve marks composites up to 9999; the unset bits from 2 on are
! the primes below 10 000, and there are 1229 of them.

module bitset_m
  use, intrinsic :: iso_fortran_env, only: int64
  implicit none (type, external)
  private
  public :: bitset, insert, remove, member, union, intersection, size_of

  type :: bitset
    integer(int64), allocatable :: word(:)
  end type bitset

contains

  subroutine ensure(a, index)
    type(bitset), intent(inout) :: a
    integer, intent(in) :: index
    integer(int64), allocatable :: tmp(:)
    integer :: need

    need = index / 64 + 1
    if (.not. allocated(a%word)) then
      allocate (a%word(need))
      a%word = 0_int64
    else if (need > size(a%word)) then
      allocate (tmp(need))
      tmp = 0_int64
      tmp(1:size(a%word)) = a%word
      call move_alloc(tmp, a%word)
    end if
  end subroutine ensure

  subroutine insert(a, index)
    type(bitset), intent(inout) :: a
    integer, intent(in) :: index
    call ensure(a, index)
    a%word(index / 64 + 1) = ibset(a%word(index / 64 + 1), mod(index, 64))
  end subroutine insert

  subroutine remove(a, index)
    type(bitset), intent(inout) :: a
    integer, intent(in) :: index
    integer :: w
    if (.not. allocated(a%word)) return
    w = index / 64 + 1
    if (w > size(a%word)) return
    a%word(w) = ibclr(a%word(w), mod(index, 64))
  end subroutine remove

  pure logical function member(a, index)
    type(bitset), intent(in) :: a
    integer, intent(in) :: index
    integer :: w
    member = .false.
    if (.not. allocated(a%word)) return
    w = index / 64 + 1
    if (w > size(a%word)) return
    member = btest(a%word(w), mod(index, 64))
  end function member

  function union(a, b) result(c)
    type(bitset), intent(in) :: a, b
    type(bitset) :: c
    integer :: i, n
    n = 0
    if (allocated(a%word)) n = size(a%word)
    if (allocated(b%word)) n = max(n, size(b%word))
    allocate (c%word(n))
    c%word = 0_int64
    if (allocated(a%word)) c%word(1:size(a%word)) = a%word
    if (allocated(b%word)) then
      do i = 1, size(b%word)
        c%word(i) = ior(c%word(i), b%word(i))
      end do
    end if
  end function union

  function intersection(a, b) result(c)
    type(bitset), intent(in) :: a, b
    type(bitset) :: c
    integer :: i, n
    n = 0
    if (allocated(a%word) .and. allocated(b%word)) n = min(size(a%word), size(b%word))
    allocate (c%word(max(n, 1)))
    c%word = 0_int64
    do i = 1, n
      c%word(i) = iand(a%word(i), b%word(i))
    end do
  end function intersection

  pure integer function size_of(a)
    type(bitset), intent(in) :: a
    integer :: i
    size_of = 0
    if (.not. allocated(a%word)) return
    do i = 1, size(a%word)
      size_of = size_of + popcnt(a%word(i))
    end do
  end function size_of

end module bitset_m

program bits
  use bitset_m, only: bitset, insert, remove, member, union, intersection, size_of
  implicit none (type, external)

  type(bitset) :: a, b, primes
  integer :: p, m, count

  call insert(a, 1)
  call insert(a, 3)
  call insert(a, 5)
  call remove(a, 5)
  call insert(b, 3)
  call insert(b, 4)
  print '(i0, 1x, i0, 1x, i0, 1x, l1)', size_of(a), size_of(union(a, b)), &
      size_of(intersection(a, b)), member(a, 3) .and. .not. member(a, 5)

  do p = 2, int(sqrt(9999.0))
    if (member(primes, p)) cycle
    do m = p * p, 9999, p
      call insert(primes, m)
    end do
  end do
  count = 0
  do m = 2, 9999
    if (.not. member(primes, m)) count = count + 1
  end do
  print '(i0)', count

end program bits

! Output:
! 2 3 1 T
! 1229
