      * NATIVE125: SCAN, CHECK, CHECKR, XLATE and SUBST with a start or a
      * length taken from a variable, on the native runtime. Run by
      * NativeRuntimeTest.positionsFromVariables, which expects the same
      * output on both runtimes (see the expected values below) and
      * checks that no statement goes to the old runtime.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable; 10 = 10 characters, 3 0 = number of 3 digits with 0
      * decimals; VARYING = string of varying length); C = code.
      * A:N SCAN B:S P = position in P of A (its first N characters) in B
      * from position S, 0 if none. A CHECK B:S P = position in P of the
      * first character of B, from S, that is not one of the characters
      * of A; CHECKR the same backwards from S to the first; 0 if none.
      * F:T XLATE S:P X = S with each character of F turned into the one
      * of T, from position P, into X. N SUBST S:P X = N characters of S
      * from P over the start of X ((P) = X blanked first). EVAL =
      * assignment; %CHAR = number as text; %TRIM = text without the
      * blanks around it; + of strings joins them; DO n I ... ENDDO = loop
      * with I from 1 to n; DSPLY = the output the test asserts on;
      * SETON LR = end of program.
     DS                S             10    INZ('ABCABCABC')
     DV                S             10    INZ('AAB  AAC')
     DL                S              5    INZ('abcab')
     DI                S              3  0
     DJ                S              3  0
     DP                S              3  0
     DX                S             10
     DR                S             40    VARYING
      * 1. SCAN for 'C' in S (ABCABCABC) from I, in a loop.
      * Expected: 3-3-3-6-
     C                   EVAL      R = ''
     C                   DO        4             I
     C     'C'           SCAN      S:I           P
     C                   EVAL      R = R + %CHAR(P) + '-'
     C                   ENDDO
     C     R             DSPLY
      * 2. SCAN of the first J (2) characters of CAX (CA), and of 'A'
      * from J (7). Expected: 3 7
     C                   EVAL      J = 2
     C     'CAX':J       SCAN      S             P
     C                   EVAL      R = %CHAR(P)
     C                   EVAL      J = 7
     C     'A'           SCAN      S:J           P
     C                   EVAL      R = R + ' ' + %CHAR(P)
     C     R             DSPLY
      * 3. CHECK of V (AAB  AAC) against 'A' from I, in a loop.
      * Expected: 3-3-3-4-
     C                   EVAL      R = ''
     C                   DO        4             I
     C     'A'           CHECK     V:I           P
     C                   EVAL      R = R + %CHAR(P) + '-'
     C                   ENDDO
     C     R             DSPLY
      * 4. CHECKR of V against 'A ' back from J: 8, 7, 2 and 1 (A, so
      * nothing is found; 0 is status 00100). Expected: 8 3 0 0
     C                   EVAL      J = 8
     C     'A '          CHECKR    V:J           P
     C                   EVAL      R = %CHAR(P)
     C                   EVAL      J = 7
     C     'A '          CHECKR    V:J           P
     C                   EVAL      R = R + ' ' + %CHAR(P)
     C                   EVAL      J = 2
     C     'A '          CHECKR    V:J           P
     C                   EVAL      R = R + ' ' + %CHAR(P)
     C                   EVAL      J = 1
     C     'A '          CHECKR    V:J           P
     C                   EVAL      R = R + ' ' + %CHAR(P)
     C     R             DSPLY
      * 5. XLATE of L (abcab) to uppercase a and b from I, in a loop, then
      * from 0 (the whole string). Expected: ABcAB-aBcAB-abcAB-ABcAB
     C                   EVAL      R = ''
     C                   DO        3             I
     C     'ab':'AB'     XLATE     L:I           X
     C                   EVAL      R = R + %TRIM(X) + '-'
     C                   ENDDO
     C                   EVAL      J = 0
     C     'ab':'AB'     XLATE     L:J           X
     C                   EVAL      R = R + %TRIM(X)
     C     R             DSPLY
      * 6. SUBST(P) of I characters of S from I, in a loop.
      * Expected: A-BC-CAB-
     C                   EVAL      R = ''
     C                   DO        3             I
     C     I             SUBST(P)  S:I           X
     C                   EVAL      R = R + %TRIM(X) + '-'
     C                   ENDDO
     C     R             DSPLY
      * 7. SUBST of S from J (2) to its end over the start of X, which
      * keeps its last character. Expected: [BCABCABC Z]
     C                   EVAL      X = 'ZZZZZZZZZZ'
     C                   EVAL      J = 2
     C                   SUBST     S:J           X
     C                   EVAL      R = '[' + X + ']'
     C     R             DSPLY
     C                   SETON                                        LR
