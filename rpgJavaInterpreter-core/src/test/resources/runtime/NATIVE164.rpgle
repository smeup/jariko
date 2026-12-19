      * NATIVE164: CHECK from beyond the string in a
      * procedure that runs natively: the same error on both runtimes.
      * Run by NativeRuntimeTest.checkBeyondStringInProcedure.
      * RPG notes: see NATIVE162.
     DS                S             10    INZ('ABCABCABC')
     DP                S              3  0
     DFIND             PR            10I 0
     DpK                             10I 0 VALUE
     C                   EVAL      P = FIND(12)
     C     P             DSPLY
     C                   SETON                                        LR
      * FIND(k): CHECK of S (10 characters) from k; k = 12 fails
     PFIND             B
     DFIND             PI            10I 0
     DpK                             10I 0 VALUE
     DX                S             10I 0
     C     'A'           CHECK     S:pK          X
     C                   RETURN    X
     PFIND             E
