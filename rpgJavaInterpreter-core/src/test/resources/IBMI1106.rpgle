      * IBMI1106: %SUBST and SUBST beyond the string raise status 100.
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
     C                   EVAL      AR(1) = 'uvwxy'
     C                   EVAL      AR(2) = '12345'
      * %SUBST of a VARYING field: checked against its current length.
     C                   Z-ADD     1             S
     C                   Z-ADD     2             L
     C                   MONITOR
     C                   EVAL      W = %SUBST(V10:S:L)
     C                   EVAL      R = 'V01 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'V01 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'V01 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     2             S
     C                   Z-ADD     1             L
     C                   MONITOR
     C                   EVAL      W = %SUBST(V10:S:L)
     C                   EVAL      R = 'V02 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'V02 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'V02 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     2             S
     C                   Z-ADD     5             L
     C                   MONITOR
     C                   EVAL      W = %SUBST(V10:S:L)
     C                   EVAL      R = 'V03 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'V03 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'V03 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     1             S
     C                   Z-ADD     3             L
     C                   MONITOR
     C                   EVAL      W = %SUBST(V10:S:L)
     C                   EVAL      R = 'V04 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'V04 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'V04 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     2             S
     C                   Z-ADD     0             L
     C                   MONITOR
     C                   EVAL      W = %SUBST(V10:S:L)
     C                   EVAL      R = 'V05 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'V05 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'V05 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     3             S
     C                   Z-ADD     0             L
     C                   MONITOR
     C                   EVAL      W = %SUBST(V10:S:L)
     C                   EVAL      R = 'V06 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'V06 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'V06 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     4             S
     C                   Z-ADD     0             L
     C                   MONITOR
     C                   EVAL      W = %SUBST(V10:S:L)
     C                   EVAL      R = 'V07 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'V07 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'V07 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     3             S
     C                   Z-ADD     1             L
     C                   MONITOR
     C                   EVAL      W = %SUBST(V10:S:L)
     C                   EVAL      R = 'V08 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'V08 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'V08 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     1             S
     C                   MONITOR
     C                   EVAL      W = %SUBST(V10:S)
     C                   EVAL      R = 'V09 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'V09 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'V09 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     3             S
     C                   MONITOR
     C                   EVAL      W = %SUBST(V10:S)
     C                   EVAL      R = 'V10 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'V10 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'V10 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     4             S
     C                   MONITOR
     C                   EVAL      W = %SUBST(V10:S)
     C                   EVAL      R = 'V11 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'V11 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'V11 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     0             S
     C                   Z-ADD     1             L
     C                   MONITOR
     C                   EVAL      W = %SUBST(V10:S:L)
     C                   EVAL      R = 'V12 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'V12 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'V12 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     -1            S
     C                   Z-ADD     1             L
     C                   MONITOR
     C                   EVAL      W = %SUBST(V10:S:L)
     C                   EVAL      R = 'V13 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'V13 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'V13 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     1             S
     C                   Z-ADD     -1            L
     C                   MONITOR
     C                   EVAL      W = %SUBST(V10:S:L)
     C                   EVAL      R = 'V14 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'V14 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'V14 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     0             S
     C                   MONITOR
     C                   EVAL      W = %SUBST(V10:S)
     C                   EVAL      R = 'V15 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'V15 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'V15 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     11            S
     C                   MONITOR
     C                   EVAL      W = %SUBST(V10:S)
     C                   EVAL      R = 'V16 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'V16 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'V16 EOTHER'
     C                   ENDMON
     C     R             DSPLY
      * %SUBST of a fixed field: checked against its declared length.
     C                   Z-ADD     10            S
     C                   Z-ADD     1             L
     C                   MONITOR
     C                   EVAL      W = %SUBST(F10:S:L)
     C                   EVAL      R = 'F01 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'F01 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'F01 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     10            S
     C                   Z-ADD     2             L
     C                   MONITOR
     C                   EVAL      W = %SUBST(F10:S:L)
     C                   EVAL      R = 'F02 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'F02 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'F02 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     1             S
     C                   Z-ADD     11            L
     C                   MONITOR
     C                   EVAL      W = %SUBST(F10:S:L)
     C                   EVAL      R = 'F03 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'F03 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'F03 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     11            S
     C                   Z-ADD     0             L
     C                   MONITOR
     C                   EVAL      W = %SUBST(F10:S:L)
     C                   EVAL      R = 'F04 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'F04 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'F04 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     11            S
     C                   Z-ADD     1             L
     C                   MONITOR
     C                   EVAL      W = %SUBST(F10:S:L)
     C                   EVAL      R = 'F05 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'F05 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'F05 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     12            S
     C                   Z-ADD     0             L
     C                   MONITOR
     C                   EVAL      W = %SUBST(F10:S:L)
     C                   EVAL      R = 'F06 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'F06 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'F06 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     10            S
     C                   MONITOR
     C                   EVAL      W = %SUBST(F10:S)
     C                   EVAL      R = 'F07 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'F07 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'F07 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     11            S
     C                   MONITOR
     C                   EVAL      W = %SUBST(F10:S)
     C                   EVAL      R = 'F08 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'F08 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'F08 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     12            S
     C                   MONITOR
     C                   EVAL      W = %SUBST(F10:S)
     C                   EVAL      R = 'F09 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'F09 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'F09 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     0             S
     C                   Z-ADD     1             L
     C                   MONITOR
     C                   EVAL      W = %SUBST(F10:S:L)
     C                   EVAL      R = 'F10 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'F10 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'F10 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     1             S
     C                   Z-ADD     -1            L
     C                   MONITOR
     C                   EVAL      W = %SUBST(F10:S:L)
     C                   EVAL      R = 'F11 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'F11 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'F11 EOTHER'
     C                   ENDMON
     C     R             DSPLY
      * %SUBST of a data structure.
     C                   Z-ADD     9             S
     C                   Z-ADD     2             L
     C                   MONITOR
     C                   EVAL      W = %SUBST(DS1:S:L)
     C                   EVAL      R = 'D01 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'D01 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'D01 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     9             S
     C                   Z-ADD     3             L
     C                   MONITOR
     C                   EVAL      W = %SUBST(DS1:S:L)
     C                   EVAL      R = 'D02 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'D02 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'D02 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     11            S
     C                   MONITOR
     C                   EVAL      W = %SUBST(DS1:S)
     C                   EVAL      R = 'D03 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'D03 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'D03 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     12            S
     C                   MONITOR
     C                   EVAL      W = %SUBST(DS1:S)
     C                   EVAL      R = 'D04 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'D04 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'D04 EOTHER'
     C                   ENDMON
     C     R             DSPLY
      * %SUBST of an array element.
     C                   Z-ADD     4             S
     C                   Z-ADD     2             L
     C                   MONITOR
     C                   EVAL      W = %SUBST(AR(1):S:L)
     C                   EVAL      R = 'A01 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'A01 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'A01 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     4             S
     C                   Z-ADD     3             L
     C                   MONITOR
     C                   EVAL      W = %SUBST(AR(1):S:L)
     C                   EVAL      R = 'A02 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'A02 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'A02 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     6             S
     C                   MONITOR
     C                   EVAL      W = %SUBST(AR(1):S)
     C                   EVAL      R = 'A03 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'A03 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'A03 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     7             S
     C                   MONITOR
     C                   EVAL      W = %SUBST(AR(1):S)
     C                   EVAL      R = 'A04 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'A04 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'A04 EOTHER'
     C                   ENDMON
     C     R             DSPLY
      * %SUBST of %TRIM: the length of its result.
     C                   Z-ADD     2             S
     C                   Z-ADD     1             L
     C                   MONITOR
     C                   EVAL      W = %SUBST(%TRIM(V10):S:L)
     C                   EVAL      R = 'T01 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'T01 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'T01 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     2             S
     C                   Z-ADD     2             L
     C                   MONITOR
     C                   EVAL      W = %SUBST(%TRIM(V10):S:L)
     C                   EVAL      R = 'T02 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'T02 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'T02 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     3             S
     C                   Z-ADD     0             L
     C                   MONITOR
     C                   EVAL      W = %SUBST(%TRIM(V10):S:L)
     C                   EVAL      R = 'T03 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'T03 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'T03 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     3             S
     C                   MONITOR
     C                   EVAL      W = %SUBST(%TRIM(V10):S)
     C                   EVAL      R = 'T04 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'T04 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'T04 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     4             S
     C                   MONITOR
     C                   EVAL      W = %SUBST(%TRIM(V10):S)
     C                   EVAL      R = 'T05 [' + W + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'T05 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'T05 EOTHER'
     C                   ENDMON
     C     R             DSPLY
      * %SUBST as the target, VARYING field.
     C                   Z-ADD     2             S
     C                   Z-ADD     2             L
     C                   EVAL      V10 = 'abcd'
     C                   MONITOR
     C                   EVAL      %SUBST(V10:S:L) = 'XYZ'
     C                   EVAL      R = 'X01 [' + V10 + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'X01 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'X01 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'X01v [' + V10 + ']'
     C     R             DSPLY
     C                   Z-ADD     4             S
     C                   Z-ADD     1             L
     C                   EVAL      V10 = 'abcd'
     C                   MONITOR
     C                   EVAL      %SUBST(V10:S:L) = 'XYZ'
     C                   EVAL      R = 'X02 [' + V10 + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'X02 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'X02 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'X02v [' + V10 + ']'
     C     R             DSPLY
     C                   Z-ADD     4             S
     C                   Z-ADD     2             L
     C                   EVAL      V10 = 'abcd'
     C                   MONITOR
     C                   EVAL      %SUBST(V10:S:L) = 'XYZ'
     C                   EVAL      R = 'X03 [' + V10 + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'X03 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'X03 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'X03v [' + V10 + ']'
     C     R             DSPLY
     C                   Z-ADD     5             S
     C                   Z-ADD     0             L
     C                   EVAL      V10 = 'abcd'
     C                   MONITOR
     C                   EVAL      %SUBST(V10:S:L) = 'XYZ'
     C                   EVAL      R = 'X04 [' + V10 + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'X04 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'X04 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'X04v [' + V10 + ']'
     C     R             DSPLY
     C                   Z-ADD     5             S
     C                   Z-ADD     1             L
     C                   EVAL      V10 = 'abcd'
     C                   MONITOR
     C                   EVAL      %SUBST(V10:S:L) = 'XYZ'
     C                   EVAL      R = 'X05 [' + V10 + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'X05 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'X05 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'X05v [' + V10 + ']'
     C     R             DSPLY
     C                   Z-ADD     6             S
     C                   Z-ADD     1             L
     C                   EVAL      V10 = 'abcd'
     C                   MONITOR
     C                   EVAL      %SUBST(V10:S:L) = 'XYZ'
     C                   EVAL      R = 'X06 [' + V10 + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'X06 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'X06 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'X06v [' + V10 + ']'
     C     R             DSPLY
     C                   Z-ADD     4             S
     C                   EVAL      V10 = 'abcd'
     C                   MONITOR
     C                   EVAL      %SUBST(V10:S) = 'XYZ'
     C                   EVAL      R = 'X07 [' + V10 + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'X07 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'X07 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'X07v [' + V10 + ']'
     C     R             DSPLY
     C                   Z-ADD     5             S
     C                   EVAL      V10 = 'abcd'
     C                   MONITOR
     C                   EVAL      %SUBST(V10:S) = 'XYZ'
     C                   EVAL      R = 'X08 [' + V10 + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'X08 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'X08 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'X08v [' + V10 + ']'
     C     R             DSPLY
     C                   Z-ADD     6             S
     C                   EVAL      V10 = 'abcd'
     C                   MONITOR
     C                   EVAL      %SUBST(V10:S) = 'XYZ'
     C                   EVAL      R = 'X09 [' + V10 + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'X09 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'X09 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'X09v [' + V10 + ']'
     C     R             DSPLY
     C                   Z-ADD     0             S
     C                   Z-ADD     1             L
     C                   EVAL      V10 = 'abcd'
     C                   MONITOR
     C                   EVAL      %SUBST(V10:S:L) = 'XYZ'
     C                   EVAL      R = 'X10 [' + V10 + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'X10 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'X10 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'X10v [' + V10 + ']'
     C     R             DSPLY
     C                   Z-ADD     1             S
     C                   Z-ADD     -1            L
     C                   EVAL      V10 = 'abcd'
     C                   MONITOR
     C                   EVAL      %SUBST(V10:S:L) = 'XYZ'
     C                   EVAL      R = 'X11 [' + V10 + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'X11 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'X11 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'X11v [' + V10 + ']'
     C     R             DSPLY
      * %SUBST as the target, fixed field.
     C                   Z-ADD     9             S
     C                   Z-ADD     2             L
     C                   EVAL      F10 = 'abcdefghij'
     C                   MONITOR
     C                   EVAL      %SUBST(F10:S:L) = 'XYZ'
     C                   EVAL      R = 'Y01 [' + F10 + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'Y01 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'Y01 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'Y01v [' + F10 + ']'
     C     R             DSPLY
     C                   Z-ADD     9             S
     C                   Z-ADD     3             L
     C                   EVAL      F10 = 'abcdefghij'
     C                   MONITOR
     C                   EVAL      %SUBST(F10:S:L) = 'XYZ'
     C                   EVAL      R = 'Y02 [' + F10 + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'Y02 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'Y02 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'Y02v [' + F10 + ']'
     C     R             DSPLY
     C                   Z-ADD     11            S
     C                   Z-ADD     0             L
     C                   EVAL      F10 = 'abcdefghij'
     C                   MONITOR
     C                   EVAL      %SUBST(F10:S:L) = 'XYZ'
     C                   EVAL      R = 'Y03 [' + F10 + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'Y03 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'Y03 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'Y03v [' + F10 + ']'
     C     R             DSPLY
     C                   Z-ADD     11            S
     C                   Z-ADD     1             L
     C                   EVAL      F10 = 'abcdefghij'
     C                   MONITOR
     C                   EVAL      %SUBST(F10:S:L) = 'XYZ'
     C                   EVAL      R = 'Y04 [' + F10 + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'Y04 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'Y04 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'Y04v [' + F10 + ']'
     C     R             DSPLY
     C                   Z-ADD     10            S
     C                   EVAL      F10 = 'abcdefghij'
     C                   MONITOR
     C                   EVAL      %SUBST(F10:S) = 'XYZ'
     C                   EVAL      R = 'Y05 [' + F10 + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'Y05 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'Y05 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'Y05v [' + F10 + ']'
     C     R             DSPLY
     C                   Z-ADD     11            S
     C                   EVAL      F10 = 'abcdefghij'
     C                   MONITOR
     C                   EVAL      %SUBST(F10:S) = 'XYZ'
     C                   EVAL      R = 'Y06 [' + F10 + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'Y06 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'Y06 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'Y06v [' + F10 + ']'
     C     R             DSPLY
     C                   Z-ADD     12            S
     C                   EVAL      F10 = 'abcdefghij'
     C                   MONITOR
     C                   EVAL      %SUBST(F10:S) = 'XYZ'
     C                   EVAL      R = 'Y07 [' + F10 + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'Y07 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'Y07 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'Y07v [' + F10 + ']'
     C     R             DSPLY
     C                   Z-ADD     0             S
     C                   Z-ADD     1             L
     C                   EVAL      F10 = 'abcdefghij'
     C                   MONITOR
     C                   EVAL      %SUBST(F10:S:L) = 'XYZ'
     C                   EVAL      R = 'Y08 [' + F10 + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'Y08 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'Y08 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'Y08v [' + F10 + ']'
     C     R             DSPLY
      * SUBST operation from a VARYING field.
     C                   Z-ADD     1             S
     C                   Z-ADD     2             L
     C                   EVAL      V10 = 'ab'
     C                   EVAL      F10 = 'abcdefghij'
     C                   EVAL      T = '............'
     C                   MONITOR
     C     L             SUBST     V10:S         T
     C                   EVAL      R = 'O01 [' + T + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'O01 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'O01 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     2             S
     C                   Z-ADD     1             L
     C                   EVAL      V10 = 'ab'
     C                   EVAL      F10 = 'abcdefghij'
     C                   EVAL      T = '............'
     C                   MONITOR
     C     L             SUBST     V10:S         T
     C                   EVAL      R = 'O02 [' + T + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'O02 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'O02 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     2             S
     C                   Z-ADD     5             L
     C                   EVAL      V10 = 'ab'
     C                   EVAL      F10 = 'abcdefghij'
     C                   EVAL      T = '............'
     C                   MONITOR
     C     L             SUBST     V10:S         T
     C                   EVAL      R = 'O03 [' + T + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'O03 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'O03 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     3             S
     C                   Z-ADD     0             L
     C                   EVAL      V10 = 'ab'
     C                   EVAL      F10 = 'abcdefghij'
     C                   EVAL      T = '............'
     C                   MONITOR
     C     L             SUBST     V10:S         T
     C                   EVAL      R = 'O04 [' + T + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'O04 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'O04 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     3             S
     C                   Z-ADD     1             L
     C                   EVAL      V10 = 'ab'
     C                   EVAL      F10 = 'abcdefghij'
     C                   EVAL      T = '............'
     C                   MONITOR
     C     L             SUBST     V10:S         T
     C                   EVAL      R = 'O05 [' + T + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'O05 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'O05 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     4             S
     C                   Z-ADD     0             L
     C                   EVAL      V10 = 'ab'
     C                   EVAL      F10 = 'abcdefghij'
     C                   EVAL      T = '............'
     C                   MONITOR
     C     L             SUBST     V10:S         T
     C                   EVAL      R = 'O06 [' + T + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'O06 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'O06 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     1             S
     C                   EVAL      V10 = 'ab'
     C                   EVAL      F10 = 'abcdefghij'
     C                   EVAL      T = '............'
     C                   MONITOR
     C                   SUBST     V10:S         T
     C                   EVAL      R = 'O07 [' + T + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'O07 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'O07 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     3             S
     C                   EVAL      V10 = 'ab'
     C                   EVAL      F10 = 'abcdefghij'
     C                   EVAL      T = '............'
     C                   MONITOR
     C                   SUBST     V10:S         T
     C                   EVAL      R = 'O08 [' + T + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'O08 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'O08 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     4             S
     C                   EVAL      V10 = 'ab'
     C                   EVAL      F10 = 'abcdefghij'
     C                   EVAL      T = '............'
     C                   MONITOR
     C                   SUBST     V10:S         T
     C                   EVAL      R = 'O09 [' + T + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'O09 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'O09 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     0             S
     C                   Z-ADD     1             L
     C                   EVAL      V10 = 'ab'
     C                   EVAL      F10 = 'abcdefghij'
     C                   EVAL      T = '............'
     C                   MONITOR
     C     L             SUBST     V10:S         T
     C                   EVAL      R = 'O10 [' + T + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'O10 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'O10 EOTHER'
     C                   ENDMON
     C     R             DSPLY
      * SUBST operation from a fixed field.
     C                   Z-ADD     10            S
     C                   Z-ADD     1             L
     C                   EVAL      V10 = 'ab'
     C                   EVAL      F10 = 'abcdefghij'
     C                   EVAL      T = '............'
     C                   MONITOR
     C     L             SUBST     F10:S         T
     C                   EVAL      R = 'P01 [' + T + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'P01 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'P01 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     10            S
     C                   Z-ADD     2             L
     C                   EVAL      V10 = 'ab'
     C                   EVAL      F10 = 'abcdefghij'
     C                   EVAL      T = '............'
     C                   MONITOR
     C     L             SUBST     F10:S         T
     C                   EVAL      R = 'P02 [' + T + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'P02 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'P02 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     11            S
     C                   Z-ADD     1             L
     C                   EVAL      V10 = 'ab'
     C                   EVAL      F10 = 'abcdefghij'
     C                   EVAL      T = '............'
     C                   MONITOR
     C     L             SUBST     F10:S         T
     C                   EVAL      R = 'P03 [' + T + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'P03 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'P03 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     10            S
     C                   EVAL      V10 = 'ab'
     C                   EVAL      F10 = 'abcdefghij'
     C                   EVAL      T = '............'
     C                   MONITOR
     C                   SUBST     F10:S         T
     C                   EVAL      R = 'P04 [' + T + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'P04 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'P04 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     11            S
     C                   EVAL      V10 = 'ab'
     C                   EVAL      F10 = 'abcdefghij'
     C                   EVAL      T = '............'
     C                   MONITOR
     C                   SUBST     F10:S         T
     C                   EVAL      R = 'P05 [' + T + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'P05 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'P05 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     12            S
     C                   EVAL      V10 = 'ab'
     C                   EVAL      F10 = 'abcdefghij'
     C                   EVAL      T = '............'
     C                   MONITOR
     C                   SUBST     F10:S         T
     C                   EVAL      R = 'P06 [' + T + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'P06 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'P06 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     0             S
     C                   Z-ADD     1             L
     C                   EVAL      V10 = 'ab'
     C                   EVAL      F10 = 'abcdefghij'
     C                   EVAL      T = '............'
     C                   MONITOR
     C     L             SUBST     F10:S         T
     C                   EVAL      R = 'P07 [' + T + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'P07 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'P07 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     1             S
     C                   Z-ADD     -1            L
     C                   EVAL      V10 = 'ab'
     C                   EVAL      F10 = 'abcdefghij'
     C                   EVAL      T = '............'
     C                   MONITOR
     C     L             SUBST     F10:S         T
     C                   EVAL      R = 'P08 [' + T + ']'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'P08 E100'
     C                   ON-ERROR  *ALL
     C                   EVAL      R = 'P08 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   SETON                                        LR
