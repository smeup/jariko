      * NATIVE349: an array whose element does not fit the parameter, run
      * by NativeRuntimeTest.arrayArgumentTooLong: the same error on both
      * runtimes. NA has elements of 7 digits, pA of 3: NA(2) = 12345
      * cannot be passed.
      *
      * RPG notes: see NATIVE347.
     DNA               S              7  0 DIM(3)
     DPSHOW            PR
     DpA                              3  0 DIM(3)
     C                   EVAL      NA(2) = 12345
     C                   CALLP     PSHOW(NA)
     C     NA(1)         DSPLY
     C                   SETON                                        LR
      * PSHOW: pA(1) = pA(1) + 1
     PPSHOW            B
     DPSHOW            PI
     DpA                              3  0 DIM(3)
     C                   EVAL      pA(1) = pA(1) + 1
     PPSHOW            E
