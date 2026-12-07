! -----------------------------------------------------------------------------
! 01_search.f90 - naive search and Knuth-Morris-Pratt, checked with index
!
! Run:  scripts/run.sh 122-string-search/01_search.f90
! -----------------------------------------------------------------------------
!
! The failure table says how far the pattern can slide after a partial
! match. After a hit, the search resumes from that table, so "aa" inside
! "aaa" is reported twice. index does the same when the next probe starts
! one character after the previous hit.

program search
  implicit none (type, external)

  character(len=*), parameter :: text = 'ababcababc', pattern = 'abab'
  character(len=*), parameter :: overlap = 'aaa', short = 'aa'
  integer :: naive_at(8), kmp_at(8), index_at(8)
  integer :: n_naive, n_kmp, n_index
  logical :: same

  call naive(text, pattern, naive_at, n_naive)
  call kmp(text, pattern, kmp_at, n_kmp)
  call by_index(text, pattern, index_at, n_index)
  same = n_naive == n_kmp .and. n_kmp == n_index
  if (same) same = all(naive_at(1:n_naive) == kmp_at(1:n_kmp)) .and. &
      all(kmp_at(1:n_kmp) == index_at(1:n_index))

  print '(a, *(1x, i0))', 'naive =', naive_at(1:n_naive)
  print '(a, *(1x, i0))', 'kmp =', kmp_at(1:n_kmp)
  print '(a, *(1x, i0))', 'index =', index_at(1:n_index)

  call kmp(overlap, short, kmp_at, n_kmp)
  call by_index(overlap, short, index_at, n_index)
  print '(a, *(1x, i0))', 'overlap =', kmp_at(1:n_kmp)
  print '(l1)', same .and. n_kmp == n_index .and. all(kmp_at(1:n_kmp) == index_at(1:n_index))

contains

  subroutine naive(text, pattern, at, n)
    character(len=*), intent(in) :: text, pattern
    integer, intent(out) :: at(:), n
    integer :: i

    n = 0
    do i = 1, len(text) - len(pattern) + 1
      if (text(i:i + len(pattern) - 1) == pattern) then
        n = n + 1
        at(n) = i
      end if
    end do
  end subroutine naive

  subroutine failure(pattern, fail)
    character(len=*), intent(in) :: pattern
    integer, intent(out) :: fail(:)
    integer :: i, j

    fail(1) = 0
    j = 0
    do i = 2, len(pattern)
      do while (j > 0 .and. pattern(i:i) /= pattern(j + 1:j + 1))
        j = fail(j)
      end do
      if (pattern(i:i) == pattern(j + 1:j + 1)) j = j + 1
      fail(i) = j
    end do
  end subroutine failure

  subroutine kmp(text, pattern, at, n)
    character(len=*), intent(in) :: text, pattern
    integer, intent(out) :: at(:), n
    integer :: fail(len(pattern)), i, j

    call failure(pattern, fail)
    n = 0
    j = 0
    do i = 1, len(text)
      do while (j > 0 .and. text(i:i) /= pattern(j + 1:j + 1))
        j = fail(j)
      end do
      if (text(i:i) == pattern(j + 1:j + 1)) j = j + 1
      if (j == len(pattern)) then
        n = n + 1
        at(n) = i - len(pattern) + 1
        j = fail(j)
      end if
    end do
  end subroutine kmp

  subroutine by_index(text, pattern, at, n)
    character(len=*), intent(in) :: text, pattern
    integer, intent(out) :: at(:), n
    integer :: pos, k

    n = 0
    pos = 1
    do
      if (pos > len(text)) exit
      k = index(text(pos:), pattern)
      if (k == 0) exit
      n = n + 1
      at(n) = pos + k - 1
      pos = pos + k
    end do
  end subroutine by_index

end program search

! Output:
! naive = 1 6
! kmp = 1 6
! index = 1 6
! overlap = 1 2
! T
