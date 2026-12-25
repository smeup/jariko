      * NATIVE223: %SCAN of an empty searched value in a loop: it fails at
      * the second pass with status 00100, as on IBM i. Run by
      * NativeRuntimeTest.emptyScanFunction, which expects the same error on
      * both runtimes.
      *
      * RPG notes: see NATIVE11 (%SCAN(x:s) = the position of x in s, 0 =
      * not found) and NATIVE219 (VARYING, %SUBST).
     DS                S             10    INZ('ABCABCABC')
     DV                S             10    VARYING
     DP                S              3  0
     DK                S              3  0
      * V is 'B', then '' (the first 3 - K characters of ' B' without
      * blanks)
     C                   DO        2             K
     C                   EVAL      V = %TRIM(%SUBST(' B':1:3 - K))
     C                   EVAL      P = %SCAN(V:S)
     C                   ENDDO
     C     P             DSPLY
     C                   SETON                                        LR
