      * NATIVE301: an element of a packed array field of a QUALIFIED
      * structure written at index 0 (QD.PK(K) with K = 0; elements
      * count from 1): the same error on both runtimes. Run by
      * NativeRuntimeTest.qualifiedArrayFieldWrittenOutOfRange.
      *
      * RPG notes: see NATIVE299.
     DQD               DS                  QUALIFIED
     D  PK                            7P 2 DIM(5)
     DK                S              5  0
     C                   EVAL      K = 1
     C                   EVAL      QD.PK(K) = 1.5
     C                   EVAL      K = K - 1
      * index 0: the program fails here
     C                   EVAL      QD.PK(K) = 2.5
     C     K             DSPLY
     C                   SETON                                        LR
