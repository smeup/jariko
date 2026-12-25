      * NATIVE148: CLEAR of arrays that are fields of a data structure,
      * natively, in a loop, as the old runtime does it. Run by
      * NativeRuntimeTest.dataStructureArrayClear, which expects the
      * same output on both runtimes (expected values in the comments)
      * and checks that no statement goes to the old runtime.
      *
      * RPG notes: see NATIVE146 (D = declarations, DS = data structure:
      * its fields follow it and share its bytes; DIM(n) = array of n
      * elements; 5 2 = zoned number of 5 digits with 2 decimals, 7P 2 =
      * the same packed; C = code, DO n K ... ENDDO = loop with K from 1
      * to n, %CHAR = a number as text, DSPLY = displayed output, SETON
      * LR = end of program). CLEAR ARR = every element of ARR gets the
      * blank value of its type: blanks for a string, zero for a number.
     DADS              DS
     DTXT                             2
     DNAM                             3    DIM(3)
     DQTY                             5  2 DIM(3)
     DPK                              7P 2 DIM(3)
     DEND                             2
     DK                S              3  0
     DI                S              3  0
     DR                S             60    VARYING
      * TXT and END, around the arrays, are never cleared
     C                   EVAL      TXT = '<<'
     C                   EVAL      END = '>>'
     C                   DO        3             K
      * fill the three arrays, then clear one of them
     C                   DO        3             I
     C                   EVAL      NAM(I) = 'AB'
     C                   EVAL      QTY(I) = K + I
     C                   EVAL      PK(I) = K * 10
     C                   ENDDO
     C                   IF        K = 1
     C                   CLEAR                   NAM
     C                   ENDIF
     C                   IF        K = 2
     C                   CLEAR                   QTY
     C                   ENDIF
     C                   IF        K = 3
     C                   CLEAR                   PK
     C                   ENDIF
      * K = 1: <<|   |   |2.00|4.00|10.00|>>
      * K = 2: <<|AB |AB |.00|.00|20.00|>>
      * K = 3: <<|AB |AB |4.00|6.00|.00|>>
     C                   EVAL      R = TXT + '|' + NAM(1) + '|' + NAM(3)
     C                             + '|' + %CHAR(QTY(1)) + '|'
     C                             + %CHAR(QTY(3)) + '|' + %CHAR(PK(2))
     C                             + '|' + END
     C     R             DSPLY
     C                   ENDDO
     C                   SETON                                        LR
