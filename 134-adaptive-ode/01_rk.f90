! -----------------------------------------------------------------------------
! 01_rk.f90 - Bogacki-Shampine with step-size control
!
! Run:  scripts/run.sh 134-adaptive-ode/01_rk.f90
! -----------------------------------------------------------------------------
!
! The pair is the 3(2) method. The third-order step is accepted, and the
! second-order step supplies the error estimate. y' = -y starts at 1.
! The orbit is x' = v, v' = -x, started at (1, 0) and run for one period.

program rk_demo
  use, intrinsic :: iso_fortran_env, only: real64
  implicit none (type, external)

  real(real64) :: y, t, h, err, y_new
  integer :: accepted, rejected
  real(real64) :: orbit(2), trial(2)
  logical :: decay_ok, orbit_ok

  y = 1.0_real64
  t = 0.0_real64
  h = 0.2_real64
  accepted = 0
  rejected = 0
  do while (t < 1.0_real64 - 1.0e-14_real64)
    if (t + h > 1.0_real64) h = 1.0_real64 - t
    call propose_decay(y, h, y_new, err)
    if (err <= 1.0e-6_real64 * (1.0_real64 + abs(y))) then
      y = y_new
      t = t + h
      accepted = accepted + 1
    else
      rejected = rejected + 1
    end if
    h = next_h(h, err, 1.0e-6_real64 * (1.0_real64 + abs(y_new)))
  end do
  decay_ok = abs(y - exp(-1.0_real64)) < 1.0e-5_real64
  print '(i0, 1x, i0, 1x, l1)', accepted, rejected, decay_ok

  orbit = [1.0_real64, 0.0_real64]
  t = 0.0_real64
  h = 0.2_real64
  accepted = 0
  rejected = 0
  do while (t < 2.0_real64 * acos(-1.0_real64) - 1.0e-14_real64)
    if (t + h > 2.0_real64 * acos(-1.0_real64)) h = 2.0_real64 * acos(-1.0_real64) - t
    call propose_orbit(orbit, h, trial, err)
    if (err <= 1.0e-6_real64 * (1.0_real64 + maxval(abs(orbit)))) then
      orbit = trial
      t = t + h
      accepted = accepted + 1
    else
      rejected = rejected + 1
    end if
    h = next_h(h, err, 1.0e-6_real64 * (1.0_real64 + maxval(abs(trial))))
  end do
  orbit_ok = abs(orbit(1) - 1.0_real64) < 1.0e-4_real64 .and. abs(orbit(2)) < 1.0e-4_real64
  print '(i0, 1x, i0, 1x, l1)', accepted, rejected, orbit_ok

contains

  subroutine propose_decay(y, h, y_new, err)
    real(real64), intent(in) :: y, h
    real(real64), intent(out) :: y_new, err
    real(real64) :: k1, k2, k3, k4, y3, y2
    k1 = -y
    k2 = -(y + h * k1 / 2.0_real64)
    k3 = -(y + 3.0_real64 * h * k2 / 4.0_real64)
    y3 = y + h * (2.0_real64 / 9.0_real64 * k1 + 1.0_real64 / 3.0_real64 * k2 + &
        4.0_real64 / 9.0_real64 * k3)
    k4 = -y3
    y2 = y + h * (7.0_real64 / 24.0_real64 * k1 + 0.25_real64 * k2 + &
        1.0_real64 / 3.0_real64 * k3 + 0.125_real64 * k4)
    err = abs(y3 - y2)
    y_new = y3
  end subroutine propose_decay

  subroutine propose_orbit(y, h, y_new, err)
    real(real64), intent(in) :: y(2), h
    real(real64), intent(out) :: y_new(2), err
    real(real64) :: k1(2), k2(2), k3(2), k4(2), y3(2), y2(2)
    k1 = f_orbit(y)
    k2 = f_orbit(y + h * k1 / 2.0_real64)
    k3 = f_orbit(y + 3.0_real64 * h * k2 / 4.0_real64)
    y3 = y + h * (2.0_real64 / 9.0_real64 * k1 + 1.0_real64 / 3.0_real64 * k2 + &
        4.0_real64 / 9.0_real64 * k3)
    k4 = f_orbit(y3)
    y2 = y + h * (7.0_real64 / 24.0_real64 * k1 + 0.25_real64 * k2 + &
        1.0_real64 / 3.0_real64 * k3 + 0.125_real64 * k4)
    err = maxval(abs(y3 - y2))
    y_new = y3
  end subroutine propose_orbit

  pure function f_orbit(y) result(f)
    real(real64), intent(in) :: y(2)
    real(real64) :: f(2)
    f(1) = y(2)
    f(2) = -y(1)
  end function f_orbit

  real(real64) function next_h(h, err, tol)
    real(real64), intent(in) :: h, err, tol
    real(real64) :: factor
    if (err < tiny(err)) then
      factor = 2.0_real64
    else
      factor = 0.9_real64 * (tol / err)**(1.0_real64 / 3.0_real64)
    end if
    if (factor > 2.0_real64) factor = 2.0_real64
    if (factor < 0.2_real64) factor = 0.2_real64
    next_h = h * factor
    if (next_h < 1.0e-8_real64) next_h = 1.0e-8_real64
  end function next_h

end program rk_demo

! Output:
! 23 1 T
! 150 1 T
