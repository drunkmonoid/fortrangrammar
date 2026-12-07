! -----------------------------------------------------------------------------
! 01_utf8.f90 - decode UTF-8 bytes and encode them back
!
! Run:  scripts/run.sh 148-utf8/01_utf8.f90
! -----------------------------------------------------------------------------
!
! Chapter 10 stored characters in the ISO_10646 kind. These are the raw
! bytes: A, U+00E9, U+20AC and U+1D11E. A continuation byte with no lead
! is an error. The decoder does not accept an overlong lead (C0 or C1).

program utf8
  use, intrinsic :: iso_fortran_env, only: int8, int32
  implicit none (type, external)

  integer(int8) :: raw(10), again(10), bad(1)
  integer(int32) :: points(8)
  integer :: n_points, n_bytes, stat

  raw = [iachar('A', int8), int(z'C3', int8), int(z'A9', int8), &
      int(z'E2', int8), int(z'82', int8), int(z'AC', int8), &
      int(z'F0', int8), int(z'9D', int8), int(z'84', int8), int(z'9E', int8)]
  call decode(raw, points, n_points, stat)
  call encode(points(1:n_points), again, n_bytes)
  print '(i0, 1x, i0, 1x, l1)', size(raw), n_points, &
      stat == 0 .and. n_bytes == size(raw) .and. all(again(1:n_bytes) == raw)

  bad(1) = int(z'80', int8)
  call decode(bad, points, n_points, stat)
  print '(l1)', stat /= 0

contains

  subroutine decode(bytes, points, n, stat)
    integer(int8), intent(in) :: bytes(:)
    integer(int32), intent(out) :: points(:)
    integer, intent(out) :: n, stat
    integer :: i, need, k
    integer(int32) :: code, b

    n = 0
    stat = 0
    i = 1
    do while (i <= size(bytes))
      b = iand(int(bytes(i), int32), 255_int32)
      if (b <= 127) then
        need = 1
        code = b
      else if (b >= 192 .and. b <= 223) then
        if (b < 194) then
          stat = 1
          return
        end if
        need = 2
        code = iand(b, 31_int32)
      else if (b >= 224 .and. b <= 239) then
        need = 3
        code = iand(b, 15_int32)
      else if (b >= 240 .and. b <= 244) then
        need = 4
        code = iand(b, 7_int32)
      else
        stat = 1
        return
      end if
      if (i + need - 1 > size(bytes)) then
        stat = 1
        return
      end if
      do k = 1, need - 1
        b = iand(int(bytes(i + k), int32), 255_int32)
        if (b < 128 .or. b > 191) then
          stat = 1
          return
        end if
        code = ior(ishft(code, 6), iand(b, 63_int32))
      end do
      n = n + 1
      points(n) = code
      i = i + need
    end do
  end subroutine decode

  subroutine encode(points, bytes, n)
    integer(int32), intent(in) :: points(:)
    integer(int8), intent(out) :: bytes(:)
    integer, intent(out) :: n
    integer :: i
    integer(int32) :: code

    n = 0
    do i = 1, size(points)
      code = points(i)
      if (code <= 127) then
        n = n + 1
        bytes(n) = int(code, int8)
      else if (code <= 2047) then
        bytes(n + 1) = int(ior(192_int32, ishft(code, -6)), int8)
        bytes(n + 2) = int(ior(128_int32, iand(code, 63_int32)), int8)
        n = n + 2
      else if (code <= 65535) then
        bytes(n + 1) = int(ior(224_int32, ishft(code, -12)), int8)
        bytes(n + 2) = int(ior(128_int32, iand(ishft(code, -6), 63_int32)), int8)
        bytes(n + 3) = int(ior(128_int32, iand(code, 63_int32)), int8)
        n = n + 3
      else
        bytes(n + 1) = int(ior(240_int32, ishft(code, -18)), int8)
        bytes(n + 2) = int(ior(128_int32, iand(ishft(code, -12), 63_int32)), int8)
        bytes(n + 3) = int(ior(128_int32, iand(ishft(code, -6), 63_int32)), int8)
        bytes(n + 4) = int(ior(128_int32, iand(code, 63_int32)), int8)
        n = n + 4
      end if
    end do
  end subroutine encode

end program utf8

! Output:
! 10 4 T
! T
