      * NATIVE181: %CHAR of a division by zero: the same error on both
      * runtimes. Run by NativeRuntimeTest.charOfDivisionByZero.
      *
      * RPG notes: see NATIVE180 (D = declarations; DO n K ... ENDDO =
      * loop with K from 1 to n; DSPLY = output; SETON LR = end of
      * program). The loop divides by 2 - K: the second pass divides
      * by zero and fails.
     DA                S              5  2 INZ(-7.5)
     DK                S              3  0
     DR                S             80    VARYING
     C                   DO        3             K
     C                   EVAL      R = %CHAR(A / (2 - K))
     C     R             DSPLY
     C                   ENDDO
     C                   SETON                                        LR
