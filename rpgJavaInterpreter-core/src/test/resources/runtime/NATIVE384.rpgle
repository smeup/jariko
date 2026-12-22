      * NATIVE384: EVAL %SUBST(T:4:3) = 'X' in a procedure, T of 5
      * characters: the characters 4 to 6 are not all in T, the old
      * runtime fails. Run by NativeRuntimeTest.substTargetErrors, which
      * expects the same error on both runtimes, the procedure native.
      * RPG notes: see NATIVE383.
     DP                PR
     C                   CALLP     P()
     C                   SETON                                        LR
      * P: the error comes before DSPLY
     PP                B
     DP                PI
     DT                S              5    INZ('ABCDE')
     C                   EVAL      %SUBST(T:4:3) = 'X'
     C     T             DSPLY
     PP                E
