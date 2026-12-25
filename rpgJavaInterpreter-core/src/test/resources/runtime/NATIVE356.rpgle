      * NATIVE356: an error in a procedure after it wrote its indicator
      * parameter, run by NativeRuntimeTest.indicatorParameterError: the same
      * error on both runtimes, the call running natively. PERR sets its copy
      * of I1 to *ON, then divides by pK, which is 0: nothing is given back.
      *
      * RPG notes: see NATIVE355.
     DI1               S               N
     DK                S              5  0
     DPERR             PR
     DpI                               N
     DpK                              5  0
     C                   EVAL      I1 = *OFF
     C                   EVAL      K = 0
     C                   CALLP     PERR(I1: K)
     C     I1            DSPLY
     C                   SETON                                        LR
      * PERR: pI = *ON, then pK = 10 / pK, a division by zero for pK = 0
     PPERR             B
     DPERR             PI
     DpI                               N
     DpK                              5  0
     C                   EVAL      pI = *ON
     C                   EVAL      pK = 10 / pK
     PPERR             E
