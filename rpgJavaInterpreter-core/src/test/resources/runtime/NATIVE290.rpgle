      * NATIVE290: XFOOT into fields of data structures and of an array
      * field of a data structure, in a loop. Run by
      * NativeRuntimeTest.xfootIntoDataStructureFields, which expects
      * the same output on both runtimes (expected values in the
      * comments) and checks that no statement goes to the old runtime.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable, DS = data structure, its fields on the lines below;
      * QUALIFIED = its fields are named DS.FIELD; 7 2 = number of 7
      * digits with 2 decimals, 10I 0 = integer; DIM(n) = array of n
      * elements; VARYING = string of varying length); C = code.
      * XFOOT A R = R gets the sum of the elements of A (cut to the
      * decimals of R); DO n K ... ENDDO = loop with K from 1 to n;
      * EVAL = assignment; %CHAR = number as text; DSPLY = the output
      * the test asserts on; SETON LR = end of program.
     DIMP              S              7  2 DIM(4)
     DTOTALS           DS
     D TOTIMP                         9  2
     D TOTINT                         7  0
     D TOTONE                         7  1
     DQT               DS                  QUALIFIED
     D SUM                            9  2
     DROW              DS
     D QTY                            5  0 DIM(3)
     DK                S             10I 0
     DR                S             50    VARYING
      * In each pass IMP(K) = K * 1.25 + 0.01 and ROW's QTY(K) = K * 10,
      * then the sums go to the fields: TOTIMP (2 decimals), TOTINT (no
      * decimals: cut), TOTONE (1 decimal: cut), QT.SUM, and TOTINT again
      * from QTY. Expected after the 3rd pass: 7.53 7 7.5 7.53 60
     C                   DO        3             K
     C                   EVAL      IMP(K) = K * 1.25 + 0.01
     C                   EVAL      QTY(K) = K * 10
     C                   XFOOT     IMP           TOTIMP
     C                   XFOOT     IMP           TOTINT
     C                   XFOOT     IMP           TOTONE
     C                   XFOOT     IMP           QT.SUM
     C                   ENDDO
     C                   EVAL      R = %CHAR(TOTIMP) + ' ' + %CHAR(TOTINT)
     C                             + ' ' + %CHAR(TOTONE) + ' '
     C                             + %CHAR(QT.SUM)
     C                   XFOOT     QTY           TOTINT
     C                   EVAL      R = R + ' ' + %CHAR(TOTINT)
     C     R             DSPLY
     C                   SETON                                        LR
