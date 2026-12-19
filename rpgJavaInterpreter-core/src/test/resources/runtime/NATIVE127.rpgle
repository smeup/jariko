      * NATIVE127: SCAN with a start of 0 taken from a variable: the old
      * runtime fails (no character before the first), and the native
      * one must fail with the same error. Run by
      * NativeRuntimeTest.scanStartZero.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable; 10 = 10 characters, 3 0 = number of 3 digits with 0
      * decimals); C = code. A SCAN B:S P = position in P of A in B from
      * position S, 0 if none. EVAL = assignment; DSPLY = output (not
      * reached); SETON LR = end of program.
     DS                S             10    INZ('ABCABCABC')
     DJ                S              3  0
     DP                S              3  0
     C                   EVAL      J = 0
     C     'C'           SCAN      S:J           P
     C     P             DSPLY
     C                   SETON                                        LR
