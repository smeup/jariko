      * Decimal arithmetic, which the native runtime runs on scaled longs,
      * falling back to BigDecimal when a long overflows.
      * Run by NativeRuntimeTest, with the native runtime off and on: the
      * output must be the same (the expected values are in the comments).
      * RPG notes: fixed format, D = declarations (S = standalone, 9 2 =
      * 9 digits of which 2 decimals), C = code. EVAL truncates the result
      * to the decimals of the target, EVAL(H) rounds a division half up.
      * "A MULT B R" is R = A * B, losing the digits that do not fit R;
      * MULT(H) rounds. ADD/SUB add to/subtract from the result. IF ... /
      * ENDIF is a condition, DSPLY = displayed output (what the test
      * checks; negative numbers get a trailing minus), SETON LR = end.
     D D1              S              9  2
     D D2              S              9  2
     D D3              S              7  3
     D N               S              5  0
     D Q               S              9  4
     D B1              S             15  5
     D R               S             18  2
     D C1              S             20
      * D1 = 10.75, D2 = 32.25
     C                   EVAL      D1 = 10.75
     C                   EVAL      D2 = D1 * 3
     C     D1            DSPLY
     C     D2            DSPLY
      * 10.75 / 6 = 1.791666...: 1.791 truncated, 1.792 with (H)
     C                   EVAL      D3 = D1 / 6
     C     D3            DSPLY
     C                   EVAL(H)   D3 = D1 / 6
     C     D3            DSPLY
      * N = 11.65 truncated to 11, then -10.75 truncated to -10
     C                   EVAL      N = D1 + 0.9
     C     N             DSPLY
     C                   EVAL      N = -D1
     C     N             DSPLY
      * Increments: D1 = 11.75, then 13.75
     C                   EVAL      D1 = D1 + 1
     C                   EVAL      D1 += 2
     C     D1            DSPLY
      * Q = 1.792 * 2.5 = 4.48
     C                   EVAL      Q = D3 * 2.5
     C     Q             DSPLY
      * 13.75 > 13.7 and -10 < 0: N becomes 1
     C                   IF        D1 > 13.7 AND N < 0
     C                   Z-ADD     1             N
     C                   ENDIF
     C     N             DSPLY
      * 13.75 * 1.15 = 15.8125 rounded: 15.813
     C     D1            MULT(H)   1.15          D3
     C     D3            DSPLY
      * 999 * 99.5 = 99400.5: D3 keeps 4 integer digits, 9400.5
     C     999           MULT      99.5          D3
     C     D3            DSPLY
      * 9400.5 + 0.125 - 0.5 = 9400.125
     C                   ADD       0.125         D3
     C                   SUB       0.5           D3
     C     D3            DSPLY
      * Products too large for a long, computed on BigDecimal:
      * 9999999999.12345 * 100000 = 999999999912345, and 1
     C                   EVAL      B1 = 9999999999.12345
     C                   EVAL      R = B1 * 100000
     C     R             DSPLY
     C                   EVAL      R = B1 * B1 - B1 * B1 + 1
     C     R             DSPLY
      * An integer stored in a decimal variable gets its decimals: %CHAR
      * (the value as text) shows 5.00
     C                   EVAL      D1 = 5
     C                   EVAL      C1 = %CHAR(D1)
     C     C1            DSPLY
     C                   SETON                                        LR
