! @flags -std=legacy
! -----------------------------------------------------------------------------
! 01_f77.f - mean, variance, and a histogram, in fixed form
!
! Run:  scripts/run.sh 120-one-program-five-revisions/01_f77.f
! -----------------------------------------------------------------------------
!
! There is no -std=f77. This is the fixed-form program, accepted once
! -std=legacy is the last standard on the command line. The histogram is
! not computed in the array: the values are written to a scratch unit and
! counted on the way back in.
!
! Columns 1-5 are the label, column 7 is where the statement starts.
C
      program f77stats
      integer n, i, k, s, mean, var, h1, h2, h3
      integer x(4)
      n = 4
      x(1) = 2
      x(2) = 4
      x(3) = 4
      x(4) = 6
      s = 0
      do 10 i = 1, n
         s = s + x(i)
   10 continue
      mean = s / n
      var = 0
      do 20 i = 1, n
         var = var + (x(i) - mean) * (x(i) - mean)
   20 continue
      var = var / n
      open (10, status='scratch')
      write (10, '(i2)') (x(i), i = 1, n)
      rewind (10)
      h1 = 0
      h2 = 0
      h3 = 0
      do 30 i = 1, n
         read (10, '(i2)') k
         if (k .le. 2) h1 = h1 + 1
         if (k .gt. 2 .and. k .le. 4) h2 = h2 + 1
         if (k .gt. 4) h3 = h3 + 1
   30 continue
      close (10)
      write (*, '(a, i0)') 'n = ', n
      write (*, '(a, i0)') 'mean = ', mean
      write (*, '(a, i0)') 'variance = ', var
      write (*, '(a, 3(1x, i0))') 'histogram =', h1, h2, h3
      end
! Output:
! n = 4
! mean = 4
! variance = 2
! histogram = 1 2 1
