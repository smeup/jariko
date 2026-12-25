      * EVALR, TESTN, DIV with MVR, BITON and BITOFF, natively. Run by
      * NativeRuntimeTest, with the native runtime off and on: the output
      * must be the same (expected values in the comments). RPG notes:
      * fixed format, D = declarations (VARYING = only its current
      * characters), C = code. EVALR X = V: V right-adjusted in X. TESTN X
      * sets indicator 31 (columns 71-72) when X is a number, 33 (75-76)
      * when it is blank, 32 (73-74) when it starts with a blank; a number
      * in columns 10-11 runs a line only while that indicator is on. A DIV
      * B Q, then MVR M = quotient Q and remainder M. BITON/BITOFF set bits
      * (jariko does not run them). SETOFF = indicators off, EXSR/BEGSR =
      * subroutine, EVAL = assignment, + of strings joins them, %CHAR =
      * number as text, DSPLY = displayed output (what the test checks),
      * SETON LR = end of program.
     DX                S              6
     DF                S              5
     DV                S              8    VARYING
     DQ                S              5  0
     DM                S              5  0
     DB                S              1
     DW                S              1
     DR                S             40    VARYING
      * EVALR: AB in 6 is [    AB]; ABCDEFGH keeps its last 6: [CDEFGH]
     C                   EVALR     X = 'AB'
     C                   EVAL      R = '[' + X + ']'
     C     R             DSPLY
     C                   EVALR     X = 'ABCDEFGH'
     C                   EVAL      R = '[' + X + ']'
     C     R             DSPLY
      * TESTN, the indicator set for: 123 (varying) N, -1.5 N, 1. none,
      * blanks B, ' 12' L, A1 none, 123 in a 5-character variable none
      * (its trailing blanks): N N - B L - -
     C                   EVAL      R = ''
     C                   EVAL      V = '123'
     C                   EXSR      TEST
     C                   EVAL      V = '-1.5'
     C                   EXSR      TEST
     C                   EVAL      V = '1.'
     C                   EXSR      TEST
     C                   EVAL      V = '   '
     C                   EXSR      TEST
     C                   EVAL      V = ' 12'
     C                   EXSR      TEST
     C                   EVAL      V = 'A1'
     C                   EXSR      TEST
     C                   SETOFF                                       313233
     C                   EVAL      F = '123'
     C                   TESTN                   F                    313233
     C                   EXSR      SHOW
     C     R             DSPLY
      * 17 DIV 5: 3, remainder 2; BITON and BITOFF change nothing: 3 2 .
     C                   EVAL      B = '.'
     C     17            DIV       5             Q
     C                   MVR                     M
     C                   BITON     '1'           B
     C                   BITOFF    '1'           B
     C                   EVAL      R = %CHAR(Q) + ' ' + %CHAR(M) + ' ' + B
     C     R             DSPLY
     C                   SETON                                        LR
      * TESTN of V, then SHOW
     C     TEST          BEGSR
     C                   SETOFF                                       313233
     C                   TESTN                   V                    313233
     C                   EXSR      SHOW
     C                   ENDSR
      * Adds to R the indicator set: N (31), L (32), B (33) or -
     C     SHOW          BEGSR
     C                   EVAL      W = '-'
     C   31              EVAL      W = 'N'
     C   32              EVAL      W = 'L'
     C   33              EVAL      W = 'B'
     C                   EVAL      R = R + W
     C                   ENDSR
