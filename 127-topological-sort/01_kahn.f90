! -----------------------------------------------------------------------------
! 01_kahn.f90 - Kahn's algorithm, then the same graph with a cycle
!
! Run:  scripts/run.sh 127-topological-sort/01_kahn.f90
! -----------------------------------------------------------------------------
!
! Chapter 14 compiles constants, then physics (which uses constants), then
! main (which uses both). That is the edge list here: an edge u -> v means
! u must be built before v. constants is 1, physics is 2, main is 3.
! The extra edge main -> constants closes a cycle, and Kahn stops with
! vertices still unprocessed.

program kahn
  implicit none (type, external)

  integer :: order(3), n_order
  logical :: cyclic

  call topo(order, n_order, cyclic, with_cycle=.false.)
  print '(a, *(1x, i0))', 'order =', order(1:n_order)
  call topo(order, n_order, cyclic, with_cycle=.true.)
  print '(a, l1)', 'cycle: ', cyclic

contains

  subroutine topo(order, n_order, cyclic, with_cycle)
    integer, intent(out) :: order(:)
    integer, intent(out) :: n_order
    logical, intent(out) :: cyclic
    logical, intent(in) :: with_cycle
    integer :: indeg(3), queue(3), head, tail, u, v
    integer :: to(4), next(4), first(3), n_edges, e, k
    integer :: edges(2, 4), n_e

    n_e = 3
    edges(:, 1) = [1, 2]
    edges(:, 2) = [1, 3]
    edges(:, 3) = [2, 3]
    if (with_cycle) then
      n_e = 4
      edges(:, 4) = [3, 1]
    end if

    indeg = 0
    first = 0
    n_edges = 0
    do k = 1, n_e
      u = edges(1, k)
      v = edges(2, k)
      n_edges = n_edges + 1
      to(n_edges) = v
      next(n_edges) = first(u)
      first(u) = n_edges
      indeg(v) = indeg(v) + 1
    end do

    head = 1
    tail = 0
    do u = 1, 3
      if (indeg(u) == 0) then
        tail = tail + 1
        queue(tail) = u
      end if
    end do
    n_order = 0
    do while (head <= tail)
      u = queue(head)
      head = head + 1
      n_order = n_order + 1
      order(n_order) = u
      e = first(u)
      do while (e /= 0)
        indeg(to(e)) = indeg(to(e)) - 1
        if (indeg(to(e)) == 0) then
          tail = tail + 1
          queue(tail) = to(e)
        end if
        e = next(e)
      end do
    end do
    cyclic = n_order < 3
  end subroutine topo

end program kahn

! Output:
! order = 1 2 3
! cycle: T
