      * NATIVE227: EVAL(H) into a qualified field of a data structure
      * of a division by zero. Run by NativeRuntimeTest.
      * evalHalfAdjustIntoQualifiedFieldByZero, which checks that both
      * runtimes fail with the same error.
      *
      * RPG notes: see NATIVE226.
     DQ                DS                  QUALIFIED
     D  F1                            7  2
     DA                S              7  2 INZ(-10.10)
     DB                S              5  0 INZ(0)
     C                   EVAL(H)   Q.F1 = A / B
     C     Q.F1          DSPLY
     C                   SETON                                        LR
