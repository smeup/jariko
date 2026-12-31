      * IBMI1106B: more sources of %SUBST, and empty strings.
      * Run by Ibmi1106Test, expected lines from IBM i V7R5.
      *
      * RPG notes: fixed format; D = declarations (S = standalone field,
      * DS = data structure, DIM = array, VARYING = string with its own
      * current length); C = code. %SUBST(string:start:length); SUBST = the
      * same as an operation (factor 1 = length, factor 2 = string:start);
      * MONITOR/ON-ERROR = try/catch, 00100 = value out of range; DSPLY =
      * the line the test asserts on; SETON LR = end of program.
      * Each case sets the start S and the length L, runs the operation and
      * shows the result, or E100 when it raised status 100.
     DV10              S             10    VARYING
     DF10              S             10
     DW                S             20    VARYING
     DT                S             12
     DDS1              DS
     D D1                             4
     D D2                             6
     DAR               S              5    DIM(2)
     DS                S              5S 0
     DL                S              5S 0
     DR                S             50    VARYING
     C                   EVAL      V10 = 'ab'
     C                   EVAL      F10 = 'abcdefghij'
     C                   EVAL      DS1 = 'klmnopqrst'
      * A concatenation.
     C                   Z-ADD     4             S
     C                   Z-ADD     1             L
     C                   MONITOR
     C                   EVAL      W = %SUBST(V10+V10:S:L)
     C                   EVAL      R = 'K01 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'K01 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'K01 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     5             S
     C                   Z-ADD     1             L
     C                   MONITOR
     C                   EVAL      W = %SUBST(V10+V10:S:L)
     C                   EVAL      R = 'K02 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'K02 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'K02 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     1             S
     C                   Z-ADD     5             L
     C                   MONITOR
     C                   EVAL      W = %SUBST(V10+V10:S:L)
     C                   EVAL      R = 'K03 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'K03 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'K03 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     5             S
     C                   MONITOR
     C                   EVAL      W = %SUBST(V10+V10:S)
     C                   EVAL      R = 'K04 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'K04 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'K04 EOTHER'
     C                   ENDMON
     C     R             DSPLY
      * A literal.
     C                   Z-ADD     4             S
     C                   Z-ADD     1             L
     C                   MONITOR
     C                   EVAL      W = %SUBST('abcd':S:L)
     C                   EVAL      R = 'L01 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'L01 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'L01 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     5             S
     C                   Z-ADD     1             L
     C                   MONITOR
     C                   EVAL      W = %SUBST('abcd':S:L)
     C                   EVAL      R = 'L02 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'L02 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'L02 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     1             S
     C                   Z-ADD     5             L
     C                   MONITOR
     C                   EVAL      W = %SUBST('abcd':S:L)
     C                   EVAL      R = 'L03 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'L03 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'L03 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     5             S
     C                   MONITOR
     C                   EVAL      W = %SUBST('abcd':S)
     C                   EVAL      R = 'L04 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'L04 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'L04 EOTHER'
     C                   ENDMON
     C     R             DSPLY
      * The result of %CHAR.
     C                   Z-ADD     3             S
     C                   Z-ADD     1             L
     C                   MONITOR
     C                   EVAL      W = %SUBST(%CHAR(123):S:L)
     C                   EVAL      R = 'N01 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'N01 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'N01 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     4             S
     C                   Z-ADD     1             L
     C                   MONITOR
     C                   EVAL      W = %SUBST(%CHAR(123):S:L)
     C                   EVAL      R = 'N02 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'N02 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'N02 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     1             S
     C                   Z-ADD     4             L
     C                   MONITOR
     C                   EVAL      W = %SUBST(%CHAR(123):S:L)
     C                   EVAL      R = 'N03 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'N03 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'N03 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     4             S
     C                   MONITOR
     C                   EVAL      W = %SUBST(%CHAR(123):S)
     C                   EVAL      R = 'N04 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'N04 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'N04 EOTHER'
     C                   ENDMON
     C     R             DSPLY
      * The result of another %SUBST.
     C                   Z-ADD     3             S
     C                   Z-ADD     1             L
     C                   MONITOR
     C                   EVAL      W = %SUBST(%SUBST(F10:1:3):S:L)
     C                   EVAL      R = 'M01 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'M01 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'M01 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     4             S
     C                   Z-ADD     1             L
     C                   MONITOR
     C                   EVAL      W = %SUBST(%SUBST(F10:1:3):S:L)
     C                   EVAL      R = 'M02 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'M02 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'M02 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     1             S
     C                   Z-ADD     4             L
     C                   MONITOR
     C                   EVAL      W = %SUBST(%SUBST(F10:1:3):S:L)
     C                   EVAL      R = 'M03 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'M03 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'M03 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     4             S
     C                   MONITOR
     C                   EVAL      W = %SUBST(%SUBST(F10:1:3):S)
     C                   EVAL      R = 'M04 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'M04 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'M04 EOTHER'
     C                   ENDMON
     C     R             DSPLY
      * The result of %TRIMR.
     C                   Z-ADD     10            S
     C                   Z-ADD     1             L
     C                   MONITOR
     C                   EVAL      W = %SUBST(%TRIMR(F10):S:L)
     C                   EVAL      R = 'R01 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'R01 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'R01 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     11            S
     C                   Z-ADD     1             L
     C                   MONITOR
     C                   EVAL      W = %SUBST(%TRIMR(F10):S:L)
     C                   EVAL      R = 'R02 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'R02 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'R02 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     1             S
     C                   Z-ADD     11            L
     C                   MONITOR
     C                   EVAL      W = %SUBST(%TRIMR(F10):S:L)
     C                   EVAL      R = 'R03 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'R03 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'R03 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     11            S
     C                   MONITOR
     C                   EVAL      W = %SUBST(%TRIMR(F10):S)
     C                   EVAL      R = 'R04 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'R04 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'R04 EOTHER'
     C                   ENDMON
     C     R             DSPLY
      * Inside IF and inside an expression.
     C                   Z-ADD     3             S
     C                   Z-ADD     2             L
     C                   EVAL      W = 'F'
     C                   MONITOR
     C                   IF        %SUBST(V10:S:L) = 'ab'
     C                   EVAL      W = 'T'
     C                   ENDIF
     C                   EVAL      R = 'Q01 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'Q01 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'Q01 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     3             S
     C                   Z-ADD     2             L
     C                   MONITOR
     C                   EVAL      W = 'x' + %SUBST(V10:S:L)
     C                   EVAL      R = 'Q02 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'Q02 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'Q02 EOTHER'
     C                   ENDMON
     C     R             DSPLY
      * Empty strings: any %SUBST or SUBST is status 100.
     C                   Z-ADD     1             S
     C                   EVAL      V10 = ''
     C                   MONITOR
     C                   EVAL      W = %SUBST(V10:S)
     C                   EVAL      R = 'E01 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'E01 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'E01 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     1             S
     C                   Z-ADD     0             L
     C                   EVAL      V10 = ''
     C                   MONITOR
     C                   EVAL      W = %SUBST(V10:S:L)
     C                   EVAL      R = 'E02 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'E02 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'E02 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     1             S
     C                   Z-ADD     1             L
     C                   EVAL      V10 = ''
     C                   MONITOR
     C                   EVAL      W = %SUBST(V10:S:L)
     C                   EVAL      R = 'E03 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'E03 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'E03 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     1             S
     C                   EVAL      T = *BLANKS
     C                   MONITOR
     C                   EVAL      W = %SUBST(%TRIM(T):S)
     C                   EVAL      R = 'E04 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'E04 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'E04 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     1             S
     C                   Z-ADD     0             L
     C                   EVAL      T = *BLANKS
     C                   MONITOR
     C                   EVAL      W = %SUBST(%TRIM(T):S:L)
     C                   EVAL      R = 'E05 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'E05 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'E05 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     1             S
     C                   EVAL      V10 = ''
     C                   EVAL      T = '....'
     C                   MONITOR
     C                   SUBST     V10:S         T
     C                   EVAL      R = 'E06 [' + T + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'E06 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'E06 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     1             S
     C                   Z-ADD     0             L
     C                   EVAL      V10 = ''
     C                   EVAL      T = '....'
     C                   MONITOR
     C     L             SUBST     V10:S         T
     C                   EVAL      R = 'E07 [' + T + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'E07 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'E07 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   SETON                                        LR
