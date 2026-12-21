      * NATIVE300: an element of an array field of a QUALIFIED
      * structure read at an index beyond the array (QD.COD(6) of 5
      * elements): the same error on both runtimes. Run by
      * NativeRuntimeTest.qualifiedArrayFieldReadOutOfRange.
      *
      * RPG notes: see NATIVE299.
     DQD               DS                  QUALIFIED
     D  COD                           7  0 DIM(5)
      * a number right after the array, where a 6th element would be
     D  NXT                           7  0
     DK                S              5  0
     DS                S              9  0
     C                   EVAL      QD.COD(5) = 12
     C                   EVAL      QD.NXT = 34
     C                   EVAL      K = 5
     C                   EVAL      S = QD.COD(K) * 2
     C     S             DSPLY
      * 6 is beyond the 5 elements: the program fails here
     C                   EVAL      K = 6
     C                   EVAL      S = QD.COD(K) * 2
     C     S             DSPLY
     C                   SETON                                        LR
