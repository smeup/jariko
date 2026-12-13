      * Numbers of more than 18 digits, whose value may not fit a Java long:
      * the native runtime keeps them in a long while they fit, as a
      * BigDecimal otherwise.
      * Run by NativeRuntimeTest, with the native runtime off and on: the
      * output must be the same (expected values in the comments).
      * RPG notes: fixed format, D = declarations (S = standalone, 19 6 = 19
      * digits of which 6 decimals), C = code, EVAL = assignment (the comma
      * is the decimal separator in literals), %CHAR = number as text,
      * %EDITC(n:'J') = number edited with separators. Z-ADD = assignment,
      * DO n / ENDDO = loop, IF / ENDIF = condition, DSPLY = displayed output
      * (what the test checks), SETON LR = end.
     D N1              S             19  6
     D N2              S             19  6
     D N3              S             25  2
     D S               S             40
      * Small values in big variables: 123456.85 times 34.678 is
      * 4281236.6443, cut to the 2 decimals of N3: 4281236.64
     C                   EVAL      N1 = 123456,85
     C                   EVAL      N2 = 34,678
     C                   EVAL      N3 = N1 * N2
     C                   EVAL      S = %CHAR(N3)
     C     S             DSPLY
      * A value beyond a long: 9999999999999000000.00
     C                   EVAL      N3 = 99999999999,99 * 100000000
     C                   EVAL      S = %CHAR(N3)
     C     S             DSPLY
      * Compared with a small one: N3 is greater, so GT
     C     N3            IFGT      N1
     C                   EVAL      S = 'GT'
     C                   ENDIF
     C     S             DSPLY
      * Grown in a loop by N1, three times: 9999999999999370370.55
     C                   DO        3
     C                   EVAL      N3 = N3 + N1
     C                   ENDDO
     C                   EVAL      S = %CHAR(N3)
     C     S             DSPLY
      * Read by a statement of the old runtime (DSPLY of N3 itself), then
      * changed by one (Z-ADD) and read again natively: 7.000000
     C     N3            DSPLY
     C                   Z-ADD     7             N1
     C                   EVAL      S = %CHAR(N1)
     C     S             DSPLY
      * Back to a value that fits a long, edited with %EDITC: 1,234.50
      * after 25 blanks (right-aligned in the length of N3)
     C                   EVAL      N3 = N3 - N3 + 1234,5
     C                   EVAL      S = %EDITC(N3:'J')
     C     S             DSPLY
     C                   SETON                                        LR
