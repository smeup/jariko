      * DIV, MVR, CLEAR, %REM and %DIV, which the native runtime runs
      * without the old one.
      * Run by NativeRuntimeTest, with the native runtime off and on: the
      * output must be the same (the expected values are in the comments).
      * RPG notes: fixed format, D = declarations (S = standalone, 7 2 =
      * 7 digits of which 2 decimals), C = code. "A DIV B Q" is Q = A / B
      * truncated to the decimals of Q (DIV(H) rounds half up), "DIV B Q"
      * divides Q itself; the MVR after it stores the remainder. CLEAR
      * sets a variable to zero. %REM and %DIV are the integer remainder
      * and quotient. DSPLY = displayed output (what the test checks;
      * negative numbers get a trailing minus), SETON LR = end.
     D Q               S              7  2
     D R               S              5  3
     D N               S              5  0
     D C1              S             20
      * 10 / 3 = 3.33, remainder 10 - 3.33 * 3 = .010
     C     10            DIV       3             Q
     C                   MVR                     R
     C     Q             DSPLY
     C     R             DSPLY
      * Rounded half up: -3.333... gives -3.33, 5.5 gives 6
     C     -10           DIV(H)    3             Q
     C     Q             DSPLY
     C     11            DIV(H)    2             N
     C     N             DSPLY
      * N divided by 4: 6 / 4 = 1, remainder 2 (in a variable with
      * decimals: 2.000)
     C                   DIV       4             N
     C                   MVR                     R
     C     N             DSPLY
     C     R             DSPLY
      * Integer remainder and quotient keep the sign of the dividend: -3
      * and -2
     C                   EVAL      N = %REM(-11:4)
     C     N             DSPLY
     C                   EVAL      N = %DIV(-11:4)
     C     N             DSPLY
     C                   IF        %REM(N:2) = 0
     C                   EVAL      N = N + 10
     C                   ENDIF
     C     N             DSPLY
      * CLEAR stores zero with the decimals of the variable: %CHAR (the
      * value as text) shows .00
     C                   CLEAR                   Q
     C                   EVAL      C1 = %CHAR(Q)
     C     C1            DSPLY
     C                   SETON                                        LR
