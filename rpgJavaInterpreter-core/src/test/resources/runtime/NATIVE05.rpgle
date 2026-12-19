      * CAT on fixed-length strings, which the native runtime runs without
      * the old one.
      * Run by NativeRuntimeTest, with the native runtime off and on: the
      * output must be the same (the expected values are in the comments,
      * between brackets to show the blanks).
      * RPG notes: fixed format, D = declarations (S = standalone, the
      * number = length), C = code. "A CAT B:n R" puts A, n blanks and B in
      * R; without :n, A is kept with its trailing blanks; without A, R
      * itself is A. The result is cut to the length of R; when shorter,
      * the rest of R stays as it was, or becomes blanks with CAT(P).
      * EVAL = assignment, DO n / ENDDO = loop, DSPLY = displayed output
      * (what the test checks), SETON LR = end.
     D A               S              6    INZ('HELLO ')
     D B               S              6    INZ('WORLD!')
     D R               S             20    INZ(*ALL'X')
     D S               S              8
     D W               S             22
      * A with its blank, then B; the rest of R stays X:
      * [HELLO WORLD!XXXXXXXX]
     C     A             CAT       B             R
     C                   EVAL      W = '[' + R + ']'
     C     W             DSPLY
      * One blank between the trimmed A and B, the rest blank:
      * [HELLO WORLD!        ]
     C     A             CAT(P)    B:1           R
     C                   EVAL      W = '[' + R + ']'
     C     W             DSPLY
      * Without factor 1: R (20 characters) then B, cut to 20: R unchanged
     C                   CAT       B             R
     C                   EVAL      W = '[' + R + ']'
     C     W             DSPLY
      * Cut to the 8 characters of S: [HELLOWOR]
     C     A             CAT       B:0           S
     C                   EVAL      W = '[' + S + ']'
     C     W             DSPLY
      * S as factor 2 of its own CAT, three times in a loop:
      * [ABABABHE]
     C                   DO        3
     C     'AB'          CAT       S             S
     C                   ENDDO
     C                   EVAL      W = '[' + S + ']'
     C     W             DSPLY
     C                   SETON                                        LR
