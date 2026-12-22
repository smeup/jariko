      * NATIVE365: an array given back by a procedure called in an
      * expression that does not fit the array passed, run by
      * NativeRuntimeTest.arrayGivenBackTooLongInExpression, which expects
      * the same error on both runtimes, natively (as NATIVE351 by CALLP).
      *
      * RPG notes: see NATIVE347.
     DNA               S              3  0 DIM(2)
     DN                S              5  0
     DPBIG             PR             5  0
     DpA                              5  0 DIM(2)
      * PBIG writes 12345 to its copy: it does not fit NA (3 digits)
     C                   EVAL      N = PBIG(NA)
     C     NA(1)         DSPLY
     C                   SETON                                        LR
      * PBIG: the first element set to 12345, 1 returned
     PPBIG             B
     DPBIG             PI             5  0
     DpA                              5  0 DIM(2)
     C                   EVAL      pA(1) = 12345
     C                   RETURN    1
     PPBIG             E
