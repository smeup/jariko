      * NATIVE238: EVAL X = A + B / Z with Z = 0, a division by zero
      * inside a larger expression. Run by NativeRuntimeTest.
      * evalNestedDivisionByZero, which expects the same error on both
      * runtimes (the old runtime's division raises it).
      *
      * RPG notes: D = declarations (7 2 = a number of 7 digits with 2
      * decimals), C = code; EVAL = assignment; DSPLY = displayed
      * output; SETON LR = end of program.
     DA                S              7  2 INZ(-10.15)
     DB                S              5  0 INZ(10)
     DZ                S              5  0
     DX                S              7  2
     C                   EVAL      X = A + B / 2
     C     X             DSPLY
     C                   EVAL      X = A + B / Z
     C     X             DSPLY
     C                   SETON                                        LR
