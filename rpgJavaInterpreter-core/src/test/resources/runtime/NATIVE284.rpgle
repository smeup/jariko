      * NATIVE284: %DEC of a number with decimals whose value is too
      * long for the variable it is assigned to. Run by
      * NativeRuntimeTest.decOfNumberTooLong, which expects the same
      * error on both runtimes (the old assignment refuses 1234500.00
      * in a number of 5 digits, 2 of them decimal).
      *
      * RPG notes: fixed format, D = declarations (S = standalone
      * variable; 5 2 = a number of 5 digits, 2 of them decimal; INZ =
      * initial value), C = code. EVAL = assignment; DSPLY = displayed
      * output; SETON LR = end of program.
     DBIG              S              7  0 INZ(12345)
     DS                S              5  2
      * The first EVAL fits (123.00), the second does not
     C                   EVAL      S = %DEC(BIG - 12222:9:2)
     C     S             DSPLY
     C                   EVAL      S = %DEC(BIG * 100:9:2)
     C     S             DSPLY
     C                   SETON                                        LR
