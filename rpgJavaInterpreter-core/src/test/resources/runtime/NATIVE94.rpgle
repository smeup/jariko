      * %DIFF and %TIMESTAMP, natively: timestamps assigned with %TIMESTAMP
      * (from a literal, from a string variable, and the current time) and the
      * difference of timestamps in each unit. Dates are left out: %DIFF of two
      * dates fails in the old runtime (issue #891). Timestamps are held by the
      * old runtime: the native one reads and assigns them through it. Run by
      * NativeRuntimeTest, with the native runtime off and on: the output must
      * be the same. RPG notes: fixed format, D = declarations (Z: timestamp; S:
      * fixed-length string; N, K, DAY: numbers; R: varying string), C = code.
      * %TIMESTAMP = a timestamp (of a string, or the current one); %DIFF(A : B
      * : unit) = A - B in the unit (*DAYS, *HOURS...); %CHAR = a value as text;
      * + of strings joins them; EVAL = assignment; DO = counted loop; DSPLY =
      * displayed output (what the test checks); SETON LR = end of program.
     DT1               S               Z   INZ(Z'2024-01-02-03.04.05.000000')
     DT2               S               Z
     DSTART            S               Z
     DS                S             26    INZ('2024-03-05-10.20.30.500000')
     DN                S             15  0
     DK                S              9  0
     DDAY              S              1  0
     DR                S             80    VARYING
      * T2 from a literal: 1 day, 1 hour, 1 minute and 1 second after T1
     C                   EVAL      T2 = %TIMESTAMP('2024-01-03-04.05.06.000000')
     C                   EVAL      N = %DIFF(T2 : T1 : *DAYS)
     C                   EVAL      R = %CHAR(N)
     C                   EVAL      N = %DIFF(T2 : T1 : *HOURS)
     C                   EVAL      R = R + ' ' + %CHAR(N)
     C                   EVAL      N = %DIFF(T2 : T1 : *MINUTES)
     C                   EVAL      R = R + ' ' + %CHAR(N)
     C                   EVAL      N = %DIFF(T2 : T1 : *SECONDS)
     C                   EVAL      R = R + ' ' + %CHAR(N)
     C                   EVAL      N = %DIFF(T2 : T1 : *MSECONDS)
     C                   EVAL      R = R + ' ' + %CHAR(N)
     C     R             DSPLY
      * T2 from the string S, changed at each pass: one day later each time
     C     1             DO        3             K
     C                   EVAL      DAY = 4 + K
     C                   EVAL      S = '2024-03-0' + %CHAR(DAY) +
     C                             '-10.20.30.500000'
     C                   EVAL      T2 = %TIMESTAMP(S)
     C                   EVAL      N = %DIFF(T2 : T1 : *DAYS)
     C                   EVAL      R = %CHAR(T2) + ' ' + %CHAR(N)
     C     R             DSPLY
     C                   ENDDO
      * The current time: 0 years since START
     C                   EVAL      START = %TIMESTAMP()
     C                   EVAL      N = %DIFF(%TIMESTAMP() : START : *YEARS)
     C                   EVAL      R = %CHAR(N)
     C     R             DSPLY
     C                   SETON                                        LR
