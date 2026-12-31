      * NATIVE326: DIV by a divisor that is zero, natively: a Java
      * ArithmeticException. The old runtime raises status 00102, as
      * IBM i does (jariko issue 1004); the native runtime was not
      * changed. Run by NativeRuntimeTest.divisionErrors.
      * RPG notes: see NATIVE324 (fixed format, D = declarations, S/P/I/U =
      * zoned/packed/integer/unsigned, C = code, "A DIV B Q" = Q = A / B
      * truncated to the decimals of Q, DIV(H) rounded half up, MVR = the
      * remainder of the DIV before it, Z-ADD = assignment, %CHAR = a number
      * as text, DSPLY = output, SETON LR = end of program).
     DQ2               S              7P 2
     DB                S              5S 0
     C                   Z-ADD     0             B
     C     10            DIV       B             Q2
     C                   SETON                                        LR
