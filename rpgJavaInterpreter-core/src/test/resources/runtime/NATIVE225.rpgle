      * NATIVE225: EVAL(H) into a field of a data structure of a
      * division by zero. Run by NativeRuntimeTest.
      * evalHalfAdjustIntoFieldByZero, which checks that both runtimes
      * fail with the same error.
      *
      * RPG notes: see NATIVE224.
     D DS1             DS
     D  F1                            7  2
     DA                S              7  2 INZ(-10.10)
     DB                S              5  0 INZ(0)
     C                   EVAL(H)   F1 = A / B
     C     F1            DSPLY
     C                   SETON                                        LR
