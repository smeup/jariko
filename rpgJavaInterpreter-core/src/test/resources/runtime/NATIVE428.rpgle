      * NATIVE428: a FOR whose index, a field of a data structure that the
      * old runtime holds, gets a value too long for it: after the pass
      * with D1 = 9 the increment gives 10, which a 1-digit field cannot
      * hold. Run by NativeRuntimeTest.forIndexHeldByTheOldRuntimeTooLong,
      * which expects the same error on both runtimes. See NATIVE427 for
      * the RPG notes (FOR = counted loop; DSPLY = output; SETON LR = end
      * of program).
      * N, a number the native runtime holds, makes the program run natively.
     DN                S              3  0
     DDS1              DS
     D D1                      1      1S 0
     C                   EVAL      N = 1
     C     N             DSPLY
     C                   FOR       D1 = 7 TO 9
     C     D1            DSPLY
     C                   ENDFOR
     C                   SETON                                        LR
