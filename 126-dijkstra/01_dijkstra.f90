! -----------------------------------------------------------------------------
! 01_dijkstra.f90 - shortest paths on a small weighted graph
!
! Run:  scripts/run.sh 126-dijkstra/01_dijkstra.f90
! -----------------------------------------------------------------------------
!
! The heap is the phase 77 shape: parent at i/2, children at 2i and 2i+1,
! ordered by distance. The adjacency list is the phase 80 shape, plus a
! weight on each edge. Neither module is linked; both are copied here.
! Vertex 5 has no edge, so its distance stays the sentinel.

program dijkstra
  implicit none (type, external)

  integer, parameter :: n = 5, unset = -1
  integer :: head(n), to(16), weight(16), next(16), n_edges
  integer :: dist(n), heap_d(32), heap_v(32), heap_n
  integer :: u, v, e, nd, d

  head = 0
  n_edges = 0
  call add_undirected(1, 2, 1)
  call add_undirected(2, 3, 2)
  call add_undirected(1, 4, 4)
  call add_undirected(3, 4, 1)

  dist = unset
  dist(1) = 0
  heap_n = 0
  call push(0, 1)
  do while (heap_n > 0)
    call pop(d, u)
    if (d /= dist(u)) cycle
    e = head(u)
    do while (e /= 0)
      v = to(e)
      nd = d + weight(e)
      if (dist(v) == unset .or. nd < dist(v)) then
        dist(v) = nd
        call push(nd, v)
      end if
      e = next(e)
    end do
  end do
  print '(i0, 4(1x, i0))', dist

contains

  subroutine add_edge(u, v, w)
    integer, intent(in) :: u, v, w
    n_edges = n_edges + 1
    to(n_edges) = v
    weight(n_edges) = w
    next(n_edges) = head(u)
    head(u) = n_edges
  end subroutine add_edge

  subroutine add_undirected(u, v, w)
    integer, intent(in) :: u, v, w
    call add_edge(u, v, w)
    call add_edge(v, u, w)
  end subroutine add_undirected

  subroutine push(d, v)
    integer, intent(in) :: d, v
    integer :: i, parent
    heap_n = heap_n + 1
    heap_d(heap_n) = d
    heap_v(heap_n) = v
    i = heap_n
    do while (i > 1)
      parent = i / 2
      if (heap_d(i) < heap_d(parent)) then
        call swap_heap(i, parent)
        i = parent
      else
        exit
      end if
    end do
  end subroutine push

  subroutine pop(d, v)
    integer, intent(out) :: d, v
    integer :: i, left, right, smallest
    d = heap_d(1)
    v = heap_v(1)
    heap_d(1) = heap_d(heap_n)
    heap_v(1) = heap_v(heap_n)
    heap_n = heap_n - 1
    i = 1
    do while (2 * i <= heap_n)
      left = 2 * i
      right = left + 1
      smallest = i
      if (heap_d(left) < heap_d(smallest)) smallest = left
      if (right <= heap_n) then
        if (heap_d(right) < heap_d(smallest)) smallest = right
      end if
      if (smallest == i) exit
      call swap_heap(i, smallest)
      i = smallest
    end do
  end subroutine pop

  subroutine swap_heap(i, j)
    integer, intent(in) :: i, j
    integer :: td, tv
    td = heap_d(i)
    tv = heap_v(i)
    heap_d(i) = heap_d(j)
    heap_v(i) = heap_v(j)
    heap_d(j) = td
    heap_v(j) = tv
  end subroutine swap_heap

end program dijkstra

! Output:
! 0 1 3 4 -1
