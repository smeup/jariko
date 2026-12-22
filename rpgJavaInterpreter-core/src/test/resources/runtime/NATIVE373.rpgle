      * NATIVE373: an error in a procedure called by CALLP from another
      * procedure, after it wrote its parameters passed by reference, run
      * by NativeRuntimeTest.callPErrorInProcedure, which expects the same
      * error on both runtimes, natively. The old runtime gives nothing
      * back after a call that failed: the error goes up to the program.
      *
      * RPG notes: see NATIVE372. A division by zero is an error.
     DX                S              5  0
     DPINC             PR
     DpN                              5  0
     DPERR             PR
     DpN                              5  0
     DpG                              5  0
     DpZ                              5  0 VALUE
     DPUSE             PR             5  0
      * PUSE calls PINC, then PERR, which fails: no DSPLY
     C                   EVAL      X = 1
     C                   EVAL      X = PUSE()
     C     X             DSPLY
     C                   SETON                                        LR
      * PINC: pN = pN + 1
     PPINC             B
     DPINC             PI
     DpN                              5  0
     C                   EVAL      pN = pN + 1
     PPINC             E
      * PERR: pN = 9 and pG = 5, then 10 / pZ, which fails for pZ = 0
     PPERR             B
     DPERR             PI
     DpN                              5  0
     DpG                              5  0
     DpZ                              5  0 VALUE
     C                   EVAL      pN = 9
     C                   EVAL      pG = 5
     C                   EVAL      pN = 10 / pZ
     PPERR             E
      * PUSE: L = 1, PINC(L) gives 2, then PERR(L: X: 0) fails
     PPUSE             B
     DPUSE             PI             5  0
     DL                S              5  0
     C                   EVAL      L = 1
     C                   CALLP     PINC(L)
     C                   CALLP     PERR(L: X: 0)
     C                   RETURN    L
     PPUSE             E
