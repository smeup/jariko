      * %SQRT (square root), natively: computed as the old runtime computes
      * it, through a floating-point number, then assigned with the
      * decimals of the target cut. Roots that are exact at the decimals of
      * the operand (6.25 gives 2.5) and roots that are not (2 gives
      * 1.41421356...), of integers and decimals, in sums and comparisons.
      * Run by NativeRuntimeTest, with the native runtime off and on: the
      * output must be the same. RPG notes: fixed format, D = declarations
      * (numbers: digits and decimals; R: varying string), C = code. %SQRT =
      * square root; %CHAR = a value as text; + of strings joins them; EVAL
      * = assignment; IF = condition; DO = counted loop; DSPLY = displayed
      * output (what the test checks); SETON LR = end of program.
     DK                S              3  0
     DP                S              7  2
     DI                S              9  0
     DQ                S             11  6
     DX                S              9  0
     DB                S             18  0
     DR                S             80    VARYING
      * Twice, with K = 1 and K = 2
     C     1             DO        2             K
     C                   EVAL      P = %SQRT(6.25 * K * K)
     C                   EVAL      I = %SQRT(16 * K)
     C                   EVAL      Q = %SQRT(2 * K) + %SQRT(P)
     C                   EVAL      X = %SQRT(P * 100)
     C                   EVAL      B = %SQRT(999999999999999999) * K
     C                   EVAL      R = %CHAR(P) + ' ' + %CHAR(I) + ' ' +
     C                             %CHAR(Q) + ' ' + %CHAR(X) + ' ' +
     C                             %CHAR(B)
     C     R             DSPLY
     C                   IF        %SQRT(I) * %SQRT(I) = I
     C     'exact'       DSPLY
     C                   ELSE
     C     'not exact'   DSPLY
     C                   ENDIF
     C                   ENDDO
     C                   SETON                                        LR
