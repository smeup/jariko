      * NATIVE499: a field of a data structure passed by reference that does
      * not fit the parameter, run by
      * NativeRuntimeTest.fieldTooLongForItsParameter, which expects the same
      * error on both runtimes: 1234567 has more digits than the 5 of the
      * parameter. The call before it, with a value that fits, is made
      * natively and gives 124 back.
      *
      * RPG notes: see NATIVE498.
     DDS1              DS
     D FN                             9S 0
     DSHORT            PR
     D pN                             5  0
     C                   EVAL      FN = 123
     C                   CALLP     SHORT(FN)
     C     FN            DSPLY
     C                   EVAL      FN = 1234567
     C                   CALLP     SHORT(FN)
     C     FN            DSPLY
     C                   SETON                                        LR
      * SHORT: 1 added to its parameter
     PSHORT            B
     DSHORT            PI
     D pN                             5  0
     C                   EVAL      pN = pN + 1
     PSHORT            E
