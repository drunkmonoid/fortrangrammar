! -----------------------------------------------------------------------------
! 01_sorts.f90 - insertion, merge, quick, and a stable index sort
!
! Run:  scripts/run.sh 121-sorting/01_sorts.f90
! -----------------------------------------------------------------------------
!
! All four sort the same array. The index sort orders positions, not
! values, and it keeps the earlier copy of a tie. gfortran 15 still wants
! the recursive keyword on a procedure that calls itself.

program sorts
  implicit none (type, external)

  integer, parameter :: raw(*) = [3, 1, 2, 1, 5, 4]
  integer :: by_insert(size(raw)), by_merge(size(raw)), by_quick(size(raw))
  integer :: work(size(raw)), idx(size(raw)), i
  logical :: stable

  by_insert = raw
  by_merge = raw
  by_quick = raw
  call insertion(by_insert)
  call merge_sort(by_merge, work, 1, size(raw))
  call quick_sort(by_quick, 1, size(raw))
  call index_sort(raw, idx)

  stable = .true.
  do i = 2, size(raw)
    if (raw(idx(i)) == raw(idx(i - 1)) .and. idx(i) < idx(i - 1)) stable = .false.
  end do

  print '(a, *(1x, i0))', 'sorted =', by_insert
  print '(l1, 3(1x, l1))', all(by_merge == by_insert), all(by_quick == by_insert), &
      all(raw(idx) == by_insert), stable

contains

  pure subroutine insertion(a)
    integer, intent(inout) :: a(:)
    integer :: i, j, key

    do i = 2, size(a)
      key = a(i)
      j = i - 1
      do while (j >= 1)
        if (a(j) <= key) exit
        a(j + 1) = a(j)
        j = j - 1
      end do
      a(j + 1) = key
    end do
  end subroutine insertion

  pure recursive subroutine merge_sort(a, work, lo, hi)
    integer, intent(inout) :: a(:), work(:)
    integer, intent(in) :: lo, hi
    integer :: mid, i, j, k

    if (lo >= hi) return
    mid = (lo + hi) / 2
    call merge_sort(a, work, lo, mid)
    call merge_sort(a, work, mid + 1, hi)
    i = lo
    j = mid + 1
    k = lo
    do while (i <= mid .and. j <= hi)
      if (a(i) <= a(j)) then
        work(k) = a(i)
        i = i + 1
      else
        work(k) = a(j)
        j = j + 1
      end if
      k = k + 1
    end do
    do while (i <= mid)
      work(k) = a(i)
      i = i + 1
      k = k + 1
    end do
    do while (j <= hi)
      work(k) = a(j)
      j = j + 1
      k = k + 1
    end do
    a(lo:hi) = work(lo:hi)
  end subroutine merge_sort

  pure recursive subroutine quick_sort(a, lo, hi)
    integer, intent(inout) :: a(:)
    integer, intent(in) :: lo, hi
    integer :: mid, i, j, pivot

    if (hi - lo < 1) return
    if (hi - lo == 1) then
      if (a(lo) > a(hi)) call swap(a(lo), a(hi))
      return
    end if
    mid = (lo + hi) / 2
    if (a(mid) < a(lo)) call swap(a(lo), a(mid))
    if (a(hi) < a(lo)) call swap(a(lo), a(hi))
    if (a(hi) < a(mid)) call swap(a(mid), a(hi))
    call swap(a(mid), a(hi))
    pivot = a(hi)
    i = lo
    do j = lo, hi - 1
      if (a(j) <= pivot) then
        call swap(a(i), a(j))
        i = i + 1
      end if
    end do
    call swap(a(i), a(hi))
    call quick_sort(a, lo, i - 1)
    call quick_sort(a, i + 1, hi)
  end subroutine quick_sort

  pure subroutine swap(x, y)
    integer, intent(inout) :: x, y
    integer :: tmp
    tmp = x
    x = y
    y = tmp
  end subroutine swap

  pure subroutine index_sort(a, idx)
    integer, intent(in) :: a(:)
    integer, intent(out) :: idx(:)
    integer :: i, j, key

    do i = 1, size(a)
      idx(i) = i
    end do
    do i = 2, size(a)
      key = idx(i)
      j = i - 1
      do while (j >= 1)
        if (a(idx(j)) <= a(key)) exit
        idx(j + 1) = idx(j)
        j = j - 1
      end do
      idx(j + 1) = key
    end do
  end subroutine index_sort

end program sorts

! Output:
! sorted = 1 1 2 3 4 5
! T T T T
