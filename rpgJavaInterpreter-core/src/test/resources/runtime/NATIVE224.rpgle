      * NATIVE224: EVAL and EVAL(H) into fields of a data structure and
      * into elements of arrays, natively. Run by NativeRuntimeTest.
      * evalHalfAdjustIntoFieldsAndElements, which checks the same
      * output on both runtimes and that no statement is handed to the
      * old runtime but the CALLP of P3.
      * As in the old runtime (issue #934), (H) rounds only a division
      * that is the whole expression: EVAL(H) F = A / B rounds the last
      * decimal kept (half away from zero), EVAL F = A / B truncates,
      * and EVAL(H) F = A * C truncates too. Values are negative with
      * decimals at the first pass of the loop, positive at the second.
      * The main program then calls P1, which declares a local F1 and
      * calls P2 in an expression: P2 writes the field F1 of the data
      * structure, not the local of P1 (the old runtime resolves some
      * names in the caller first: issue #923). P3 does the same through
      * CALLP: P3 runs on the old runtime (CALLP inside a procedure is
      * not native), which compiles it alone, with P2 inside.
      *
      * RPG notes: fixed format, D = declarations (DS = data structure:
      * its fields share one storage string; a numeric field with no
      * type letter is zoned, P = packed; DIM(n) = array of n elements),
      * C = code. EVAL = assignment, %CHAR = number as text (without
      * leading zeros, '-' when negative); DSPLY = displayed output
      * (what the test checks); SETON LR = end. Procedures: see NATIVE143.
     D DS1             DS
     D  F1                            7  2
     D  F2                            9P 3
     D  F3                            5  0
     DA                S              7  2 INZ(-10.10)
     DB                S              5  0 INZ(4)
     DC                S              5  3 INZ(0.555)
     DK                S              5  0
     DARR              S              7  2 DIM(4)
     DIA               S              5  0 DIM(2)
     DR                S            200    VARYING
     DP1               PR
     DP2               PR             5  0
     DP3               PR
     C     1             DO        2             K
      * Fields: rounded, truncated, product truncated in spite of (H)
     C                   EVAL(H)   F1 = A / B
     C                   EVAL      R = %CHAR(F1)
     C                   EVAL      F1 = A / B
     C                   EVAL      R = R + ' ' + %CHAR(F1)
     C                   EVAL(H)   F1 = A * C
     C                   EVAL      R = R + ' ' + %CHAR(F1)
     C                   EVAL(H)   F2 = A / 3
     C                   EVAL      R = R + ' ' + %CHAR(F2)
     C                   EVAL      F2 = A / 3
     C                   EVAL      R = R + ' ' + %CHAR(F2)
     C                   EVAL(H)   F3 = A / B
     C                   EVAL      R = R + ' ' + %CHAR(F3)
     C                   EVAL      F3 = A / B
     C                   EVAL      R = R + ' ' + %CHAR(F3)
     C     R             DSPLY
      * Array elements: the same, into elements with 2 and 0 decimals
     C                   EVAL(H)   ARR(K) = A / B
     C                   EVAL      ARR(K + 1) = A / B
     C                   EVAL(H)   ARR(4) = A * C
     C                   EVAL(H)   IA(1) = A / B
     C                   EVAL      IA(2) = A / B
     C                   EVAL      R = %CHAR(ARR(K)) + ' ' + %CHAR(ARR(K + 1))
     C                             + ' ' + %CHAR(ARR(4)) + ' '
     C                             + %CHAR(IA(1)) + ' ' + %CHAR(IA(2))
     C     R             DSPLY
      * P1 and P3 show their own F1, then the field F1 P2 wrote
     C                   CALLP     P1()
     C                   EVAL      R = %CHAR(F1)
     C     R             DSPLY
     C                   CALLP     P3()
     C                   EVAL      R = %CHAR(F1)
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
      * P2: EVAL(H) into the field F1 of DS1 (A / 3 rounded), returns 0
     PP2               B
     DP2               PI             5  0
     C                   EVAL(H)   F1 = A / 3
     C                   RETURN    0
     PP2               E
