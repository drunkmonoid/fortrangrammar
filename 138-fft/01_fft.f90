! -----------------------------------------------------------------------------
! 01_fft.f90 - iterative radix-2 FFT, a direct DFT, and the inverse
!
! Run:  scripts/run.sh 138-fft/01_fft.f90
! -----------------------------------------------------------------------------
!
! The signal is cos(2 pi n / 8) plus a quarter of cos(4 pi n / 8).
! Bins are numbered from 0. Bin 1 and bin 7 have the same magnitude;
! the reported index is the smaller one. Phase 47 computes this with FFTW.

program fft_demo
  use, intrinsic :: iso_fortran_env, only: real64
  implicit none (type, external)

  integer, parameter :: n = 8
  complex(real64) :: signal(n), direct(n), transformed(n), back(n)
  real(real64) :: pi, mag, best
  integer :: i, k, dominant
  logical :: matches, inverted

  pi = acos(-1.0_real64)
  do i = 1, n
    signal(i) = cmplx(cos(2.0_real64 * pi * real(i - 1, real64) / n) + &
        0.25_real64 * cos(4.0_real64 * pi * real(i - 1, real64) / n), &
        0.0_real64, kind=real64)
  end do
  direct = dft(signal, inverse=.false.)
  transformed = signal
  call fft(transformed, inverse=.false.)
  matches = maxval(abs(transformed - direct)) < 1.0e-8_real64
  back = transformed
  call fft(back, inverse=.true.)
  inverted = maxval(abs(back - signal)) < 1.0e-8_real64

  best = -1.0_real64
  dominant = 0
  do k = 0, n - 1
    mag = abs(transformed(k + 1))
    if (mag > best) then
      best = mag
      dominant = k
    end if
  end do
  print '(l1, 1x, l1, 1x, i0)', matches, inverted, dominant

contains

  function dft(x, inverse) result(y)
    complex(real64), intent(in) :: x(:)
    logical, intent(in) :: inverse
    complex(real64) :: y(size(x))
    complex(real64) :: w
    real(real64) :: sign, angle
    integer :: j, m, len
    len = size(x)
    sign = 1.0_real64
    if (.not. inverse) sign = -1.0_real64
    do m = 0, len - 1
      y(m + 1) = (0.0_real64, 0.0_real64)
      do j = 0, len - 1
        angle = sign * 2.0_real64 * acos(-1.0_real64) * real(m * j, real64) / real(len, real64)
        w = cmplx(cos(angle), sin(angle), kind=real64)
        y(m + 1) = y(m + 1) + x(j + 1) * w
      end do
      if (inverse) y(m + 1) = y(m + 1) / real(len, real64)
    end do
  end function dft

  subroutine fft(a, inverse)
    complex(real64), intent(inout) :: a(:)
    logical, intent(in) :: inverse
    integer :: len, half, step, i, j, bit, m
    complex(real64) :: w, wlen, u, v
    real(real64) :: angle, sign

    len = size(a)
    j = 0
    do i = 1, len - 1
      bit = len / 2
      do while (mod(j, bit * 2) >= bit)
        j = j - bit
        bit = bit / 2
      end do
      j = j + bit
      if (j > i) then
        u = a(i + 1)
        a(i + 1) = a(j + 1)
        a(j + 1) = u
      end if
    end do

    sign = -1.0_real64
    if (inverse) sign = 1.0_real64
    step = 2
    do while (step <= len)
      half = step / 2
      angle = sign * 2.0_real64 * acos(-1.0_real64) / real(step, real64)
      wlen = cmplx(cos(angle), sin(angle), kind=real64)
      do i = 0, len - 1, step
        w = (1.0_real64, 0.0_real64)
        do m = 0, half - 1
          u = a(i + m + 1)
          v = a(i + m + half + 1) * w
          a(i + m + 1) = u + v
          a(i + m + half + 1) = u - v
          w = w * wlen
        end do
      end do
      step = step * 2
    end do
    if (inverse) a = a / real(len, real64)
  end subroutine fft

end program fft_demo

! Output:
! T T 1
