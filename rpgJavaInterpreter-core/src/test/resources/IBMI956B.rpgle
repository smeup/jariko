      * Checks that the %ABS of a division can be compared with *ZERO.
      * Run by Ibmi956Test; the expected lines are the output on IBM i.
      * RPG notes: S = zoned number, the numbers before it are the length
      * and the decimals. %ABS is the absolute value, DSPLY prints a line.
      * Fixed format: D lines declare fields, C lines are the code; SETON LR
      * ends the program.
     D N               S              5  0 INZ(100)
     D H               S              3  1 INZ(0.5)
     D R               S             20
      * Q1: 100 / 0.5 is not zero. Expected: Q1 not zero
     C                   IF        %ABS(N / H) = *ZERO
     C                   EVAL      R = 'Q1 zero'
     C                   ELSE
     C                   EVAL      R = 'Q1 not zero'
     C                   ENDIF
     C     R             DSPLY
      * Q2: it is greater than zero. Expected: Q2 greater
     C                   IF        %ABS(N / H) > *ZERO
     C                   EVAL      R = 'Q2 greater'
     C     R             DSPLY
     C                   ENDIF
     C                   SETON                                        LR
