      * NATIVE474: a call by a literal name of a program that does not
      * exist, without an error indicator: the program fails with the same
      * error on both runtimes (NativeRuntimeTest.callOfMissingProgram).
      * RPG notes: see NATIVE473.
     D N               S              7  0 INZ(1)
     C                   EVAL      N = N + 1
     C                   CALL      'NATNOPGM'
     C                   PARM                    N
     C     N             DSPLY
     C                   SETON                                        LR
