      * NATIVE439: EVAL of a date into a date of another format, of a
      * timestamp into a timestamp, %CHAR of dates, and EVAL into a string
      * that a MOVE declares (its length in the C line). Run by
      * NativeRuntimeTest.datesAndDefinedStrings, which expects the same
      * output on both runtimes and no statement left to the old one.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable: length, decimals; D = date, DATFMT its format, *JUL
      * year and day of the year; Z = timestamp; INZ = initial value);
      * C = code. EVAL = assignment; MOVE X R n = R, of length n, gets X;
      * %CHAR = a value as text; + joins strings; *ON = the indicator
      * value on, '1'; DSPLY = the output the test asserts on; SETON LR =
      * end of program.
     DD1               S               D   INZ(D'2024-12-31')
     DDJ               S               D   DATFMT(*JUL)
     DT0               S               Z   INZ(Z'2024-03-05-10.30.00.000000')
     DTS               S               Z
     DR                S             60    VARYING
     DN                S              3  0
     C                   EVAL      N = 1
      * The date in the *JUL format of DJ: 24/366 2024-12-31
     C                   EVAL      DJ = D1
     C                   EVAL      R = %CHAR(DJ) + ' ' + %CHAR(D1)
     C     R             DSPLY
      * 2024-03-05-10.30.00.000000
     C                   EVAL      TS = T0
     C                   EVAL      R = %CHAR(TS)
     C     R             DSPLY
      * B1, declared by the MOVE: 'y', then *ON: y1
     C                   MOVE      'x'           B1                1
     C                   EVAL      B1 = 'y'
     C                   EVAL      R = B1
     C                   EVAL      B1 = *ON
     C                   EVAL      R = R + B1
     C     R             DSPLY
     C                   SETON                                        LR
