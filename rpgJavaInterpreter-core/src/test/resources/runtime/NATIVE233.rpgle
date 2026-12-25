      * NATIVE233: EVAL ARR(I) += x, -= x and *= x into elements of numeric
      * arrays, natively. Run by NativeRuntimeTest.
      * evalOperatorsIntoArrayElements, which checks the same output on both
      * runtimes and that no statement is handed to the old runtime (with its
      * hook keeping CALLP inside procedures there, only the CALLP of P3).
      * As in the old runtime, ARR(I) += x is the assignment of
      * ARR(I) + x: the sum is computed exactly, then truncated to the
      * decimals of the element (IA has none), or rounded by EVAL(H). A
      * division after += or -= is computed to 34 digits (issue #946).
      * Values are negative with decimals at the first pass of the
      * loop, positive at the second.
      * The main program then calls P1, which declares a local I and calls P2
      * in an expression: P2 adds 1 to ARR(I) with the I of the program (2),
      * not the local of P1 (4). P3 does the same through CALLP: P3 is native;
      * with the hook it runs on the old runtime, which compiles it alone, with
      * P2.
      *
      * RPG notes: fixed format, D = declarations (DS = data structure,
      * FLD is an array field of it; DIM(n) = array of n elements; 7 2
      * = a number of 7 digits with 2 decimals), C = code. DO n K ...
      * ENDDO = loop with K from 1 to n; EVAL = assignment (EVAL(H)
      * rounds); %CHAR = number as text (without leading zeros, '-'
      * when negative); DSPLY = displayed output (what the test checks);
      * SETON LR = end. Procedures: see NATIVE143.
     D DS1             DS
     D  FLD                           5  1 DIM(2)
     DA                S              7  2 INZ(-10.15)
     DB                S              5  0 INZ(3)
     DC                S              5  3 INZ(0.555)
     DI                S              5  0 INZ(2)
     DK                S              5  0
     DJ                S              5  0
     DARR              S              7  2 DIM(4)
     DIA               S              5  0 DIM(2)
     DR                S            200    VARYING
     DP1               PR
     DP2               PR             5  0
     DP3               PR
     C     1             DO        2             K
      * +=, -= and *= of numbers with decimals into ARR, IA and FLD
     C                   EVAL      ARR(K) += A
     C                   EVAL      ARR(K + 1) -= A * C
     C                   EVAL      ARR(I) *= B
     C                   EVAL      IA(K) += A
     C                   EVAL      IA(1) -= C
     C                   EVAL      FLD(K) += A * C
     C                   EVAL      FLD(1) *= -2
      * A division (34 digits) added, the sum rounded by (H); then
      * subtracted, the difference truncated
     C                   EVAL(H)   ARR(4) += A / B
     C                   EVAL      ARR(3) -= A / B
     C                   EVAL      R = %CHAR(ARR(1)) + ' ' + %CHAR(ARR(2))
     C                             + ' ' + %CHAR(ARR(3)) + ' '
     C                             + %CHAR(ARR(4)) + ' ' + %CHAR(IA(1))
     C                             + ' ' + %CHAR(IA(2)) + ' '
     C                             + %CHAR(FLD(1)) + ' ' + %CHAR(FLD(2))
     C     R             DSPLY
      * P1 and P3 add 1 to ARR(2) through P2
     C                   CALLP     P1()
     C                   CALLP     P3()
     C                   EVAL      R = %CHAR(ARR(2)) + ' ' + %CHAR(ARR(4))
     C     R             DSPLY
     C                   EVAL      A = A * -1 + 0.01
     C                   ENDDO
     C                   SETON                                        LR
      * P1: a local I, then P2 called in an expression
     PP1               B
     DP1               PI
     DI                S              5  0 INZ(4)
     C                   EVAL      J = P2()
     PP1               E
      * P3: as P1, but P2 called by CALLP
     PP3               B
     DP3               PI
     DI                S              5  0 INZ(4)
     C                   CALLP     P2()
     PP3               E
      * P2: adds 1 to ARR(I), I of the program, returns 0
     PP2               B
     DP2               PI             5  0
     C                   EVAL      ARR(I) += 1
     C                   RETURN    0
     PP2               E
