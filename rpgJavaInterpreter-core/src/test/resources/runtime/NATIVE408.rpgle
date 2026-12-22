      * NATIVE408: MOVE into an indicator of a value that is neither 0,
      * 1 nor blank: the statement fails, with the same error on both
      * runtimes. Run by NativeRuntimeTest.movesIntoIndicators.
      *
      * RPG notes: see NATIVE407.
     DS2               S              1    INZ('2')
     C                   MOVE      S2            *IN10
     C     'NOT HERE'    DSPLY
     C                   SETON                                        LR
