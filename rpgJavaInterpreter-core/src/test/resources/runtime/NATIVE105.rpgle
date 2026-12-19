      * %LOOKUPGT of an array declared without ASCEND or DESCEND,
      * natively: the same error as the old runtime gives. Run by
      * NativeRuntimeTest. RPG notes: fixed format, D = declarations (A:
      * array of 3 numbers; K: number), C = code. %LOOKUPGT(value:array) =
      * index of the element closest to but greater than the value; EVAL =
      * assignment; DO = counted loop; SETON LR = end of program.
     DA                S              3  0 DIM(3)
     DK                S              3  0
     C     1             DO        2             K
     C                   EVAL      K = %LOOKUPGT(K:A)
     C                   ENDDO
     C                   SETON                                        LR
