      * NATIVE325: DIV, DIV(H) and MVR into numbers of up to 18 digits, which
      * the native runtime computes on Java longs, with the results checked
      * by hand: DIV without factor 1 (the target divided by factor 2), a
      * literal divisor, halves rounded away from zero, the limits of 3I 0
      * (-128 to 127) and 3U 0 (0 to 255). Run by
      * NativeRuntimeTest.divisionOnLongs, which expects the values in the
      * comments on both runtimes.
      * RPG notes: see NATIVE324 (fixed format, D = declarations, S/P/I/U =
      * zoned/packed/integer/unsigned, C = code, "A DIV B Q" = Q = A / B
      * truncated to the decimals of Q, DIV(H) rounded half up, MVR = the
      * remainder of the DIV before it, Z-ADD = assignment, %CHAR = a number
      * as text, DSPLY = output, SETON LR = end of program).
     DN5               S              5S 0
     DQ2               S              7P 2
     DR3               S              5S 3
     DI3               S              3I 0
     DU3               S              3U 0
     DA                S              7P 2
     DB                S              5S 0
     DL                S             80    VARYING
      * 11 / 2 = 5.5: 5 truncated, then 5 / 2 = 2; rounded: 6, 6 / 2 = 3.
      * Expected: 5 2 6 3
     C     11            DIV       2             N5
     C                   EVAL      L = %CHAR(N5)
     C                   DIV       2             N5
     C                   EVAL      L = L + ' ' + %CHAR(N5)
     C     11            DIV(H)    2             N5
     C                   EVAL      L = L + ' ' + %CHAR(N5)
     C                   DIV(H)    2             N5
     C                   EVAL      L = L + ' ' + %CHAR(N5)
     C     L             DSPLY
      * Halves away from zero: -11 / 2 = -5.50, -1 / 8 = -.125 gives -.13
      * rounded and -.12 truncated, 1 / 8 gives .13 rounded.
      * Expected: -5.50 -.13 -.12 .13
     C     -11           DIV(H)    2             Q2
     C                   EVAL      L = %CHAR(Q2)
     C     -1            DIV(H)    8             Q2
     C                   EVAL      L = L + ' ' + %CHAR(Q2)
     C     -1            DIV       8             Q2
     C                   EVAL      L = L + ' ' + %CHAR(Q2)
     C     1             DIV(H)    8             Q2
     C                   EVAL      L = L + ' ' + %CHAR(Q2)
     C     L             DSPLY
      * -10.00 / 3 = -3.33, remainder -10 + 3.33 * 3 = -.010; 10.00 / -3:
      * -3.33, remainder .010. Expected: -3.33 -.010 -3.33 .010
     C                   Z-ADD     -10           A
     C                   Z-ADD     3             B
     C     A             DIV       B             Q2
     C                   MVR                     R3
     C                   EVAL      L = %CHAR(Q2) + ' ' + %CHAR(R3)
     C                   Z-ADD     10            A
     C                   Z-ADD     -3            B
     C     A             DIV       B             Q2
     C                   MVR                     R3
     C                   EVAL      L = L + ' ' + %CHAR(Q2) + ' ' + %CHAR(R3)
     C     L             DSPLY
      * The limits of I3 (3I 0) and U3 (3U 0): 381 / 3 = 127, -384 / 3 =
      * -128, 765 / 3 = 255, 0 / -5 = 0. Expected: 127 -128 255 0
     C                   Z-ADD     3             B
     C     381           DIV       B             I3
     C                   EVAL      L = %CHAR(I3)
     C     -384          DIV       B             I3
     C                   EVAL      L = L + ' ' + %CHAR(I3)
     C     765           DIV       B             U3
     C                   EVAL      L = L + ' ' + %CHAR(U3)
     C                   Z-ADD     -5            B
     C     0             DIV       B             U3
     C                   EVAL      L = L + ' ' + %CHAR(U3)
     C     L             DSPLY
      * Divisor 1 and -1: 999 and -999. Expected: 999 -999
     C                   Z-ADD     1             B
     C     999           DIV       B             N5
     C                   EVAL      L = %CHAR(N5)
     C                   Z-ADD     -1            B
     C     999           DIV       B             N5
     C                   EVAL      L = L + ' ' + %CHAR(N5)
     C     L             DSPLY
     C                   SETON                                        LR
