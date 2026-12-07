! -----------------------------------------------------------------------------
! 01_lcs.f90 - longest common subsequence and Levenshtein distance
!
! Run:  scripts/run.sh 123-dynamic-programming/01_lcs.f90
! -----------------------------------------------------------------------------
!
! Both tables are filled left to right, top to bottom. The subsequence is
! one traceback of the length table, so a tie prefers the character from
! the first string. An empty string has length 0 and an edit distance
! equal to the other string's length.

program lcs_demo
  implicit none (type, external)

  character(len=:), allocatable :: sub
  integer :: length, dist

  call longest('kitten', 'sitting', sub, length)
  dist = edit('kitten', 'sitting')
  print '(a, 1x, i0, 1x, a)', 'lcs =', length, sub
  print '(a, 1x, i0)', 'edit =', dist
  call longest('', 'abc', sub, length)
  print '(a, 1x, i0)', 'empty lcs =', length
  print '(a, 1x, i0)', 'empty edit =', edit('', 'abc')

contains

  subroutine longest(a, b, sub, length)
    character(len=*), intent(in) :: a, b
    character(len=:), allocatable, intent(out) :: sub
    integer, intent(out) :: length
    integer :: table(0:len(a), 0:len(b))
    integer :: i, j, n
    character(len=len(a)) :: buf

    table = 0
    do i = 1, len(a)
      do j = 1, len(b)
        if (a(i:i) == b(j:j)) then
          table(i, j) = table(i - 1, j - 1) + 1
        else
          table(i, j) = max(table(i - 1, j), table(i, j - 1))
        end if
      end do
    end do
    length = table(len(a), len(b))
    n = length
    buf = ''
    i = len(a)
    j = len(b)
    do while (i > 0 .and. j > 0)
      if (a(i:i) == b(j:j)) then
        buf(n:n) = a(i:i)
        n = n - 1
        i = i - 1
        j = j - 1
      else if (table(i - 1, j) >= table(i, j - 1)) then
        i = i - 1
      else
        j = j - 1
      end if
    end do
    if (length == 0) then
      sub = ''
    else
      sub = buf(1:length)
    end if
  end subroutine longest

  pure integer function edit(a, b)
    character(len=*), intent(in) :: a, b
    integer :: table(0:len(a), 0:len(b))
    integer :: i, j, cost

    do i = 0, len(a)
      table(i, 0) = i
    end do
    do j = 0, len(b)
      table(0, j) = j
    end do
    do i = 1, len(a)
      do j = 1, len(b)
        if (a(i:i) == b(j:j)) then
          cost = 0
        else
          cost = 1
        end if
        table(i, j) = min(table(i - 1, j) + 1, table(i, j - 1) + 1, &
            table(i - 1, j - 1) + cost)
      end do
    end do
    edit = table(len(a), len(b))
  end function edit

end program lcs_demo

! Output:
! lcs = 4 ittn
! edit = 3
! empty lcs = 0
! empty edit = 3
