! -----------------------------------------------------------------------------
! 01_matrix.f90 - a dense matrix type checked against matmul
!
! Run:  scripts/run.sh 144-matrix-type/01_matrix.f90
! -----------------------------------------------------------------------------
!
! Storage is an allocatable array. The product is the intrinsic matmul,
! and a shape that does not conform returns a status instead of a matrix.
! The values are integers, so the comparison is exact.

module matrix_m
  implicit none (type, external)
  private
  public :: matrix, multiply, operator(+), transposed

  type :: matrix
    integer, allocatable :: value(:, :)
  end type matrix

  interface operator(+)
    module procedure add
  end interface

contains

  function add(a, b) result(c)
    type(matrix), intent(in) :: a, b
    type(matrix) :: c
    c%value = a%value + b%value
  end function add

  function transposed(a) result(c)
    type(matrix), intent(in) :: a
    type(matrix) :: c
    c%value = transpose(a%value)
  end function transposed

  subroutine multiply(a, b, c, stat)
    type(matrix), intent(in) :: a, b
    type(matrix), intent(out) :: c
    integer, intent(out) :: stat
    if (size(a%value, 2) /= size(b%value, 1)) then
      stat = 1
      return
    end if
    c%value = matmul(a%value, b%value)
    stat = 0
  end subroutine multiply

end module matrix_m

program matrix_demo
  use matrix_m, only: matrix, multiply, operator(+), transposed
  implicit none (type, external)

  type(matrix) :: a, b, c, bad, sum, flipped
  integer :: left(2, 2), right(2, 2), tall(3, 1), stat

  left = reshape([1, 3, 2, 4], [2, 2])
  right = reshape([5, 7, 6, 8], [2, 2])
  a%value = left
  b%value = right
  call multiply(a, b, c, stat)
  sum = a + a
  flipped = transposed(a)
  print '(l1)', stat == 0 .and. all(c%value == matmul(left, right)) .and. &
      all(sum%value == 2 * left) .and. all(flipped%value == transpose(left))

  tall(:, 1) = [1, 2, 3]
  bad%value = tall
  call multiply(a, bad, c, stat)
  print '(l1)', stat /= 0

end program matrix_demo

! Output:
! T
! T
