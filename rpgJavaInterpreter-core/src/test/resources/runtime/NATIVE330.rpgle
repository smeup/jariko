      * NATIVE330: MVR whose remainder does not fit its target: 10000 /
      * 30000 = .33, remainder 10000 - .33 * 30000 = 100 into R2 (2S 0).
      * Run by NativeRuntimeTest.divisionErrors, which expects the same
      * error on both runtimes.
      * RPG notes: see NATIVE324 (fixed format, D = declarations, S/P/I/U =
      * zoned/packed/integer/unsigned, C = code, "A DIV B Q" = Q = A / B
      * truncated to the decimals of Q, DIV(H) rounded half up, MVR = the
      * remainder of the DIV before it, Z-ADD = assignment, %CHAR = a number
      * as text, DSPLY = output, SETON LR = end of program).
     DQ2               S              5S 2
     DR2               S              2S 0
     DA                S              5S 0
     DB                S              5S 0
     C                   Z-ADD     10000         A
     C                   Z-ADD     30000         B
     C     A             DIV       B             Q2
     C                   MVR                     R2
     C                   SETON                                        LR
