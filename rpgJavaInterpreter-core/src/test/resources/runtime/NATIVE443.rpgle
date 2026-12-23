      * NATIVE443: %CHAR of %DEC of dates and of a timestamp, and %CHAR of
      * %SQRT, into strings. Run by NativeRuntimeTest.charOfDecOfDatesAndSqrt,
      * which expects the same output on both runtimes and no statement
      * left to the old one.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable: length, decimals; D = date, DATFMT its format, *JUL
      * year and day of the year; Z = timestamp; INZ = initial value);
      * C = code. EVAL = assignment; %DEC(D) = a date as a number, in its
      * format or in the one given; %SQRT = square root; %CHAR = a value
      * as text; + joins strings; DSPLY = the output the test asserts on;
      * SETON LR = end of program.
     DD1               S               D   INZ(D'2024-12-31')
     DDJ               S               D   DATFMT(*JUL) INZ(D'2024-02-01')
     DT0               S               Z   INZ(Z'2024-03-05-10.30.00.000000')
     DX                S              7  2 INZ(6.25)
     DR                S             60    VARYING
     DN                S              3  0
     C                   EVAL      N = 1
      * The date as a number: in its own format, then in *JUL
     C                   EVAL      R = %CHAR(%DEC(D1)) + ' '
     C                             + %CHAR(%DEC(DJ)) + ' '
     C                             + %CHAR(%DEC(D1:*JUL))
     C     R             DSPLY
      * The timestamp as a number
     C                   EVAL      R = %CHAR(%DEC(T0))
     C     R             DSPLY
      * Square roots: of an integer literal, of a perfect square, of X
     C                   EVAL      R = %CHAR(%SQRT(239874)) + ' '
     C                             + %CHAR(%SQRT(4)) + ' ' + %CHAR(%SQRT(X))
     C     R             DSPLY
     C                   SETON                                        LR
