      * %DEC of a string with no decimals, and MOVE and MOVEL between
      * integer variables (no decimals), as RandNext of
      * performance/PERFPROC01 uses them. Run by NativeRuntimeTest, with
      * the native runtime off and on: the output must be the same
      * (expected values in the comments). RPG notes: fixed format, D =
      * declarations (n 0 = number of n digits, no decimals), C = code.
      * EVAL = assignment, %DEC(string : digits : decimals) = the number
      * in a string, %SUBST(string : start : length) = part of a string.
      * MOVE copies the digits of the source over the rightmost digits
      * of the target, MOVEL over the leftmost ones; Z-ADD = assignment,
      * MULT = multiplication (a field declared in the statement, after
      * the result, has the digits given there). DSPLY = displayed output
      * (what the test checks), SETON LR = end.
     D S               S             26    INZ('2024-01-15-10.20.30.123456')
     D SEC             S              2S 0
     D MSEC            S              6S 0
     D W               S             60
      * The seconds and microseconds of the timestamp: '30 123456'
     C                   EVAL      SEC = %DEC(%SUBST(S : 18 : 2) : 2 : 0)
     C                   EVAL      MSEC = %DEC(%SUBST(S : 21 : 6) : 6 : 0)
     C                   EVAL      W = %CHAR(SEC) + ' ' + %CHAR(MSEC)
     C     W             DSPLY
      * The digits of RandNext: CLOCK 102030150124 becomes 150124102030
      * (its halves swapped), NNN020 = 30 and the products 30 times it
      * do not fit 12 digits; MOVE keeps the rightmost ones:
      * '150124102030 102030 150124 30'
     C                   Z-ADD     102030150124  CLOCK            12 0
     C                   MOVEL     CLOCK         NNN060            6 0
     C                   MOVE      CLOCK         MMM060            6 0
     C                   MOVEL     MMM060        CLOCK
     C                   MOVE      NNN060        CLOCK
     C                   MOVE      CLOCK         NNN020            2 0
     C                   EVAL      W = %CHAR(CLOCK) + ' ' + %CHAR(NNN060) +
     C                                 ' ' + %CHAR(MMM060) + ' ' +
     C                                 %CHAR(NNN020)
     C     W             DSPLY
      * Shorter sources: MOVE 42 into 000987 gives 000942, MOVEL 42
      * into 000987 gives 420987; longer: MOVE 123456 into 3 digits
      * gives 456, MOVEL gives 123: '942 420987 456 123'
     C                   Z-ADD     42            TWO               2 0
     C                   Z-ADD     987           SIX1              6 0
     C                   Z-ADD     987           SIX2              6 0
     C                   MOVE      TWO           SIX1
     C                   MOVEL     TWO           SIX2
     C                   Z-ADD     123456        SIX3              6 0
     C                   MOVE      SIX3          THREE1            3 0
     C                   MOVEL     SIX3          THREE2            3 0
     C                   EVAL      W = %CHAR(SIX1) + ' ' + %CHAR(SIX2) + ' ' +
     C                                 %CHAR(THREE1) + ' ' + %CHAR(THREE2)
     C     W             DSPLY
      * A source written by MULT with a decimal factor: 4 * 2.5 = 10,
      * moved left into 000987: '100987'
     C                   Z-ADD     4             PROD              2 0
     C                   MULT      2.5           PROD
     C                   Z-ADD     987           SIX4              6 0
     C                   MOVEL     PROD          SIX4
     C                   EVAL      W = %CHAR(SIX4)
     C     W             DSPLY
     C                   SETON                                        LR
