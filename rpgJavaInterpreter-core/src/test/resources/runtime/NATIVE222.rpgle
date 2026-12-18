      * NATIVE222: SCAN of an empty searched value without an error
      * indicator, in a procedure that runs natively: status 00100, as on
      * IBM i. Run by NativeRuntimeTest.emptyScanInProcedure, which expects
      * the same error on both runtimes.
      *
      * RPG notes: see NATIVE219 (VARYING = string of varying length, ''
      * is empty).
     DS                S             10    INZ('ABCABCABC')
     DP                S              3  0
     DFIND             PR            10I 0
     DpV                             10    VARYING VALUE
     C                   EVAL      P = FIND('C')
     C     P             DSPLY
     C                   EVAL      P = FIND('')
     C     P             DSPLY
     C                   SETON                                        LR
      * FIND(v): v in S; 3 for C, then '' fails
     PFIND             B
     DFIND             PI            10I 0
     DpV                             10    VARYING VALUE
     DX                S             10I 0
     C     pV            SCAN      S             X
     C                   RETURN    X
     PFIND             E
