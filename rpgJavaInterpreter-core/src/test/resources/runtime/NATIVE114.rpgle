      * NATIVE114: %DEC of dates and timestamps on the native runtime. Run
      * by NativeRuntimeTest.decOfDatesAndTimestamps, which expects on both
      * runtimes: 20241231, 24366, 20241231, 20240315102030123456, AFTER;
      * it also checks that no statement goes to the old runtime.
      *
      * RPG notes: fixed format; D = declarations (S = standalone variable;
      * D = date, Z = timestamp, INZ = initial value, D'...' and Z'...' are
      * date and timestamp literals; 8 0 = number of 8 digits, 0 decimals);
      * C = code. %DEC(date) = the date as a number yyyymmdd; with *JUL its
      * Julian form yyddd (day of the year); %DEC(timestamp) = the number
      * yyyymmddhhmmssuuuuuu, 20 digits, more than a Java long holds. EVAL =
      * assignment; IF/ENDIF = condition; DSPLY = the output the test asserts
      * on; SETON LR = end of program.
     DD1               S               D   INZ(D'2024-12-31')
     DTS               S               Z   INZ(Z'2024-03-15-10.20.30.123456')
     DN8               S              8  0
     DN5               S              5  0
     DN20              S             20  0
     DW                S             10
      * %DEC of a date, plain, *JUL and *ISO.
     C                   EVAL      N8 = %DEC(D1)
     C     N8            DSPLY
     C                   EVAL      N5 = %DEC(D1:*JUL)
     C     N5            DSPLY
     C                   EVAL      N8 = %DEC(D1:*ISO)
     C     N8            DSPLY
      * %DEC of a timestamp, into a number of 20 digits.
     C                   EVAL      N20 = %DEC(TS)
     C     N20           DSPLY
      * %DEC of a date in a condition.
     C                   EVAL      W = 'BEFORE'
     C                   IF        %DEC(D1) > 20240000
     C                   EVAL      W = 'AFTER'
     C                   ENDIF
     C     W             DSPLY
     C                   SETON                                        LR
