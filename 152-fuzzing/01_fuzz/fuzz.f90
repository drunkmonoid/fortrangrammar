! -----------------------------------------------------------------------------
! fuzz.f90 - seeded byte strings for the phase 83 lexer
!
! The lexer module is copied out of 83-lexer/01_lexer.f90 by build.sh.
! Every call must return tokens or a status. A crash or a hang is a
! failure of this chapter.
! -----------------------------------------------------------------------------

program fuzz
  use, intrinsic :: iso_fortran_env, only: int64
  use lexer_m, only: tokenize, token_t
  implicit none (type, external)

  integer, parameter :: n_cases = 2000
  integer(int64) :: state
  integer :: i, n, length, k, stat, accepted, rejected
  character(len=12) :: text
  type(token_t), allocatable :: tokens(:)

  state = 1_int64
  accepted = 0
  rejected = 0
  do i = 1, n_cases
    ! The low bits of this modulus (phase 97) have a short cycle, so a
    ! length taken from them is the same for every string. The high byte
    ! is not stuck.
    length = int(mod(next_state() / 256_int64, 9_int64))
    do k = 1, length
      text(k:k) = achar(int(mod(next_state(), 256_int64)))
    end do
    call tokenize(text(1:length), tokens, n, stat)
    if (stat == 0) then
      accepted = accepted + 1
    else
      rejected = rejected + 1
    end if
  end do
  print '(i0, 1x, i0)', accepted, rejected

contains

  integer(int64) function next_state()
    state = mod(25173_int64 * state + 13849_int64, 65536_int64)
    next_state = state
  end function next_state

end program fuzz
