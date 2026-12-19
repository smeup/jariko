      * Elements of string arrays, MOVE, MOVEL and CLEAR, which the native
      * runtime runs without the old one.
      * Run by NativeRuntimeTest, with the native runtime off and on: the
      * output must be the same (expected values in the comments).
      * RPG notes: fixed format, D = declarations (S = standalone, 8 = 8
      * characters; DIM(3) = array of 3 elements; VARYING = the length
      * follows the value), C = code. EVAL = assignment, ARR(I) = element I
      * (from 1). "MOVEL X A" writes X from the left of A, "MOVE X A" so that
      * it ends at the right of A; the rest of A is kept, or blanked with
      * (P); a longer X is cut. %TRIMR = without trailing blanks, + joins
      * strings, DSPLY = displayed output (what the test checks), SETON LR =
      * end. The | marks where a value ends.
     D ARR             S              5    DIM(3)
     D A               S              8
     D B               S              3    INZ('XYZ')
     D V               S             10    VARYING
     D I               S              3  0
     D W               S             40
      * Elements cut and completed with blanks: [ABCDEHI   ]
     C                   EVAL      ARR(1) = 'ABCDEFG'
     C                   EVAL      ARR(2) = 'HI'
     C                   EVAL      W = '[' + ARR(1) + ARR(2) + ']'
     C     W             DSPLY
      * An element at an index in a variable, read into A: XYZ|
     C                   EVAL      I = 3
     C                   EVAL      ARR(I) = B
     C                   EVAL      A = ARR(I)
     C                   EVAL      W = %TRIMR(A) + '|'
     C     W             DSPLY
      * MOVEL keeps the rest: XYZDEFGH|, with (P): XYZ|
     C                   EVAL      A = 'ABCDEFGH'
     C                   MOVEL     B             A
     C                   EVAL      W = A + '|'
     C     W             DSPLY
     C                   MOVEL(P)  B             A
     C                   EVAL      W = %TRIMR(A) + '|'
     C     W             DSPLY
      * MOVE keeps the start: ABCDEXYZ|, with (P): |     XYZ|
     C                   EVAL      A = 'ABCDEFGH'
     C                   MOVE      B             A
     C                   EVAL      W = A + '|'
     C     W             DSPLY
     C                   MOVE(P)   B             A
     C                   EVAL      W = '|' + A + '|'
     C     W             DSPLY
      * A longer value is cut: MOVE keeps its end (R-THAN-8), MOVEL its
      * start (LONGER-T)
     C                   MOVE      'LONGER-THAN-8'A
     C     A             DSPLY
     C                   MOVEL     'LONGER-THAN-8'A
     C     A             DSPLY
      * Values ending with blanks, then a shorter EVAL that must blank the
      * rest of A: ABCDEFX|, then Q and 7 blanks; ABCDEF|, then Q and 7
      * blanks; with a MOVEL after a short EVAL: CD|
     C                   EVAL      A = 'ABCDEFGH'
     C                   MOVE      'X '          A
     C                   EVAL      W = %TRIMR(A) + '|'
     C     W             DSPLY
     C                   EVAL      A = 'Q'
     C                   EVAL      W = A + '|'
     C     W             DSPLY
     C                   EVAL      A = 'ABCDEFGH'
     C                   MOVE      '  '          A
     C                   EVAL      W = %TRIMR(A) + '|'
     C     W             DSPLY
     C                   EVAL      A = 'Q'
     C                   EVAL      W = A + '|'
     C     W             DSPLY
     C                   EVAL      A = 'AB'
     C                   MOVEL     'CD'          A
     C                   EVAL      W = %TRIMR(A) + '|'
     C     W             DSPLY
      * A varying value: MNCDEFGH
     C                   EVAL      V = 'MN'
     C                   EVAL      A = 'ABCDEFGH'
     C                   MOVEL     V             A
     C     A             DSPLY
      * CLEAR blanks the whole array: [     ]
     C                   CLEAR                   ARR
     C                   EVAL      W = '[' + ARR(1) + ']'
     C     W             DSPLY
     C                   SETON                                        LR
