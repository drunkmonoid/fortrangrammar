! @args 146-wc/sample.txt
! -----------------------------------------------------------------------------
! 01_wc.f90 - lines, words and bytes of the files on the command line
!
! Run:  scripts/run.sh 146-wc/01_wc.f90 146-wc/sample.txt
! -----------------------------------------------------------------------------
!
! A word is a run of characters that are not space, tab or newline. A line
! is a newline character, which is what wc counts. The file is read as a
! stream so the byte count is the file size, not a formatted record length.
! The argument is a path from the directory check_all.sh is run in, which
! is the repository root.

program wc
  implicit none (type, external)

  character(len=:), allocatable :: name
  integer :: unit, bytes, lines, words, i, length
  character(len=1) :: ch
  logical :: in_word

  call get_command_argument(1, length=length)
  allocate (character(len=length) :: name)
  call get_command_argument(1, value=name)
  open (newunit=unit, file=name, access='stream', form='unformatted', &
      status='old', action='read')
  inquire (unit=unit, size=bytes)
  lines = 0
  words = 0
  in_word = .false.
  do i = 1, bytes
    read (unit) ch
    if (ch == new_line('a')) lines = lines + 1
    if (ch == ' ' .or. ch == new_line('a') .or. ch == achar(9)) then
      in_word = .false.
    else if (.not. in_word) then
      words = words + 1
      in_word = .true.
    end if
  end do
  close (unit)
  print '(i0, 1x, i0, 1x, i0)', lines, words, bytes

end program wc

! Output:
! 2 3 14
