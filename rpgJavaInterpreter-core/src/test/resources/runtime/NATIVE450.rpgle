      * NATIVE450: decimal literals with more than 18 digits (beyond a
      * Java long) assigned to numbers, with and without (H), and an
      * integer literal that does not fit its 20-digit integer target.
      * Run by NativeRuntimeTest.literalsBeyondEighteenDigits, which
      * expects the same output on both runtimes and no statement left
      * to the old one.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable: length, decimals; I = binary integer, 20 = 8 bytes;
      * VARYING = string of varying length); C = code. EVAL = assignment;
      * EVAL(H) = rounded to the decimals of the target; MONITOR /
      * ON-ERROR / ENDMON = try / catch (00103 = the value does not fit);
      * %CHAR = a value as text; + joins strings; DSPLY = the output the
      * test asserts on; SETON LR = end of program.
     DX9               S             25  9
     DB                S             30  0
     DN2               S             21  2
     DI20              S             20I 0
     DR                S             60    VARYING
      * Expected: 1234567890123456.123456789
     C                   EVAL      X9 = 1234567890123456.123456789
     C                   EVAL      R = %CHAR(X9)
     C     R             DSPLY
      * Expected: 1234567890123456789012345
     C                   EVAL      B = 1234567890123456789012345
     C                   EVAL      R = %CHAR(B)
     C     R             DSPLY
      * Truncated, then rounded. Expected: 1234567890123456789.12 and
      * 1234567890123456789.13
     C                   EVAL      N2 = 1234567890123456789.125
     C                   EVAL      R = %CHAR(N2)
     C                   EVAL(H)   N2 = 1234567890123456789.125
     C                   EVAL      R = R + ' ' + %CHAR(N2)
     C     R             DSPLY
      * Beyond the largest 8-byte integer. Expected: err
     C                   MONITOR
     C                   EVAL      I20 = 9223372036854775808
     C                   EVAL      R = 'ok ' + %CHAR(I20)
     C                   ON-ERROR  00103
     C                   EVAL      R = 'err'
     C                   ENDMON
     C     R             DSPLY
     C                   SETON                                        LR
