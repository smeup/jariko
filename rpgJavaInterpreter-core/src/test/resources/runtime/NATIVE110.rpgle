      * NATIVE110: a GOTO in a subroutine to a TAG that is neither in it nor
      * in the main body (it is in another subroutine) is an error, the same
      * on both runtimes: jariko reports "Offset -1 is not valid." for the
      * EXSR. Run by NativeRuntimeTest.gotoToATagOfAnotherSubroutine, which
      * compares the errors of the two runtimes.
      *
      * RPG notes: fixed format; D = declarations, C = code; EXSR/BEGSR..
      * ENDSR = subroutine call/definition; TAG names a place, GOTO jumps
      * there; EVAL = assignment; DSPLY = output; SETON LR = end of program.
     DN                S              5  0
      * SR1 is run once, its GOTO fails: N is never shown.
     C                   EVAL      N = 1
     C                   EXSR      SR1
     C     N             DSPLY
     C                   SETON                                        LR
      * SR1 jumps to IN2, a TAG of SR2.
     C     SR1           BEGSR
     C                   EVAL      N = 2
     C                   GOTO      IN2
     C                   ENDSR
     C     SR2           BEGSR
     C     IN2           TAG
     C                   EVAL      N = 3
     C                   ENDSR
