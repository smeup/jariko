      * jariko #1105, #1133: %INT and %INTH of decimal, integer and
      * character values. %INT cuts the decimals, %INTH rounds half away
      * from zero; a value that no 20I 0 field holds is status 103
      * Every line run on IBM i (V7R5, CCSID 280). No float: jariko has no F
      * Run by: evaluation/Ibmi1105Test
      * RPG notes: fixed format; D lines declare, C lines are code. MONITOR
      * ... ON-ERROR ... ENDMON catches an error (ON-ERROR 103: only that
      * status). DSPLY is the output the test asserts on, SETON LR ends the
      * program. Each case prints its id and the result, or ERR: ids ending
      * in a are %INT, those in b %INTH.
     D MSG             S             52    VARYING
     D R               S             20I 0
     D P               S              7P 3
     D Z               S              7S 3
     D BIG             S             21P 2
     D HUGE            S             25P 0
     D I3              S              3I 0
     D I10             S             10I 0
     D I20             S             20I 0
     D U5              S              5U 0
     D U20             S             20U 0
     D B4              S              4B 0
     D P5              S              5P 0
     D ARR             S             10I 0 DIM(3)
     D CH              S             10
      * Packed decimals, halves both sides of zero
      * -3.5 gives -3 and -4, -0.5 gives 0 and -1, -0.499 gives 0 and 0.
     C                   MONITOR
     C                   EVAL      P = -3.5
     C                   EVAL      R = %INT(P)
     C                   EVAL      MSG = 'PAa [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'PAa ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      P = -3.5
     C                   EVAL      R = %INTH(P)
     C                   EVAL      MSG = 'PAb [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'PAb ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      P = 3.5
     C                   EVAL      R = %INT(P)
     C                   EVAL      MSG = 'PBa [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'PBa ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      P = 3.5
     C                   EVAL      R = %INTH(P)
     C                   EVAL      MSG = 'PBb [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'PBb ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      P = -3.4
     C                   EVAL      R = %INT(P)
     C                   EVAL      MSG = 'PCa [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'PCa ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      P = -3.4
     C                   EVAL      R = %INTH(P)
     C                   EVAL      MSG = 'PCb [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'PCb ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      P = -3.6
     C                   EVAL      R = %INT(P)
     C                   EVAL      MSG = 'PDa [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'PDa ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      P = -3.6
     C                   EVAL      R = %INTH(P)
     C                   EVAL      MSG = 'PDb [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'PDb ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      P = -0.5
     C                   EVAL      R = %INT(P)
     C                   EVAL      MSG = 'PEa [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'PEa ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      P = -0.5
     C                   EVAL      R = %INTH(P)
     C                   EVAL      MSG = 'PEb [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'PEb ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      P = 0.5
     C                   EVAL      R = %INT(P)
     C                   EVAL      MSG = 'PFa [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'PFa ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      P = 0.5
     C                   EVAL      R = %INTH(P)
     C                   EVAL      MSG = 'PFb [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'PFb ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      P = -2.5
     C                   EVAL      R = %INT(P)
     C                   EVAL      MSG = 'PGa [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'PGa ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      P = -2.5
     C                   EVAL      R = %INTH(P)
     C                   EVAL      MSG = 'PGb [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'PGb ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      P = -0.499
     C                   EVAL      R = %INT(P)
     C                   EVAL      MSG = 'PHa [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'PHa ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      P = -0.499
     C                   EVAL      R = %INTH(P)
     C                   EVAL      MSG = 'PHb [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'PHb ERR'
     C     MSG           DSPLY
     C                   ENDMON
      * Zoned field, literals and expressions
      * The same rule: -3.5 is -3 and -4, 3.5 is 3 and 4.
     C                   MONITOR
     C                   EVAL      Z = -3.5
     C                   EVAL      R = %INT(Z)
     C                   EVAL      MSG = 'ZAa [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'ZAa ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      Z = -3.5
     C                   EVAL      R = %INTH(Z)
     C                   EVAL      MSG = 'ZAb [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'ZAb ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      R = %INT(-3.5)
     C                   EVAL      MSG = 'LAa [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'LAa ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      R = %INTH(-3.5)
     C                   EVAL      MSG = 'LAb [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'LAb ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      R = %INT(3.5)
     C                   EVAL      MSG = 'LBa [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'LBa ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      R = %INTH(3.5)
     C                   EVAL      MSG = 'LBb [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'LBb ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      P = -7
     C                   EVAL      R = %INT(P / 2)
     C                   EVAL      MSG = 'XAa [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'XAa ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      P = -7
     C                   EVAL      R = %INTH(P / 2)
     C                   EVAL      MSG = 'XAb [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'XAb ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      P = 3.5
     C                   EVAL      R = %INT(-P)
     C                   EVAL      MSG = 'XBa [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'XBa ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      P = 3.5
     C                   EVAL      R = %INTH(-P)
     C                   EVAL      MSG = 'XBb [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'XBb ERR'
     C     MSG           DSPLY
     C                   ENDMON
      * More digits than a floating point number holds
      * Every digit is kept: ...567.49 stays ...567 with %INTH too.
     C                   MONITOR
     C                   EVAL      BIG = -12345678901234567.50
     C                   EVAL      R = %INT(BIG)
     C                   EVAL      MSG = 'BAa [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'BAa ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      BIG = -12345678901234567.50
     C                   EVAL      R = %INTH(BIG)
     C                   EVAL      MSG = 'BAb [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'BAb ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      BIG = 12345678901234567.49
     C                   EVAL      R = %INT(BIG)
     C                   EVAL      MSG = 'BBa [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'BBa ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      BIG = 12345678901234567.49
     C                   EVAL      R = %INTH(BIG)
     C                   EVAL      MSG = 'BBb [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'BBb ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      BIG = -9007199254740993.00
     C                   EVAL      R = %INT(BIG)
     C                   EVAL      MSG = 'BCa [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'BCa ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      BIG = -9007199254740993.00
     C                   EVAL      R = %INTH(BIG)
     C                   EVAL      MSG = 'BCb [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'BCb ERR'
     C     MSG           DSPLY
     C                   ENDMON
      * Too large for an integer: ERR
      * Both functions raise status 103.
     C                   MONITOR
     C                   EVAL      HUGE = 99999999999999999999
     C                   EVAL      R = %INT(HUGE)
     C                   EVAL      MSG = 'OAa [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR  103
     C                   EVAL      MSG = 'OAa ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      HUGE = 99999999999999999999
     C                   EVAL      R = %INTH(HUGE)
     C                   EVAL      MSG = 'OAb [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR  103
     C                   EVAL      MSG = 'OAb ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      HUGE = -99999999999999999999
     C                   EVAL      R = %INT(HUGE)
     C                   EVAL      MSG = 'OBa [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR  103
     C                   EVAL      MSG = 'OBa ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      HUGE = -99999999999999999999
     C                   EVAL      R = %INTH(HUGE)
     C                   EVAL      MSG = 'OBb [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR  103
     C                   EVAL      MSG = 'OBb ERR'
     C     MSG           DSPLY
     C                   ENDMON
      * Integer values are returned as they are; 20U maximum: ERR
      * The 20U maximum does not fit in 20I: status 103.
     C                   MONITOR
     C                   EVAL      I3 = -7
     C                   EVAL      R = %INT(I3)
     C                   EVAL      MSG = 'IAa [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'IAa ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      I3 = -7
     C                   EVAL      R = %INTH(I3)
     C                   EVAL      MSG = 'IAb [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'IAb ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      I10 = 7
     C                   EVAL      R = %INT(I10)
     C                   EVAL      MSG = 'IBa [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'IBa ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      I10 = 7
     C                   EVAL      R = %INTH(I10)
     C                   EVAL      MSG = 'IBb [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'IBb ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      I20 = -9000000000000000000
     C                   EVAL      R = %INT(I20)
     C                   EVAL      MSG = 'ICa [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'ICa ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      I20 = -9000000000000000000
     C                   EVAL      R = %INTH(I20)
     C                   EVAL      MSG = 'ICb [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'ICb ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      U5 = 65535
     C                   EVAL      R = %INT(U5)
     C                   EVAL      MSG = 'IDa [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'IDa ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      U5 = 65535
     C                   EVAL      R = %INTH(U5)
     C                   EVAL      MSG = 'IDb [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'IDb ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      U20 = 18446744073709551615
     C                   EVAL      R = %INT(U20)
     C                   EVAL      MSG = 'IEa [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR  103
     C                   EVAL      MSG = 'IEa ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      U20 = 18446744073709551615
     C                   EVAL      R = %INTH(U20)
     C                   EVAL      MSG = 'IEb [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR  103
     C                   EVAL      MSG = 'IEb ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      B4 = -12
     C                   EVAL      R = %INT(B4)
     C                   EVAL      MSG = 'IFa [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'IFa ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      B4 = -12
     C                   EVAL      R = %INTH(B4)
     C                   EVAL      MSG = 'IFb [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'IFb ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      P5 = -12
     C                   EVAL      R = %INT(P5)
     C                   EVAL      MSG = 'IGa [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'IGa ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      P5 = -12
     C                   EVAL      R = %INTH(P5)
     C                   EVAL      MSG = 'IGb [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'IGb ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      I10 = 7
     C                   EVAL      R = %INT(I10 + 1)
     C                   EVAL      MSG = 'IHa [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'IHa ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      I10 = 7
     C                   EVAL      R = %INTH(I10 + 1)
     C                   EVAL      MSG = 'IHb [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'IHb ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      ARR(2) = -5
     C                   EVAL      R = %INT(ARR(2))
     C                   EVAL      MSG = 'IIa [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'IIa ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      ARR(2) = -5
     C                   EVAL      R = %INTH(ARR(2))
     C                   EVAL      MSG = 'IIb [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'IIb ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      R = %INT(%LEN(CH))
     C                   EVAL      MSG = 'IJa [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'IJa ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      R = %INTH(%LEN(CH))
     C                   EVAL      MSG = 'IJb [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'IJb ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      I10 = -8
     C                   EVAL      R = %INT(%INT(I10))
     C                   EVAL      MSG = 'IKa [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'IKa ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      I10 = -8
     C                   EVAL      R = %INTH(%INT(I10))
     C                   EVAL      MSG = 'IKb [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'IKb ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      R = %INT(7)
     C                   EVAL      MSG = 'ILa [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'ILa ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      R = %INTH(7)
     C                   EVAL      MSG = 'ILb [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'ILb ERR'
     C     MSG           DSPLY
     C                   ENDMON
      * Character values
      * '-3.5' is -3 and -4; ' - 2.5' and '2.5-' are -2 and -3.
     C                   MONITOR
     C                   EVAL      R = %INT('-3.5')
     C                   EVAL      MSG = 'SAa [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'SAa ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      R = %INTH('-3.5')
     C                   EVAL      MSG = 'SAb [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'SAb ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      CH = ' - 2.5'
     C                   EVAL      R = %INT(CH)
     C                   EVAL      MSG = 'SBa [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'SBa ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      CH = ' - 2.5'
     C                   EVAL      R = %INTH(CH)
     C                   EVAL      MSG = 'SBb [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'SBb ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      CH = '2.5-'
     C                   EVAL      R = %INT(CH)
     C                   EVAL      MSG = 'SCa [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'SCa ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   MONITOR
     C                   EVAL      CH = '2.5-'
     C                   EVAL      R = %INTH(CH)
     C                   EVAL      MSG = 'SCb [' + %CHAR(R) + ']'
     C     MSG           DSPLY
     C                   ON-ERROR
     C                   EVAL      MSG = 'SCb ERR'
     C     MSG           DSPLY
     C                   ENDMON
     C                   SETON                                            LR
