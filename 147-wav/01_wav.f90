! -----------------------------------------------------------------------------
! 01_wav.f90 - a 16-bit PCM header, written and read with stream access
!
! Run:  scripts/run.sh 147-wav/01_wav.f90
! -----------------------------------------------------------------------------
!
! The header is 44 bytes. Integers are stored little-endian by transfer
! into four bytes. On a big-endian host the first byte of the integer 1
! would not be 1, and this program stops. Eight samples follow the header.
! Only the header is read back: rate, channels, and the sample count.

program wav
  use, intrinsic :: iso_fortran_env, only: int8, int16, int32
  implicit none (type, external)

  integer, parameter :: rate = 8000, n_samples = 8
  integer(int8) :: header(44), probe(4)
  integer(int16) :: sample
  integer(int32) :: one, word
  integer :: unit, i, channels, got_rate, data_bytes

  one = 1_int32
  probe = transfer(one, probe)
  if (probe(1) /= 1_int8) error stop 1

  header = 0_int8
  header(1:4) = transfer('RIFF', header(1:4))
  call put32(header, 5, 36 + 2 * n_samples)
  header(9:12) = transfer('WAVE', header(9:12))
  header(13:16) = transfer('fmt ', header(13:16))
  call put32(header, 17, 16)
  call put16(header, 21, 1)
  call put16(header, 23, 1)
  call put32(header, 25, rate)
  call put32(header, 29, rate * 2)
  call put16(header, 33, 2)
  call put16(header, 35, 16)
  header(37:40) = transfer('data', header(37:40))
  call put32(header, 41, 2 * n_samples)

  open (newunit=unit, status='scratch', access='stream', form='unformatted')
  write (unit) header
  do i = 0, n_samples - 1
    sample = int(nint(1000.0 * sin(2.0 * acos(-1.0) * real(i) / n_samples)), int16)
    write (unit) transfer(sample, probe(1:2))
  end do

  read (unit, pos=23) probe(1:2)
  channels = transfer(probe(1:2), 0_int16)
  read (unit, pos=25) probe
  word = transfer(probe, 0_int32)
  got_rate = int(word)
  read (unit, pos=41) probe
  word = transfer(probe, 0_int32)
  data_bytes = int(word)
  close (unit)
  print '(i0, 1x, i0, 1x, i0)', got_rate, channels, data_bytes / 2

contains

  subroutine put32(buf, pos, n)
    integer(int8), intent(inout) :: buf(:)
    integer, intent(in) :: pos
    integer(int32), intent(in) :: n
    integer(int8) :: bytes(4)
    bytes = transfer(n, bytes)
    buf(pos:pos + 3) = bytes
  end subroutine put32

  subroutine put16(buf, pos, n)
    integer(int8), intent(inout) :: buf(:)
    integer, intent(in) :: pos, n
    integer(int8) :: bytes(2)
    bytes = transfer(int(n, int16), bytes)
    buf(pos:pos + 1) = bytes
  end subroutine put16

end program wav

! Output:
! 8000 1 8
