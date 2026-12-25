      * NATIVE230: EVAL X += A / B of a division by zero. Run by
      * NativeRuntimeTest.evalOperatorOfDivisionByZero, which checks
      * that both runtimes fail with the same error.
      *
      * RPG notes: see NATIVE229.
     DX                S              7  2 INZ(1.50)
     DA                S              7  2 INZ(-10.10)
     DB                S              5  0 INZ(0)
     C                   EVAL      X += A / B
     C     X             DSPLY
     C                   SETON                                        LR
