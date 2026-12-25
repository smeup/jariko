      * NATIVE351: an array given back that does not fit the array passed,
      * run by NativeRuntimeTest.arrayGivenBackTooLong: the same error on
      * both runtimes, the call running natively. NA has elements of 3
      * digits, pA of 5: PBIG sets pA(1) = 12345, which NA cannot hold.
      *
      * RPG notes: see NATIVE347.
     DNA               S              3  0 DIM(2)
     DPBIG             PR
     DpA                              5  0 DIM(2)
     C                   CALLP     PBIG(NA)
     C     NA(1)         DSPLY
     C                   SETON                                        LR
      * PBIG: pA(1) = 12345
     PPBIG             B
     DPBIG             PI
     DpA                              5  0 DIM(2)
     C                   EVAL      pA(1) = 12345
     PPBIG             E
