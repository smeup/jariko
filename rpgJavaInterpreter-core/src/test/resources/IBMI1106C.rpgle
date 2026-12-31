      * IBMI1106C: negative lengths. %SUBST (read F, V and target X)
      * gives status 103 when start - 1 + length is 0 or more, else
      * 100; the SUBST operation (O) always 100. Run by Ibmi1106Test,
      * expected lines from IBM i V7R5.
      *
      * RPG notes: fixed format; D = declarations; C = code. The tag is
      * the form, the start and the length without its sign. MONITOR /
      * ON-ERROR = try/catch of a status; DSPLY = the line the test
      * asserts on; SETON LR = end of program.
     DF10              S             10
     DV10              S             10    VARYING
     DW                S             20    VARYING
     DT                S             12
     DS                S              5S 0
     DL                S              5S 0
     DST               S              5S 0
     DR                S             50    VARYING
     C                   EVAL      F10 = 'abcdefghij'
     C                   EVAL      V10 = 'abcd'
     C                   Z-ADD     1             S
     C                   Z-ADD     -1            L
     C                   MONITOR
     C                   EVAL      W = %SUBST(F10:S:L)
     C                   EVAL      R = 'F11 OK'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'F11 E100'
     C                   ON-ERROR  00103
     C                   EVAL      R = 'F11 E103'
     C                   ON-ERROR
     C                   EVAL      R = 'F11 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     1             S
     C                   Z-ADD     -1            L
     C                   MONITOR
     C                   EVAL      W = %SUBST(V10:S:L)
     C                   EVAL      R = 'V11 OK'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'V11 E100'
     C                   ON-ERROR  00103
     C                   EVAL      R = 'V11 E103'
     C                   ON-ERROR
     C                   EVAL      R = 'V11 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     1             S
     C                   Z-ADD     -1            L
     C                   MONITOR
     C                   EVAL      %SUBST(F10:S:L) = 'z'
     C                   EVAL      R = 'X11 OK'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'X11 E100'
     C                   ON-ERROR  00103
     C                   EVAL      R = 'X11 E103'
     C                   ON-ERROR
     C                   EVAL      R = 'X11 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     1             S
     C                   Z-ADD     -1            L
     C                   MONITOR
     C     L             SUBST     F10:S         T
     C                   EVAL      R = 'O11 OK'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'O11 E100'
     C                   ON-ERROR  00103
     C                   EVAL      R = 'O11 E103'
     C                   ON-ERROR
     C                   EVAL      R = 'O11 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     1             S
     C                   Z-ADD     -2            L
     C                   MONITOR
     C                   EVAL      W = %SUBST(F10:S:L)
     C                   EVAL      R = 'F12 OK'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'F12 E100'
     C                   ON-ERROR  00103
     C                   EVAL      R = 'F12 E103'
     C                   ON-ERROR
     C                   EVAL      R = 'F12 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     1             S
     C                   Z-ADD     -2            L
     C                   MONITOR
     C                   EVAL      W = %SUBST(V10:S:L)
     C                   EVAL      R = 'V12 OK'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'V12 E100'
     C                   ON-ERROR  00103
     C                   EVAL      R = 'V12 E103'
     C                   ON-ERROR
     C                   EVAL      R = 'V12 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     1             S
     C                   Z-ADD     -2            L
     C                   MONITOR
     C                   EVAL      %SUBST(F10:S:L) = 'z'
     C                   EVAL      R = 'X12 OK'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'X12 E100'
     C                   ON-ERROR  00103
     C                   EVAL      R = 'X12 E103'
     C                   ON-ERROR
     C                   EVAL      R = 'X12 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     1             S
     C                   Z-ADD     -2            L
     C                   MONITOR
     C     L             SUBST     F10:S         T
     C                   EVAL      R = 'O12 OK'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'O12 E100'
     C                   ON-ERROR  00103
     C                   EVAL      R = 'O12 E103'
     C                   ON-ERROR
     C                   EVAL      R = 'O12 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     1             S
     C                   Z-ADD     -5            L
     C                   MONITOR
     C                   EVAL      W = %SUBST(F10:S:L)
     C                   EVAL      R = 'F15 OK'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'F15 E100'
     C                   ON-ERROR  00103
     C                   EVAL      R = 'F15 E103'
     C                   ON-ERROR
     C                   EVAL      R = 'F15 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     1             S
     C                   Z-ADD     -5            L
     C                   MONITOR
     C                   EVAL      W = %SUBST(V10:S:L)
     C                   EVAL      R = 'V15 OK'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'V15 E100'
     C                   ON-ERROR  00103
     C                   EVAL      R = 'V15 E103'
     C                   ON-ERROR
     C                   EVAL      R = 'V15 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     1             S
     C                   Z-ADD     -5            L
     C                   MONITOR
     C                   EVAL      %SUBST(F10:S:L) = 'z'
     C                   EVAL      R = 'X15 OK'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'X15 E100'
     C                   ON-ERROR  00103
     C                   EVAL      R = 'X15 E103'
     C                   ON-ERROR
     C                   EVAL      R = 'X15 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     1             S
     C                   Z-ADD     -5            L
     C                   MONITOR
     C     L             SUBST     F10:S         T
     C                   EVAL      R = 'O15 OK'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'O15 E100'
     C                   ON-ERROR  00103
     C                   EVAL      R = 'O15 E103'
     C                   ON-ERROR
     C                   EVAL      R = 'O15 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     2             S
     C                   Z-ADD     -1            L
     C                   MONITOR
     C                   EVAL      W = %SUBST(F10:S:L)
     C                   EVAL      R = 'F21 OK'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'F21 E100'
     C                   ON-ERROR  00103
     C                   EVAL      R = 'F21 E103'
     C                   ON-ERROR
     C                   EVAL      R = 'F21 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     2             S
     C                   Z-ADD     -1            L
     C                   MONITOR
     C                   EVAL      W = %SUBST(V10:S:L)
     C                   EVAL      R = 'V21 OK'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'V21 E100'
     C                   ON-ERROR  00103
     C                   EVAL      R = 'V21 E103'
     C                   ON-ERROR
     C                   EVAL      R = 'V21 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     2             S
     C                   Z-ADD     -1            L
     C                   MONITOR
     C                   EVAL      %SUBST(F10:S:L) = 'z'
     C                   EVAL      R = 'X21 OK'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'X21 E100'
     C                   ON-ERROR  00103
     C                   EVAL      R = 'X21 E103'
     C                   ON-ERROR
     C                   EVAL      R = 'X21 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     2             S
     C                   Z-ADD     -1            L
     C                   MONITOR
     C     L             SUBST     F10:S         T
     C                   EVAL      R = 'O21 OK'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'O21 E100'
     C                   ON-ERROR  00103
     C                   EVAL      R = 'O21 E103'
     C                   ON-ERROR
     C                   EVAL      R = 'O21 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     2             S
     C                   Z-ADD     -2            L
     C                   MONITOR
     C                   EVAL      W = %SUBST(F10:S:L)
     C                   EVAL      R = 'F22 OK'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'F22 E100'
     C                   ON-ERROR  00103
     C                   EVAL      R = 'F22 E103'
     C                   ON-ERROR
     C                   EVAL      R = 'F22 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     2             S
     C                   Z-ADD     -2            L
     C                   MONITOR
     C                   EVAL      W = %SUBST(V10:S:L)
     C                   EVAL      R = 'V22 OK'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'V22 E100'
     C                   ON-ERROR  00103
     C                   EVAL      R = 'V22 E103'
     C                   ON-ERROR
     C                   EVAL      R = 'V22 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     2             S
     C                   Z-ADD     -2            L
     C                   MONITOR
     C                   EVAL      %SUBST(F10:S:L) = 'z'
     C                   EVAL      R = 'X22 OK'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'X22 E100'
     C                   ON-ERROR  00103
     C                   EVAL      R = 'X22 E103'
     C                   ON-ERROR
     C                   EVAL      R = 'X22 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     2             S
     C                   Z-ADD     -2            L
     C                   MONITOR
     C     L             SUBST     F10:S         T
     C                   EVAL      R = 'O22 OK'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'O22 E100'
     C                   ON-ERROR  00103
     C                   EVAL      R = 'O22 E103'
     C                   ON-ERROR
     C                   EVAL      R = 'O22 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     2             S
     C                   Z-ADD     -5            L
     C                   MONITOR
     C                   EVAL      W = %SUBST(F10:S:L)
     C                   EVAL      R = 'F25 OK'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'F25 E100'
     C                   ON-ERROR  00103
     C                   EVAL      R = 'F25 E103'
     C                   ON-ERROR
     C                   EVAL      R = 'F25 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     2             S
     C                   Z-ADD     -5            L
     C                   MONITOR
     C                   EVAL      W = %SUBST(V10:S:L)
     C                   EVAL      R = 'V25 OK'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'V25 E100'
     C                   ON-ERROR  00103
     C                   EVAL      R = 'V25 E103'
     C                   ON-ERROR
     C                   EVAL      R = 'V25 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     2             S
     C                   Z-ADD     -5            L
     C                   MONITOR
     C                   EVAL      %SUBST(F10:S:L) = 'z'
     C                   EVAL      R = 'X25 OK'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'X25 E100'
     C                   ON-ERROR  00103
     C                   EVAL      R = 'X25 E103'
     C                   ON-ERROR
     C                   EVAL      R = 'X25 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     2             S
     C                   Z-ADD     -5            L
     C                   MONITOR
     C     L             SUBST     F10:S         T
     C                   EVAL      R = 'O25 OK'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'O25 E100'
     C                   ON-ERROR  00103
     C                   EVAL      R = 'O25 E103'
     C                   ON-ERROR
     C                   EVAL      R = 'O25 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     3             S
     C                   Z-ADD     -1            L
     C                   MONITOR
     C                   EVAL      W = %SUBST(F10:S:L)
     C                   EVAL      R = 'F31 OK'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'F31 E100'
     C                   ON-ERROR  00103
     C                   EVAL      R = 'F31 E103'
     C                   ON-ERROR
     C                   EVAL      R = 'F31 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     3             S
     C                   Z-ADD     -1            L
     C                   MONITOR
     C                   EVAL      W = %SUBST(V10:S:L)
     C                   EVAL      R = 'V31 OK'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'V31 E100'
     C                   ON-ERROR  00103
     C                   EVAL      R = 'V31 E103'
     C                   ON-ERROR
     C                   EVAL      R = 'V31 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     3             S
     C                   Z-ADD     -1            L
     C                   MONITOR
     C                   EVAL      %SUBST(F10:S:L) = 'z'
     C                   EVAL      R = 'X31 OK'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'X31 E100'
     C                   ON-ERROR  00103
     C                   EVAL      R = 'X31 E103'
     C                   ON-ERROR
     C                   EVAL      R = 'X31 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     3             S
     C                   Z-ADD     -1            L
     C                   MONITOR
     C     L             SUBST     F10:S         T
     C                   EVAL      R = 'O31 OK'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'O31 E100'
     C                   ON-ERROR  00103
     C                   EVAL      R = 'O31 E103'
     C                   ON-ERROR
     C                   EVAL      R = 'O31 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     3             S
     C                   Z-ADD     -2            L
     C                   MONITOR
     C                   EVAL      W = %SUBST(F10:S:L)
     C                   EVAL      R = 'F32 OK'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'F32 E100'
     C                   ON-ERROR  00103
     C                   EVAL      R = 'F32 E103'
     C                   ON-ERROR
     C                   EVAL      R = 'F32 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     3             S
     C                   Z-ADD     -2            L
     C                   MONITOR
     C                   EVAL      W = %SUBST(V10:S:L)
     C                   EVAL      R = 'V32 OK'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'V32 E100'
     C                   ON-ERROR  00103
     C                   EVAL      R = 'V32 E103'
     C                   ON-ERROR
     C                   EVAL      R = 'V32 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     3             S
     C                   Z-ADD     -2            L
     C                   MONITOR
     C                   EVAL      %SUBST(F10:S:L) = 'z'
     C                   EVAL      R = 'X32 OK'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'X32 E100'
     C                   ON-ERROR  00103
     C                   EVAL      R = 'X32 E103'
     C                   ON-ERROR
     C                   EVAL      R = 'X32 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     3             S
     C                   Z-ADD     -2            L
     C                   MONITOR
     C     L             SUBST     F10:S         T
     C                   EVAL      R = 'O32 OK'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'O32 E100'
     C                   ON-ERROR  00103
     C                   EVAL      R = 'O32 E103'
     C                   ON-ERROR
     C                   EVAL      R = 'O32 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     3             S
     C                   Z-ADD     -5            L
     C                   MONITOR
     C                   EVAL      W = %SUBST(F10:S:L)
     C                   EVAL      R = 'F35 OK'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'F35 E100'
     C                   ON-ERROR  00103
     C                   EVAL      R = 'F35 E103'
     C                   ON-ERROR
     C                   EVAL      R = 'F35 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     3             S
     C                   Z-ADD     -5            L
     C                   MONITOR
     C                   EVAL      W = %SUBST(V10:S:L)
     C                   EVAL      R = 'V35 OK'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'V35 E100'
     C                   ON-ERROR  00103
     C                   EVAL      R = 'V35 E103'
     C                   ON-ERROR
     C                   EVAL      R = 'V35 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     3             S
     C                   Z-ADD     -5            L
     C                   MONITOR
     C                   EVAL      %SUBST(F10:S:L) = 'z'
     C                   EVAL      R = 'X35 OK'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'X35 E100'
     C                   ON-ERROR  00103
     C                   EVAL      R = 'X35 E103'
     C                   ON-ERROR
     C                   EVAL      R = 'X35 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   Z-ADD     3             S
     C                   Z-ADD     -5            L
     C                   MONITOR
     C     L             SUBST     F10:S         T
     C                   EVAL      R = 'O35 OK'
     C                   ON-ERROR  00100
     C                   EVAL      R = 'O35 E100'
     C                   ON-ERROR  00103
     C                   EVAL      R = 'O35 E103'
     C                   ON-ERROR
     C                   EVAL      R = 'O35 EOTHER'
     C                   ENDMON
     C     R             DSPLY
     C                   SETON                                        LR
