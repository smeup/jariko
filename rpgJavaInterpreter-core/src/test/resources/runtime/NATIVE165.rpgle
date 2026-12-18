      * NATIVE165: CHECKR from beyond the string in a
      * procedure that runs natively: the same error on both runtimes.
      * Run by NativeRuntimeTest.checkrBeyondStringInProcedure.
      * RPG notes: see NATIVE162.
     DS                S             10    INZ('ABCABCABC')
     DP                S              3  0
     DFIND             PR            10I 0
     DpK                             10I 0 VALUE
     C                   EVAL      P = FIND(11)
     C     P             DSPLY
     C                   SETON                                        LR
      * FIND(k): CHECKR of S (10 characters) back from k; k = 11 fails
     PFIND             B
     DFIND             PI            10I 0
     DpK                             10I 0 VALUE
     DX                S             10I 0
     C     'A'           CHECKR    S:pK          X
     C                   RETURN    X
     PFIND             E
