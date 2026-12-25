      * NATIVE157: SUBST from position 0 in a procedure that runs
      * natively: the same error on both runtimes. Run by
      * NativeRuntimeTest.substFromZeroInProcedure. RPG notes: see
      * NATIVE156 (SUBST, procedures).
     DS                S              6    INZ('abcdef')
     DR                S             80    VARYING
     DCUT              PR            80    VARYING
     DpK                             10I 0 VALUE
     C                   EVAL      R = CUT(0)
     C     R             DSPLY
     C                   SETON                                        LR
      * CUT(k): 2 characters of S from k into X; k = 0 fails
     PCUT              B
     DCUT              PI            80    VARYING
     DpK                             10I 0 VALUE
     DX                S              6
     C     2             SUBST     S:pK          X
     C                   RETURN    X
     PCUT              E
