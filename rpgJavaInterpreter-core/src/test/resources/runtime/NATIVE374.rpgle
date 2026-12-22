      * NATIVE374: a CALLP inside a procedure whose argument has more
      * digits than its parameter, run by NativeRuntimeTest.
      * callPArgumentTooLongInProcedure, which expects the same error on
      * both runtimes: natively the call is then made by the old runtime,
      * which reports it.
      *
      * RPG notes: see NATIVE372.
     DX                S              5  0
     DPINC             PR
     DpN                              5  0
     DPVAL             PR
     DpD                              3  0 VALUE
     DPUSE             PR             5  0
      * PUSE passes 2000 to a parameter of 3 digits: no DSPLY
     C                   EVAL      X = PUSE()
     C     X             DSPLY
     C                   SETON                                        LR
      * PINC: pN = pN + 1
     PPINC             B
     DPINC             PI
     DpN                              5  0
     C                   EVAL      pN = pN + 1
     PPINC             E
      * PVAL: does nothing with pD
     PPVAL             B
     DPVAL             PI
     DpD                              3  0 VALUE
     PPVAL             E
      * PUSE: L = 1, PINC(L) gives 2, then PVAL(L * 1000) fails
     PPUSE             B
     DPUSE             PI             5  0
     DL                S              5  0
     C                   EVAL      L = 1
     C                   CALLP     PINC(L)
     C                   CALLP     PVAL(L * 1000)
     C                   RETURN    L
     PPUSE             E
