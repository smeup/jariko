      * NATIVE431: SUBDUR (the difference of two dates or timestamps in
      * the unit after the colon: *D days, *M months, *Y years, *H hours)
      * of date literals (D'...', which the old runtime reads as text) and
      * into result fields the statement declares (length and decimals in
      * the C line). Run by NativeRuntimeTest.subdurOfLiteralsIntoDefined
      * Fields, which expects the same output on both runtimes and no
      * statement left to the old one.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable; Z = timestamp, D = date; INZ = initial value); C =
      * code. A SUBDUR B R:*D = R gets A - B in days; EVAL = assignment;
      * %TIMESTAMP = text to timestamp; + joins strings;
      * %CHAR = a value as text; DSPLY = the output the test asserts on;
      * SETON LR = end of program.
     DRES              S             10  0
     DDT               S               D   INZ(D'2024-03-01')
     DTS               S               Z
     DOUT              S             60    VARYING
      * Expected: see NativeRuntimeTest (the old runtime's output)
     C     D'2010-02-01' SUBDUR    D'1900-01-01' RES:*D
     C                   EVAL      OUT = %CHAR(RES)
     C     DT            SUBDUR    D'2024-01-31' DAYS:*D           5 0
     C                   EVAL      OUT = OUT + ' ' + %CHAR(DAYS)
     C     D'2024-01-01' SUBDUR    DT            MON:*M            3 0
     C                   EVAL      OUT = OUT + ' ' + %CHAR(MON)
     C                   EVAL      TS = %TIMESTAMP('2024-03-01-16.30.00.000000')
     C     TS            SUBDUR    DT            HRS:*H           20 0
     C                   EVAL      OUT = OUT + ' ' + %CHAR(HRS)
     C     OUT           DSPLY
     C     TS            SUBDUR    D'2023-02-01' YRS:*Y            2 0
     C     D'2024-01-01' SUBDUR    D'1921-01-01' MIN:*D            7 0
     C                   EVAL      OUT = %CHAR(YRS) + ' ' + %CHAR(MIN)
     C     OUT           DSPLY
     C                   SETON                                        LR
