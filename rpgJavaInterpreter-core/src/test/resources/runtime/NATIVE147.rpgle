      * NATIVE147: %LOOKUPGT in an array field of a data structure
      * declared without ASCEND or DESCEND, which the old runtime refuses
      * ("Array must be defined with ASCEND or DESCEND keyword"). Run by
      * NativeRuntimeTest.dataStructureLookupGtWithoutAscend, which
      * expects the same error on both runtimes.
      *
      * RPG notes: see NATIVE146 (D = declarations, DS = data structure,
      * DIM(n) = array, C = code, %LOOKUPGT(V:ARR) = the index of the
      * element nearest to V that is greater than V, DSPLY = displayed
      * output, SETON LR = end of program).
     DADS              DS
     DQTY                             5  2 DIM(4)
     DR                S             50    VARYING
      * QTY is 1.00, 2.00, 3.00, 4.00
     C                   EVAL      QTY(1) = 1
     C                   EVAL      QTY(2) = 2
     C                   EVAL      QTY(3) = 3
     C                   EVAL      QTY(4) = 4
      * fails: QTY has no ASCEND
     C                   EVAL      R = %CHAR(%LOOKUPGT(2:QTY))
     C     R             DSPLY
     C                   SETON                                        LR
