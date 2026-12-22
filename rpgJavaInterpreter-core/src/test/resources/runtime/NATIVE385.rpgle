      * NATIVE385: EVAL %SUBST(V:3:1) = 'X' in the main program, V a
      * VARYING string of 2 characters now ('AB'): the 3rd character is
      * not in V, the old runtime fails. Run by NativeRuntimeTest.
      * substTargetErrors, which expects the same error on both runtimes
      * and the statement native. RPG notes: see NATIVE383.
     DV                S             10    VARYING INZ('AB')
      * The error comes before DSPLY
     C                   EVAL      %SUBST(V:3:1) = 'X'
     C     V             DSPLY
     C                   SETON                                        LR
