      * NATIVE358: an error in a procedure called in an expression after
      * it wrote its parameters passed by reference, run by
      * NativeRuntimeTest.referenceParameterError: the same error on both
      * runtimes, the call running natively. PERR sets its copy of C and
      * of N, then divides by pK, which is 0: nothing is given back.
      *
      * RPG notes: see NATIVE357.
     DC                S             10
     DN                S              5  0
     DK                S              5  0
     DY                S              5  0
     DPERR             PR             5  0
     DpS                             10
     DpN                              5  0
     DpK                              5  0
     C                   EVAL      C = 'ab'
     C                   EVAL      K = 0
     C                   EVAL      Y = PERR(C: N: K) + N
     C     C             DSPLY
     C                   SETON                                        LR
      * PERR: pS and pN set, then pK = 10 / pK, a division by zero
     PPERR             B
     DPERR             PI             5  0
     DpS                             10
     DpN                              5  0
     DpK                              5  0
     C                   EVAL      pS = 'changed'
     C                   EVAL      pN = 3
     C                   EVAL      pK = 10 / pK
     C                   RETURN    pK
     PPERR             E
