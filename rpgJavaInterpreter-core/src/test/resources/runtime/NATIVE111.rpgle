      * NATIVE111: a GOTO in the main body to a TAG that only a subroutine
      * has is an error, the same on both runtimes: jariko reports that it
      * cannot find the TAG. Run by NativeRuntimeTest.gotoFromTheMainBodyToA
      * SubroutineTag, which compares the errors of the two runtimes.
      *
      * RPG notes: fixed format; D = declarations, C = code; BEGSR..ENDSR =
      * subroutine definition; TAG names a place, GOTO jumps there; EVAL =
      * assignment; DSPLY = output; SETON LR = end of program.
     DN                S              5  0
      * The GOTO fails after N = 1: N is never shown.
     C                   EVAL      N = 1
     C                   GOTO      IN1
     C     N             DSPLY
     C                   SETON                                        LR
      * SR1 is never run: it only holds the TAG IN1.
     C     SR1           BEGSR
     C     IN1           TAG
     C                   EVAL      N = 3
     C                   ENDSR
