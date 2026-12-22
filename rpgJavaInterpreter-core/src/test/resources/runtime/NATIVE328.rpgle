      * NATIVE328: a quotient of 128 into I3 (3I 0, -128 to 127, one
      * byte): the error of the old assignment. Run by
      * NativeRuntimeTest.divisionErrors, which expects the same error on
      * both runtimes.
      * RPG notes: see NATIVE324 (fixed format, D = declarations, S/P/I/U =
      * zoned/packed/integer/unsigned, C = code, "A DIV B Q" = Q = A / B
      * truncated to the decimals of Q, DIV(H) rounded half up, MVR = the
      * remainder of the DIV before it, Z-ADD = assignment, %CHAR = a number
      * as text, DSPLY = output, SETON LR = end of program).
     DI3               S              3I 0
     DB                S              5S 0
     C                   Z-ADD     3             B
     C     381           DIV       B             I3
     C     384           DIV       B             I3
     C                   SETON                                        LR
