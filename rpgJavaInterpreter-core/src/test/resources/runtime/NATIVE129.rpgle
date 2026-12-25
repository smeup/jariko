      * NATIVE129: DOWxx and DOUxx loops that compare strings, natively,
      * as the old runtime compares them. Run by
      * NativeRuntimeTest.stringLoops, which expects the same output on
      * both runtimes (expected values in the comments) and checks that
      * no statement goes to the old runtime.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable; 5 = string of 5 characters, padded with blanks; VARYING
      * = string of varying length; 3 0 = number of 3 digits); C = code.
      * A DOWxx F2 ... ENDDO loop (factor 1 in columns 12-25) runs while
      * "factor 1 xx factor 2" holds; DOUxx runs its body at least once,
      * then until it holds. xx is EQ, NE, GT, GE, LT or LE. Strings are
      * compared character by character in the job's character set, the
      * shorter padded with blanks to the length of the longer one (a
      * fixed string keeps its trailing blanks). EVAL = assignment,
      * %SUBST(S:P:L) = L characters of S from P, %LEN = length, LEAVE =
      * exit the loop, DSPLY = the output the test asserts on, SETON LR =
      * end of program.
     DF                S              5
     DV                S             10    VARYING
     DW                S             10    VARYING
     DI                S              3  0
     DR                S             30    VARYING
      * 1. DOWNE of a fixed string and a literal: F grows to XXXXX.
      * Expected: XXXXX 5
     C                   EVAL      I = 0
     C                   EVAL      V = ''
     C     F             DOWNE     'XXXXX'
     C                   EVAL      V = V + 'X'
     C                   EVAL      F = V
     C                   EVAL      I = I + 1
     C                   ENDDO
     C                   EVAL      R = F + ' ' + %CHAR(I)
     C     R             DSPLY
      * 2. DOWLT of two varying strings: V grows by one letter while it
      * is before W = 'ABD' (in order 'A' < 'AB' < 'ABC' < 'ABD').
      * Expected: ABD
     C                   EVAL      V = 'A'
     C                   EVAL      W = 'ABD'
     C     V             DOWLT     W
     C                   EVAL      I = %LEN(V) + 1
     C                   EVAL      V = V + %SUBST('ABD':I:1)
     C                   ENDDO
     C     V             DSPLY
      * 3. DOUEQ of a varying string and a fixed one: V is A, AB, ABC...
      * until V = F, at most 5 times. F holds 'ABC' and two blanks: V =
      * 'ABC', padded with blanks to 5, equals it. Expected: [ABC] 3
     C                   EVAL      F = 'ABC'
     C                   EVAL      I = 0
     C     V             DOUEQ     F
     C                   EVAL      I = I + 1
     C                   EVAL      V = %SUBST('ABCDE':1:I)
     C                   IF        I = 5
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO
     C                   EVAL      R = '[' + V + '] ' + %CHAR(I)
     C     R             DSPLY
      * 4. DOUGE of a varying string and a literal: runs once even if it
      * holds at the start. Expected: 1
     C                   EVAL      I = 0
     C                   EVAL      V = 'Z'
     C     V             DOUGE     'B'
     C                   EVAL      I = I + 1
     C                   ENDDO
     C                   EVAL      R = %CHAR(I)
     C     R             DSPLY
      * 5. DOWGT (body not run), DOWLE, DOUNE and DOUGT with LEAVE:
      * lowercase and uppercase letters, compared in the job's character
      * set, where 'a' comes before 'A'. Expected: - Y 1 1
     C                   EVAL      R = '-'
     C                   EVAL      V = 'a'
     C     V             DOWGT     'A'
     C                   EVAL      R = R + ' N'
     C                   LEAVE
     C                   ENDDO
     C     V             DOWLE     'A'
     C                   EVAL      R = R + ' Y'
     C                   LEAVE
     C                   ENDDO
     C                   EVAL      I = 0
     C     V             DOUNE     'b'
     C                   EVAL      I = I + 1
     C                   ENDDO
     C                   EVAL      R = R + ' ' + %CHAR(I)
     C                   EVAL      I = 0
     C     'A'           DOUGT     V
     C                   EVAL      I = I + 1
     C                   IF        I = 3
     C                   LEAVE
     C                   ENDIF
     C                   ENDDO
     C                   EVAL      R = R + ' ' + %CHAR(I)
     C     R             DSPLY
     C                   SETON                                        LR
