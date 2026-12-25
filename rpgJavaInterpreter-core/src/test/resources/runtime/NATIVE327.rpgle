      * NATIVE327: a quotient of 4 digits, 1000, into N3 (3S 0): the error
      * of the old assignment, to which the native runtime hands the DIV
      * when the quotient does not fit its target. Run by
      * NativeRuntimeTest.divisionErrors, which expects the same error on
      * both runtimes.
      * RPG notes: see NATIVE324 (fixed format, D = declarations, S/P/I/U =
      * zoned/packed/integer/unsigned, C = code, "A DIV B Q" = Q = A / B
      * truncated to the decimals of Q, DIV(H) rounded half up, MVR = the
      * remainder of the DIV before it, Z-ADD = assignment, %CHAR = a number
      * as text, DSPLY = output, SETON LR = end of program).
     DN3               S              3S 0
     DB                S              5S 0
     C                   Z-ADD     1             B
     C     999           DIV       B             N3
     C     1000          DIV       B             N3
     C                   SETON                                        LR
