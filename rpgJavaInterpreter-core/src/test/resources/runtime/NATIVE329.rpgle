      * NATIVE329: a negative quotient, -1, into U3 (3U 0, unsigned): the
      * error of the old assignment. Run by
      * NativeRuntimeTest.divisionErrors, which expects the same error on
      * both runtimes.
      * RPG notes: see NATIVE324 (fixed format, D = declarations, S/P/I/U =
      * zoned/packed/integer/unsigned, C = code, "A DIV B Q" = Q = A / B
      * truncated to the decimals of Q, DIV(H) rounded half up, MVR = the
      * remainder of the DIV before it, Z-ADD = assignment, %CHAR = a number
      * as text, DSPLY = output, SETON LR = end of program).
     DU3               S              3U 0
     DB                S              5S 0
     C                   Z-ADD     3             B
     C     -2            DIV       B             U3
     C     -3            DIV       B             U3
     C                   SETON                                        LR
