! -----------------------------------------------------------------------------
! 01_log.f90 - a module logger and a logger object
!
! Run:  scripts/run.sh 149-logging/01_log.f90
! -----------------------------------------------------------------------------
!
! Both write into a character buffer that the program prints, so the
! result does not depend on which unit the log would have used. The
! module keeps one level for the whole program (chapter 14). The object
! carries its own level, so two loggers in one program can disagree.

module log_mod
  implicit none (type, external)
  private
  public :: level_error, level_warn, level_info, log_at, text

  integer, parameter :: level_error = 1, level_warn = 2, level_info = 3
  integer :: threshold = level_warn
  character(len=80) :: buffer = ''
  integer :: used = 0

contains

  subroutine log_at(level, message)
    integer, intent(in) :: level
    character(len=*), intent(in) :: message
    if (level > threshold) return
    call append(buffer, used, message)
  end subroutine log_at

  function text() result(out)
    character(len=:), allocatable :: out
    out = buffer(1:used)
  end function text

  subroutine append(buf, n, message)
    character(len=*), intent(inout) :: buf
    integer, intent(inout) :: n
    character(len=*), intent(in) :: message
    integer :: m
    m = len(message)
    buf(n + 1:n + m) = message
    n = n + m
  end subroutine append

end module log_mod

module logger_mod
  implicit none (type, external)
  private
  public :: logger

  type :: logger
    integer :: threshold = 3
    character(len=80) :: buffer = ''
    integer :: used = 0
  contains
    procedure :: log_at
    procedure :: text
  end type logger

contains

  subroutine log_at(self, level, message)
    class(logger), intent(inout) :: self
    integer, intent(in) :: level
    character(len=*), intent(in) :: message
    integer :: m
    if (level > self%threshold) return
    m = len(message)
    self%buffer(self%used + 1:self%used + m) = message
    self%used = self%used + m
  end subroutine log_at

  function text(self) result(out)
    class(logger), intent(in) :: self
    character(len=:), allocatable :: out
    out = self%buffer(1:self%used)
  end function text

end module logger_mod

program logging
  use log_mod, only: level_warn, level_info, log_at, text
  use logger_mod, only: logger
  implicit none (type, external)

  type(logger) :: object

  call log_at(level_info, 'info skipped')
  call log_at(level_warn, 'warn hello')
  call object%log_at(level_info, 'info world')
  print '(a)', text()
  print '(a)', object%text()

end program logging

! Output:
! warn hello
! info world
