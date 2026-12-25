      * NATIVE302: a zoned element of an array overlaying an array of
      * records, whose characters, written as a string, are not all
      * digits ('12' followed by blanks), and one whose last digit
      * holds the sign ('0001J' is -11: J is a 1 with a minus sign).
      * Run by NativeRuntimeTest.overlayArrayElementsWrittenAsString,
      * which expects the same output on both runtimes.
      *
      * RPG notes: see NATIVE299.
     DART              DS
     D  ARTREC                        8    DIM(3)
     D  ACOD                          5  0 OVERLAY(ARTREC:1)
     D  ADES                          3    OVERLAY(ARTREC:*NEXT)
     DS                S              9  0
     DK                S              5  0
     C                   EVAL      K = 2
      * Expected: 13 (the old runtime reads '12   ' as 12)
     C                   EVAL      ARTREC(K) = '12   ABC'
     C                   EVAL      S = ACOD(K) + 1
     C     S             DSPLY
      * Expected: 22- (DSPLY shows the minus sign last)
     C                   EVAL      ARTREC(1) = '0001JXYZ'
     C                   EVAL      S = ACOD(K - 1) * 2
     C     S             DSPLY
     C                   SETON                                        LR
