      * NATIVE146: %LOOKUP in arrays that are fields of a
      * data structure, natively, as the old runtime does it. Run by
      * NativeRuntimeTest.dataStructureLookupFunctions, which expects
      * the same output on both runtimes (expected values in the
      * comments) and checks that no statement goes to the old runtime.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable, DS = data structure: its fields follow it and share its
      * bytes, like a byte buffer read through views; 3 = 3 characters;
      * 5 2 = number of 5 digits with 2 decimals, stored as text digits
      * (zoned); 7P 2 = the same packed (two digits per byte); DIM(n) =
      * array of n elements); C = code. %LOOKUP(V:ARR) = the index
      * (from 1) of the first element of ARR equal to V, 0 when none;
      * %LOOKUP(V:ARR:S:N) searches N elements from the S-th one.
      * DO n K ... ENDDO = loop with K from 1 to n,
      * %SUBST(S:P:N) = N characters of S from P, %CHAR = a number as
      * text, DSPLY = displayed output (what the test checks), SETON LR =
      * end of program.
     DADS              DS
     DNAM                             3    DIM(4)
     DQTY                             5  2 DIM(4)
     DPK                              7P 2 DIM(4)
     DK                S              3  0
     DC                S              3  0
     DQ                S              5  2
     DSTR              S              3
     DR                S             50    VARYING
      * NAM is 'AA', 'BB', 'CC', 'BB'; QTY is 1.50, 2.25, 3.00, 2.25;
      * PK is 10.00, 20.50, 30.00, 40.00
     C                   EVAL      NAM(1) = 'AA'
     C                   EVAL      NAM(2) = 'BB'
     C                   EVAL      NAM(3) = 'CC'
     C                   EVAL      NAM(4) = 'BB'
     C                   EVAL      QTY(1) = 1.5
     C                   EVAL      QTY(2) = 2.25
     C                   EVAL      QTY(3) = 3
     C                   EVAL      QTY(4) = 2.25
     C                   EVAL      PK(1) = 10
     C                   EVAL      PK(2) = 20.5
     C                   EVAL      PK(3) = 30
     C                   EVAL      PK(4) = 40
      * In a loop, the 2-character pieces 'AA', 'BB', 'XX', 'CC' in NAM
      * (trailing blanks do not count): 1,2,0,3,
     C                   EVAL      R = ''
     C                   DO        4             K
     C                   EVAL      STR = %SUBST('AABBXXCC':K * 2 - 1:2)
     C                   EVAL      R = R + %CHAR(%LOOKUP(STR:NAM)) + ','
     C                   ENDDO
     C     R             DSPLY
      * 'BB' from the 3rd element: 4; from the 3rd, 1 element: 0; a
      * literal: 2
     C                   EVAL      STR = 'BB'
     C                   EVAL      C = 3
     C                   EVAL      R = %CHAR(%LOOKUP(STR:NAM:C))
     C                   EVAL      R = R + ' ' + %CHAR(%LOOKUP(STR:NAM:C:1))
     C                   EVAL      R = R + ' ' + %CHAR(%LOOKUP('BB':NAM))
     C     R             DSPLY
      * Numbers by value: 2.25 is the 2nd of QTY, from the 3rd the 4th;
      * 3 equals 3.00: 2 4 3; 7 is not there: 0
     C                   EVAL      Q = 2.25
     C                   EVAL      R = %CHAR(%LOOKUP(Q:QTY))
     C                   EVAL      R = R + ' ' + %CHAR(%LOOKUP(Q:QTY:3))
     C                   EVAL      R = R + ' ' + %CHAR(%LOOKUP(3:QTY))
     C                   EVAL      R = R + ' ' + %CHAR(%LOOKUP(7:QTY))
     C     R             DSPLY
      * In the packed PK, for K * 10 = 10, 20, 30, 40, 50: 1,0,3,4,0,
     C                   EVAL      R = ''
     C                   DO        5             K
     C                   EVAL      Q = K * 10
     C                   EVAL      R = R + %CHAR(%LOOKUP(Q:PK)) + ','
     C                   ENDDO
     C     R             DSPLY
     C                   SETON                                        LR
