      * NATIVE348: an error in a procedure after it wrote its array
      * parameter, run by NativeRuntimeTest.arrayParameterError: the same
      * error on both runtimes, the call running natively. PBAD sets the
      * first element of its copy, then reads the element at index 4 of
      * its 3 elements, which fails: the array is not given back.
      *
      * RPG notes: see NATIVE347.
     DNA               S              5  0 DIM(3)
     DK                S              5  0
     DPBAD             PR
     DpA                              5  0 DIM(3)
     DpK                              5  0
     C                   EVAL      K = 4
     C                   CALLP     PBAD(NA: K)
     C     NA(1)         DSPLY
     C                   SETON                                        LR
      * PBAD: pA(1) = 7, then pA(1) = pA(pK), out of the array for pK = 4
     PPBAD             B
     DPBAD             PI
     DpA                              5  0 DIM(3)
     DpK                              5  0
     C                   EVAL      pA(1) = 7
     C                   EVAL      pA(1) = pA(pK)
     PPBAD             E
