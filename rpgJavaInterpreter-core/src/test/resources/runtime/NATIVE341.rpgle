      * NATIVE341: a DO *HIVAL loop whose index overflows. *HIVAL
      * gives the loop no limit, so the index I (1 digit) grows from 1
      * to 9 and then cannot hold 10: the program fails. Run by
      * NativeRuntimeTest.doHivalIndexOverflow, which expects the same
      * error on both runtimes.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable, 1 0 = zoned number of 1 digit, 0 decimals); C =
      * code; "DO limit index" loops with index from 1 up to limit,
      * adding 1 at every pass; DSPLY = output; SETON LR = end of
      * program.
     D I               S              1  0
     C                   DO        *HIVAL        I
     C     I             DSPLY
     C                   ENDDO
     C                   SETON                                        LR
