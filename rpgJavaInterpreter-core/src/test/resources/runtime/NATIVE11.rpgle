      * DIV on numbers of more than 18 digits and %SCAN, which the native
      * runtime runs without the old one.
      * Run by NativeRuntimeTest, with the native runtime off and on: the
      * output must be the same (expected values in the comments).
      * RPG notes: fixed format, D = declarations (S = standalone, 19 6 = 19
      * digits of which 6 decimals; VARYING = the length follows the value),
      * C = code. "A DIV B R" puts A / B in R, (H) rounds half up; MVR right
      * after it puts the remainder in its result. %SCAN(x:s:start) = the
      * position of x in s from start (0 = not found). EVAL = assignment,
      * %CHAR = number as text, DSPLY = displayed output (what the test
      * checks), SETON LR = end.
     D N1              S             19  6
     D N2              S             19  6
     D N3              S             19  6
     D R               S             25  2
     D P               S              5  0
     D S               S             12    INZ('ABCABC  XY')
     D K               S              4    INZ('BC')
     D V               S             10    VARYING
     D W               S             40
      * 123456.85 / 34.678 = 3560.0914124...: cut to 6 decimals 3560.091412,
      * rounded the same (next digit 4); the remainder, 123456.85 minus
      * 3560.091412 * 34.678, is below 0.01: .00 in the 2 decimals of R
     C                   EVAL      N1 = 123456,85
     C                   EVAL      N2 = 34,678
     C     N1            DIV       N2            N3
     C                   MVR                     R
     C                   EVAL      W = %CHAR(N3)
     C     W             DSPLY
     C     N1            DIV(H)    N2            N3
     C                   EVAL      W = %CHAR(N3)
     C     W             DSPLY
     C                   EVAL      W = %CHAR(R)
     C     W             DSPLY
      * A quotient beyond a Java long: 9999999999999.99 / 0.001 =
      * 9999999999999990.00 in R (25 digits)
     C                   EVAL      N1 = 9999999999999,99
     C                   EVAL      N2 = 0,001
     C     N1            DIV       N2            R
     C                   EVAL      W = %CHAR(R)
     C     W             DSPLY
      * %SCAN of 'C' in ABCABC__XY__: 3, from position 4: 6, from 13 (past
      * the end): 0; of K ('BC' and two blanks, blanks included, found
      * before the blanks of S): 5; of %TRIM(K): 2; of 'Z': 0
     C                   EVAL      P = %SCAN('C':S)
     C     P             DSPLY
     C                   EVAL      P = %SCAN('C':S:4)
     C     P             DSPLY
     C                   EVAL      P = %SCAN('C':S:13)
     C     P             DSPLY
     C                   EVAL      P = %SCAN(K:S)
     C     P             DSPLY
     C                   EVAL      P = %SCAN(%TRIM(K):S)
     C     P             DSPLY
     C                   EVAL      P = %SCAN('Z':S)
     C     P             DSPLY
      * An empty varying value is found at the start: 1, from 5: 5
     C                   EVAL      V = ''
     C                   EVAL      P = %SCAN(V:S)
     C     P             DSPLY
     C                   EVAL      P = %SCAN(V:S:5)
     C     P             DSPLY
      * In a condition: XY is found, so FOUND
     C                   IF        %SCAN('XY':S) > 0
     C                   EVAL      W = 'FOUND'
     C                   ENDIF
     C     W             DSPLY
      * With %SUBST in the source (left to the old runtime): 2
     C                   EVAL      P = %SCAN('C':%SUBST(S:2:4))
     C     P             DSPLY
     C                   SETON                                        LR
