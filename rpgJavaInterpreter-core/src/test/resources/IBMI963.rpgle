      * ===========================================================
      * %DEC(value:digits:decimals) has the digits and decimals asked
      * for (jariko issue 963). Run by Ibmi963Test, which asserts on
      * the DSPLY lines; every expected line was taken from a real
      * IBM i (docs/ibmi-proof/DECDIGITS.rpgle in the workspace repo).
      *
      * RPG notes: fixed format; D = declarations, C = code; EVAL =
      * assignment; MONITOR/ON-ERROR/ENDMON = try/catch; DSPLY = the
      * output the test asserts on; SETON LR = end of program.
      *
      * Each case prints two lines: D01 is %CHAR of the %DEC itself
      * (its own type), D01n is the value assigned to a 15,5 field.
      * The %DECH cases (rounding) are not in this program: jariko
      * does not implement %DECH (D13-D16, D21-D23 in the proof).
      * ===========================================================
     DQ                S              5  2 INZ(2.50)
     DP                S              7  4 INZ(-12.3456)
     DX                S              7  0 INZ(12345)
     DY                S              7  3 INZ(12.345)
     DZ                S              7  2 INZ(100.5)
     DS1               S             12    INZ('3.14159')
     DS2               S             12    INZ('-3.14159')
     DS3               S             12    INZ('12345.6')
     DS4               S             12    INZ('3.14659')
     DN                S             15  5
     DMSG              S             60    VARYING

      * Truncation of a numeric expression: 3.08625 gives 3.08, -3.08
     C                   EVAL      MSG = 'D01 ' + %CHAR(%DEC(Q*1.2345:9:2))
     C     MSG           DSPLY
     C                   EVAL      N = %DEC(Q*1.2345:9:2)
     C                   EVAL      MSG = 'D01n ' + %CHAR(N)
     C     MSG           DSPLY
     C                   EVAL      MSG = 'D02 ' + %CHAR(%DEC(-Q*1.2345:9:2))
     C     MSG           DSPLY
     C                   EVAL      N = %DEC(-Q*1.2345:9:2)
     C                   EVAL      MSG = 'D02n ' + %CHAR(N)
     C     MSG           DSPLY
      * Truncation of a string: 3.14159 gives 3.14, -3.14
     C                   EVAL      MSG = 'D03 ' + %CHAR(%DEC(S1:9:2))
     C     MSG           DSPLY
     C                   EVAL      N = %DEC(S1:9:2)
     C                   EVAL      MSG = 'D03n ' + %CHAR(N)
     C     MSG           DSPLY
     C                   EVAL      MSG = 'D04 ' + %CHAR(%DEC(S2:9:2))
     C     MSG           DSPLY
     C                   EVAL      N = %DEC(S2:9:2)
     C                   EVAL      MSG = 'D04n ' + %CHAR(N)
     C     MSG           DSPLY
      * Missing decimals are zeros: 2.50 as 7,3 gives 2.500, 5 as 5,2 is 5.00
     C                   EVAL      MSG = 'D05 ' + %CHAR(%DEC(Q:7:3))
     C     MSG           DSPLY
     C                   EVAL      N = %DEC(Q:7:3)
     C                   EVAL      MSG = 'D05n ' + %CHAR(N)
     C     MSG           DSPLY
     C                   EVAL      MSG = 'D06 ' + %CHAR(%DEC(5:5:2))
     C     MSG           DSPLY
     C                   EVAL      N = %DEC(5:5:2)
     C                   EVAL      MSG = 'D06n ' + %CHAR(N)
     C     MSG           DSPLY
      * No decimals: truncated, never rounded (3.08625 gives 3, -3)
     C                   EVAL      MSG = 'D07 ' + %CHAR(%DEC(Q*1.2345:5:0))
     C     MSG           DSPLY
     C                   EVAL      N = %DEC(Q*1.2345:5:0)
     C                   EVAL      MSG = 'D07n ' + %CHAR(N)
     C     MSG           DSPLY
     C                   EVAL      MSG = 'D08 ' + %CHAR(%DEC(-Q*1.2345:5:0))
     C     MSG           DSPLY
     C                   EVAL      N = %DEC(-Q*1.2345:5:0)
     C                   EVAL      MSG = 'D08n ' + %CHAR(N)
     C     MSG           DSPLY
      * One decimal, and a negative value with 4 decimals
     C                   EVAL      MSG = 'D09 ' + %CHAR(%DEC(Q*1.2345:5:1))
     C     MSG           DSPLY
     C                   EVAL      N = %DEC(Q*1.2345:5:1)
     C                   EVAL      MSG = 'D09n ' + %CHAR(N)
     C     MSG           DSPLY
     C                   EVAL      MSG = 'D10 ' + %CHAR(%DEC(P:7:1))
     C     MSG           DSPLY
     C                   EVAL      N = %DEC(P:7:1)
     C                   EVAL      MSG = 'D10n ' + %CHAR(N)
     C     MSG           DSPLY
      * A value that just fits (12.345 in 4,2 is 12.34)
     C                   EVAL      MSG = 'D11 ' + %CHAR(%DEC(Y:4:2))
     C     MSG           DSPLY
     C                   EVAL      N = %DEC(Y:4:2)
     C                   EVAL      MSG = 'D11n ' + %CHAR(N)
     C     MSG           DSPLY
      * The result of %DEC has the type asked for: 3.08 * 1000 = 3080.00
     C                   EVAL      MSG = 'D12 ' + %CHAR(%DEC(Q*1.2345:9:2)*1000)
     C     MSG           DSPLY
     C                   EVAL      N = %DEC(Q*1.2345:9:2)*1000
     C                   EVAL      MSG = 'D12n ' + %CHAR(N)
     C     MSG           DSPLY
      * A string with 0 and 4 decimals, then -12.3456 as 5,2 gives -12.34
     C                   EVAL      MSG = 'D17 ' + %CHAR(%DEC(S1:9:0))
     C     MSG           DSPLY
     C                   EVAL      N = %DEC(S1:9:0)
     C                   EVAL      MSG = 'D17n ' + %CHAR(N)
     C     MSG           DSPLY
     C                   EVAL      MSG = 'D18 ' + %CHAR(%DEC(S1:9:4))
     C     MSG           DSPLY
     C                   EVAL      N = %DEC(S1:9:4)
     C                   EVAL      MSG = 'D18n ' + %CHAR(N)
     C     MSG           DSPLY
     C                   EVAL      MSG = 'D19 ' + %CHAR(%DEC(P:5:2))
     C     MSG           DSPLY
     C                   EVAL      N = %DEC(P:5:2)
     C                   EVAL      MSG = 'D19n ' + %CHAR(N)
     C     MSG           DSPLY
      * 2.5 * 2.2 = 5.5 truncated to 5, not rounded
     C                   EVAL      MSG = 'D20 ' + %CHAR(%DEC(Q*2.2:5:0))
     C     MSG           DSPLY
     C                   EVAL      N = %DEC(Q*2.2:5:0)
     C                   EVAL      MSG = 'D20n ' + %CHAR(N)
     C     MSG           DSPLY
      * A string truncated (3.14659 gives 3.14, not 3.15)
     C                   EVAL      MSG = 'D24 ' + %CHAR(%DEC(S4:9:2))
     C     MSG           DSPLY
     C                   EVAL      N = %DEC(S4:9:2)
     C                   EVAL      MSG = 'D24n ' + %CHAR(N)
     C     MSG           DSPLY
      * Values below 1 and zero: .00, -.50, 99.99 (fits), .00
     C                   EVAL      MSG = 'D25 ' + %CHAR(%DEC(0.001:2:2))
     C     MSG           DSPLY
     C                   EVAL      N = %DEC(0.001:2:2)
     C                   EVAL      MSG = 'D25n ' + %CHAR(N)
     C     MSG           DSPLY
     C                   EVAL      MSG = 'D26 ' + %CHAR(%DEC(-0.5:3:2))
     C     MSG           DSPLY
     C                   EVAL      N = %DEC(-0.5:3:2)
     C                   EVAL      MSG = 'D26n ' + %CHAR(N)
     C     MSG           DSPLY
     C                   EVAL      MSG = 'D27 ' + %CHAR(%DEC(99.999:4:2))
     C     MSG           DSPLY
     C                   EVAL      N = %DEC(99.999:4:2)
     C                   EVAL      MSG = 'D27n ' + %CHAR(N)
     C     MSG           DSPLY
     C                   EVAL      MSG = 'D28 ' + %CHAR(%DEC(0:2:2))
     C     MSG           DSPLY
     C                   EVAL      N = %DEC(0:2:2)
     C                   EVAL      MSG = 'D28n ' + %CHAR(N)
     C     MSG           DSPLY
      * The integer part does not fit in digits - decimals: status 00103,
      * caught by MONITOR (E01-E05, in the order: 12345 in 3,2; 12.345 in
      * 3,2; 100.5 in 4,2; the string 12345.6 in 5,2; 12345 in 3,0).
     C                   MONITOR
     C                   EVAL      N = %DEC(X:3:2)
     C                   EVAL      MSG = 'E01 ok ' + %CHAR(N)
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'E01 error'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      N = %DEC(Y:3:2)
     C                   EVAL      MSG = 'E02 ok ' + %CHAR(N)
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'E02 error'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      N = %DEC(Z:4:2)
     C                   EVAL      MSG = 'E03 ok ' + %CHAR(N)
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'E03 error'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      N = %DEC(S3:5:2)
     C                   EVAL      MSG = 'E04 ok ' + %CHAR(N)
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'E04 error'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      N = %DEC(X:3:0)
     C                   EVAL      MSG = 'E05 ok ' + %CHAR(N)
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'E05 error'
     C     MSG           DSPLY
     C                   ENDMON
     C                   SETON                                        LR
