      * NATIVE226: EVAL and EVAL(H) into qualified fields (DS.FIELD) of
      * a data structure, natively. Run by NativeRuntimeTest.
      * evalHalfAdjustIntoQualifiedFields, which checks the same output
      * on both runtimes and that no statement is handed to the old
      * runtime but the CALLP of P3.
      * As in the old runtime (issue #934), (H) rounds only a division
      * that is the whole expression: EVAL(H) Q.F = A / B rounds the
      * last decimal kept (half away from zero), EVAL Q.F = A / B
      * truncates, and EVAL(H) Q.F = A * C truncates too. Values are
      * negative with decimals at the first pass of the loop, positive
      * at the second.
      * The main program then calls P1, which declares a local F1 and
      * calls P2 in an expression: P2 writes the field Q.F1 of the data
      * structure, not the local of P1. P3 does the same through CALLP:
      * P3 runs on the old runtime (CALLP inside a procedure is not
      * native), which compiles it alone, with P2 inside.
      *
      * RPG notes: see NATIVE224 and NATIVE120 (QUALIFIED = fields named
      * DS.FIELD, 7 2 = zoned number of 7 digits, 2 of them decimals,
      * 9P 3 = packed, 10I 0 = integer).
     DQ                DS                  QUALIFIED
     D  F1                            7  2
     D  F2                            9P 3
     D  F3                            5  0
     D  F4                           10I 0
     DA                S              7  2 INZ(-10.10)
     DB                S              5  0 INZ(4)
     DC                S              5  3 INZ(0.555)
     DK                S              5  0
     DR                S            200    VARYING
     DP1               PR
     DP2               PR             5  0
     DP3               PR
     C     1             DO        2             K
      * Rounded, truncated, product truncated in spite of (H)
     C                   EVAL(H)   Q.F1 = A / B
     C                   EVAL      R = %CHAR(Q.F1)
     C                   EVAL      Q.F1 = A / B
     C                   EVAL      R = R + ' ' + %CHAR(Q.F1)
     C                   EVAL(H)   Q.F1 = A * C
     C                   EVAL      R = R + ' ' + %CHAR(Q.F1)
      * Into 3 decimals (packed), 0 decimals (zoned) and an integer
     C                   EVAL(H)   Q.F2 = A / 3
     C                   EVAL      R = R + ' ' + %CHAR(Q.F2)
     C                   EVAL      Q.F2 = A / 3
     C                   EVAL      R = R + ' ' + %CHAR(Q.F2)
     C                   EVAL(H)   Q.F3 = A / B
     C                   EVAL      R = R + ' ' + %CHAR(Q.F3)
     C                   EVAL      Q.F3 = A / B
     C                   EVAL      R = R + ' ' + %CHAR(Q.F3)
     C                   EVAL(H)   Q.F4 = A / B
     C                   EVAL      R = R + ' ' + %CHAR(Q.F4)
     C                   EVAL      Q.F4 = A / B
     C                   EVAL      R = R + ' ' + %CHAR(Q.F4)
     C     R             DSPLY
      * P1 and P3 show their own F1, then the field Q.F1 P2 wrote
     C                   CALLP     P1()
     C                   EVAL      R = %CHAR(Q.F1)
     C     R             DSPLY
     C                   CALLP     P3()
     C                   EVAL      R = %CHAR(Q.F1)
     C     R             DSPLY
     C                   EVAL      A = A * -1 + 0.01
     C                   ENDDO
     C                   SETON                                        LR
      * P1: a local F1, then P2 called in an expression
     PP1               B
     DP1               PI
     DF1               S              7  2 INZ(9.99)
     DJ                S              5  0
     C                   EVAL      J = P2()
     C                   EVAL      R = %CHAR(F1)
     C     R             DSPLY
     PP1               E
      * P3: as P1, but P2 called by CALLP
     PP3               B
     DP3               PI
     DF1               S              7  2 INZ(-9.99)
     C                   CALLP     P2()
     C                   EVAL      R = %CHAR(F1)
     C     R             DSPLY
     PP3               E
      * P2: EVAL(H) into Q.F1 (A / 3 rounded), returns 0
     PP2               B
     DP2               PI             5  0
     C                   EVAL(H)   Q.F1 = A / 3
     C                   RETURN    0
     PP2               E
