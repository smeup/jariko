      * NATIVE378: a string that is not an integer assigned to an
      * integer in a procedure (EVAL K = %CHAR(L), L = 15.25, K
      * without decimals), run by NativeRuntimeTest.
      * stringIntoNumberError, which expects the same error on both
      * runtimes. RPG notes: see NATIVE377.
     DP                PR
     C                   CALLP     P()
     C                   SETON                   LR
      * P: %CHAR(L) gives '15.25', which K cannot take
     PP                B
     DP                PI
     DL                S              7  2 INZ(15.25)
     DK                S              3  0
     C                   EVAL      K = %CHAR(L)
     C     K             DSPLY
     PP                E
