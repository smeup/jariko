      * NATIVE163: SCAN from position 0 in a
      * procedure that runs natively: the same error on both runtimes.
      * Run by NativeRuntimeTest.scanFromZeroInProcedure.
      * RPG notes: see NATIVE162.
     DS                S             10    INZ('ABCABCABC')
     DP                S              3  0
     DFIND             PR            10I 0
     DpK                             10I 0 VALUE
     C                   EVAL      P = FIND(0)
     C     P             DSPLY
     C                   SETON                                        LR
      * FIND(k): C in S (10 characters) from k; k = 0 fails
     PFIND             B
     DFIND             PI            10I 0
     DpK                             10I 0 VALUE
     DX                S             10I 0
     C     'C'           SCAN      S:pK          X
     C                   RETURN    X
     PFIND             E
