      * NATIVE430: OCCUR of a data structure declared without OCCURS. Run
      * by NativeRuntimeTest.occurWithoutOccurs, which expects the same
      * error on both runtimes (OCCUR not supported). RPG notes: fixed
      * format; D = declarations (DS = data structure, its fields below
      * it); C = code; OCCUR n = copy n of a structure with OCCURS is the
      * current one; DSPLY = output; SETON LR = end of program.
      * N, a number the native runtime holds, makes the program run natively.
     DN                S              3  0
     DDS2              DS
     D FA                             6
     C                   EVAL      N = 1
     C     N             DSPLY
     C     3             OCCUR     DS2
     C     FA            DSPLY
     C                   SETON                                        LR
