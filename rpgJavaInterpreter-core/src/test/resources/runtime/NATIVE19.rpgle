      * Reading an array element out of range, in a loop that runs
      * natively: the same error on both runtimes. Run by
      * NativeRuntimeTest (arrayReadOutOfRange). RPG notes: fixed format,
      * D = declarations (DIM(3) = array of 3 elements), C = code, FOR =
      * loop, EVAL = assignment, DSPLY = displayed output, SETON LR = end.
      * The loop reads ARR(1) to ARR(4): the fourth read fails.
     D ARR             S              5    DIM(3)
     D I               S              3  0
     D W               S              5
     C                   FOR       I = 1 TO 4
     C                   EVAL      W = ARR(I)
     C                   ENDFOR
     C     W             DSPLY
     C                   SETON                                        LR
