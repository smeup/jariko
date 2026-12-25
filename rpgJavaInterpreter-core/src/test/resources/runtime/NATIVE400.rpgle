      * NATIVE400: integer literals assigned to strings, and indicator
      * values assigned to an indicator the old runtime holds (a
      * statement kept on the old runtime in a loop names it). Run by
      * NativeRuntimeTest.integersIntoStringsAndIndicatorsKept, which
      * keeps the statements with KEEP on the old runtime and expects the
      * same output on both runtimes (the old runtime's) and no other
      * statement left to the old runtime.
      * jariko gives a string the digits of the integer, completed with
      * blanks when the string is fixed (C3 = 7 holds '7  '); IBM i does
      * not compile such an assignment.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable; VARYING = string of varying length; N = indicator, a
      * boolean); C = code. EVAL = assignment; *ON/*OFF = true/false;
      * %LEN = length of a string; %CHAR = number as text; 'A' + B =
      * text A followed by B; IF ... ENDIF = condition; DO n ... ENDDO =
      * loop n times; DSPLY = the output the test asserts on; SETON LR =
      * end of program.
     DV                S             10    VARYING
     DC3               S              3
     DS                S             10    VARYING
     DKEEPS            S             10    VARYING
     DIND              S               N
     DKEEPI            S               N
     DR                S             60    VARYING
      * Kept on the old runtime in a loop: S and IND stay with it.
     C                   DO        1
     C                   EVAL      KEEPS = S
     C                   EVAL      KEEPI = IND
     C                   ENDDO
      * Into the varying V and the fixed C3 (natively), and into S (by
      * the old runtime's own assignment).
      * Expected: [0][12345][123][7  ][42] 3 2
     C                   EVAL      V = 0
     C                   EVAL      R = '[' + V + ']'
     C                   EVAL      V = 12345
     C                   EVAL      C3 = 123
     C                   EVAL      R = R + '[' + V + '][' + C3 + ']'
     C                   EVAL      C3 = 7
     C                   EVAL      S = 42
     C                   EVAL      R = R + '[' + C3 + '][' + S + '] '
     C                             + %CHAR(%LEN(C3)) + ' ' + %CHAR(%LEN(S))
     C     R             DSPLY
      * IND set to *ON, then *OFF, written to the old runtime, which
      * reads it in the IF conditions too.
      * Expected: on off
     C                   EVAL      IND = *ON
     C                   IF        IND
     C                   EVAL      R = 'on'
     C                   ENDIF
     C                   EVAL      IND = *OFF
     C                   IF        NOT IND
     C                   EVAL      R = R + ' off'
     C                   ENDIF
     C     R             DSPLY
     C                   SETON                                        LR
