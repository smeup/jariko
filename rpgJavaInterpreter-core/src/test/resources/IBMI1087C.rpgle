      * IBMI1087C: %DEC with no decimals keeps a number of more than
      * 18 digits (jariko issue 1087).
      * Run by Ibmi1087Test.decWithNoDecimalsOfLongNumbers.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * field, P = packed number, VARYING = string of varying length);
      * C = code. Each case shows %DEC between [ ] with DSPLY and has
      * the expected result in its comment.
     D M               S             52
     D V               S             40    VARYING
     D R               S             35    VARYING
     D P20             S             20P 0
     D I               S             10I 0
     D I20             S             20I 0
     D U               S             10U 0
      * Q01 %DEC(V: 20: 0) [99999999999999999999]
     C                   EVAL      V = '99999999999999999999'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 20: 0))
     C                   ON-ERROR
     C                   EVAL      R = 'ERR'
     C                   ENDMON
     C                   EVAL      M = 'Q01 [' + R + ']'
     C     M             DSPLY
      * Q02 %DEC(V: 20: 0) [-12345678901234567890]
     C                   EVAL      V = '-12345678901234567890'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 20: 0))
     C                   ON-ERROR
     C                   EVAL      R = 'ERR'
     C                   ENDMON
     C                   EVAL      M = 'Q02 [' + R + ']'
     C     M             DSPLY
      * Q03 %DEC(V: 19: 0) [9223372036854775808]
     C                   EVAL      V = '9223372036854775808'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 19: 0))
     C                   ON-ERROR
     C                   EVAL      R = 'ERR'
     C                   ENDMON
     C                   EVAL      M = 'Q03 [' + R + ']'
     C     M             DSPLY
      * Q04 %DEC(P20: 20: 0) [99999999999999999999]
     C                   EVAL      P20 = 99999999999999999999
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(P20: 20: 0))
     C                   ON-ERROR
     C                   EVAL      R = 'ERR'
     C                   ENDMON
     C                   EVAL      M = 'Q04 [' + R + ']'
     C     M             DSPLY
      * Q05 %DEC(V: 25: 0) [12345678901234567890]
     C                   EVAL      V = '12345678901234567890.7'
     C                   MONITOR
     C                   EVAL      R = %CHAR(%DEC(V: 25: 0))
     C                   ON-ERROR
     C                   EVAL      R = 'ERR'
     C                   ENDMON
     C                   EVAL      M = 'Q05 [' + R + ']'
     C     M             DSPLY
     C                   SETON                                        LR
