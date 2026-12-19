      * NATIVE123: %CHECK and %XLATE with a start that is not a literal
      * on the native runtime. Run by NativeRuntimeTest.checkAndXlateStart,
      * which expects the same output on both runtimes (see the expected
      * values below) and checks that no statement goes to the old
      * runtime.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable; 10 = 10 characters, 3 0 = number of 3 digits with 0
      * decimals; VARYING = string of varying length); C = code. EVAL =
      * assignment. %CHECK(set:base:start) = position (1-based) of the
      * first character of base, from start, that is not in set, 0 when
      * there is none; %XLATE(from:to:string:start) = string with each
      * character of from replaced by the one of to at the same place,
      * from start on; %CHAR = number as text; %TRIM = text without the
      * blanks around it; DO n I ... ENDDO = loop with I from 1 to n;
      * DSPLY = the output the test asserts on; SETON LR = end of program.
     DS                S             10    INZ('AAB  AAC')
     DI                S              3  0
     DJ                S              3  0
     DP                S              3  0
     DR                S             30    VARYING
     DL                S              3    INZ('abc')
     DU                S              3    INZ('ABC')
      * 1. %CHECK from a variable, in a loop: the first character that is
      * not 'A' from I. S has 10 characters (blanks at the end).
      * Expected: 3-3-3-4-
     C                   EVAL      R = ''
     C                   DO        4             I
     C                   EVAL      P = %CHECK('A':S:I)
     C                   EVAL      R = R + %CHAR(P) + '-'
     C                   ENDDO
     C     R             DSPLY
      * 2. Start 0 (searched from the first character) and past the end
      * of the base. Expected: 3 0
     C                   EVAL      J = 0
     C                   EVAL      P = %CHECK('A':S:J)
     C                   EVAL      R = %CHAR(P)
     C                   EVAL      J = 11
     C                   EVAL      P = %CHECK('A':S:J)
     C                   EVAL      R = R + ' ' + %CHAR(P)
     C     R             DSPLY
      * 3. A start computed by an expression (I is 5 after the loop, so
      * the start is 2), in a condition. Expected: 8
     C                   IF        %CHECK(' AB':S:I - 3) = 8
     C                   EVAL      R = %CHAR(%CHECK(' AB':S:I - 3))
     C                   ENDIF
     C     R             DSPLY
      * 4. %XLATE from a variable, in a loop: lowercase (L) to uppercase
      * (U) from I. Expected: ABCABC-aBCABC-abCABC-
     C                   EVAL      R = ''
     C                   DO        3             I
     C                   EVAL      R = R + %XLATE(L:U:'abcabc':I) + '-'
     C                   ENDDO
     C     R             DSPLY
      * 5. %XLATE of L with start 0 and -1 (the whole string), 3 (the old
      * runtime leaves the last character as it is) and 7 (past the end).
      * Expected: ABC ABC abc abc
     C                   EVAL      J = 0
     C                   EVAL      R = %XLATE(L:U:L:J)
     C                   EVAL      J = -1
     C                   EVAL      R = R + ' ' + %XLATE(L:U:L:J)
     C                   EVAL      J = 3
     C                   EVAL      R = R + ' ' + %XLATE(L:U:L:J)
     C                   EVAL      J = 7
     C                   EVAL      R = R + ' ' + %XLATE(L:U:L:J)
     C     R             DSPLY
     C                   SETON                                        LR
