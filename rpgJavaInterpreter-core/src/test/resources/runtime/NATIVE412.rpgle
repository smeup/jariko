      * NATIVE412: MOVE of a string that is no *ISO date into a date.
      * Run by NativeRuntimeTest.movesOfDates, which expects the same
      * error on both runtimes and no statement left to the old one:
      * '2023-6-15' has 7 digits, an *ISO date needs 8.
      *
      * RPG notes: see NATIVE411 (factor 1 = the format of the date).
     DD2               S               D   INZ(D'2025-12-29')
     DC10              S             10    INZ('2023-6-15')
     C     *ISO          MOVE      C10           D2
     C                   SETON                                        LR
