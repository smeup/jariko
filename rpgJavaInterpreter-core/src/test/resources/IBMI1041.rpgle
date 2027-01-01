      * jariko #1041: EVAL %LEN(V) = n sets the current length of a VARYING
      * field, which stays VARYING. A longer length adds blanks. Every line
      * run on IBM i (V7R5, CCSID 280): the value in brackets and %LEN.
      * E1 is a length over the declared one (00115), E2 a negative one
      * (00103): V keeps its value.
      * Run by: evaluation/Ibmi1041Test
      * RPG notes: fixed format; D lines declare, C lines are code. MONITOR
      * ... ON-ERROR catches an error. DSPLY is the output the test asserts
      * on, SETON LR ends the program.
     D MSG             S             52    VARYING
     D V               S             10    VARYING
     D W               S             10    VARYING INZ('wxyz')
     D L               S              5    VARYING(4)
     D A               S              5    VARYING DIM(3)
     D DS              DS
     D  VS                            6    VARYING
     D  F                             2    INZ('ff')
     D Q               DS                  QUALIFIED
     D  V                             6    VARYING
     D N               S              3P 0
      * L1: [ab] 2
     C                   EVAL      V = 'abcde'
     C                   EVAL      %LEN(V) = 2
     C                   EVAL      MSG = 'L1 [' + V + '] '
     C                   EVAL      MSG = MSG + %CHAR(%LEN(V))
     C     MSG           DSPLY
      * L2: [ab  ] 4
     C                   EVAL      %LEN(V) = 4
     C                   EVAL      MSG = 'L2 [' + V + '] '
     C                   EVAL      MSG = MSG + %CHAR(%LEN(V))
     C     MSG           DSPLY
      * L3: [abcdefgh] 8
     C                   EVAL      V = 'abcdefgh'
     C                   EVAL      MSG = 'L3 [' + V + '] '
     C                   EVAL      MSG = MSG + %CHAR(%LEN(V))
     C     MSG           DSPLY
      * L4: [xy] 2
     C                   EVAL      V = 'xy'
     C                   EVAL      MSG = 'L4 [' + V + '] '
     C                   EVAL      MSG = MSG + %CHAR(%LEN(V))
     C     MSG           DSPLY
      * L5: [] 0
     C                   EVAL      %LEN(V) = 0
     C                   EVAL      MSG = 'L5 [' + V + '] '
     C                   EVAL      MSG = MSG + %CHAR(%LEN(V))
     C     MSG           DSPLY
      * L6: [          ] 10
     C                   EVAL      %LEN(V) = 10
     C                   EVAL      MSG = 'L6 [' + V + '] '
     C                   EVAL      MSG = MSG + %CHAR(%LEN(V))
     C     MSG           DSPLY
      * L7: [wx] 2
     C                   EVAL      %LEN(W) = 2
     C                   EVAL      MSG = 'L7 [' + W + '] '
     C                   EVAL      MSG = MSG + %CHAR(%LEN(W))
     C     MSG           DSPLY
      * L8: [wx    ] 6
     C                   EVAL      %LEN(W) = 6
     C                   EVAL      MSG = 'L8 [' + W + '] '
     C                   EVAL      MSG = MSG + %CHAR(%LEN(W))
     C     MSG           DSPLY
      * L9: [   ] 3
     C                   EVAL      %LEN(L) = 3
     C                   EVAL      MSG = 'L9 [' + L + '] '
     C                   EVAL      MSG = MSG + %CHAR(%LEN(L))
     C     MSG           DSPLY
      * LA: [t] 1
     C                   EVAL      A(1) = 'one'
     C                   EVAL      A(2) = 'two'
     C                   EVAL      A(3) = 'six'
     C                   EVAL      %LEN(A(2)) = 1
     C                   EVAL      MSG = 'LA [' + A(2) + '] '
     C                   EVAL      MSG = MSG + %CHAR(%LEN(A(2)))
     C     MSG           DSPLY
      * LB: [t    ] 5
     C                   EVAL      %LEN(A(2)) = 5
     C                   EVAL      MSG = 'LB [' + A(2) + '] '
     C                   EVAL      MSG = MSG + %CHAR(%LEN(A(2)))
     C     MSG           DSPLY
      * LC: [one] 3
     C                   EVAL      MSG = 'LC [' + A(1) + '] '
     C                   EVAL      MSG = MSG + %CHAR(%LEN(A(1)))
     C     MSG           DSPLY
      * LD: [six] 3
     C                   EVAL      MSG = 'LD [' + A(3) + '] '
     C                   EVAL      MSG = MSG + %CHAR(%LEN(A(3)))
     C     MSG           DSPLY
      * LE: [abc] 3
     C                   EVAL      VS = 'abcdef'
     C                   EVAL      %LEN(VS) = 3
     C                   EVAL      MSG = 'LE [' + VS + '] '
     C                   EVAL      MSG = MSG + %CHAR(%LEN(VS))
     C     MSG           DSPLY
      * LF: [abc  ] 5
     C                   EVAL      %LEN(VS) = 5
     C                   EVAL      MSG = 'LF [' + VS + '] '
     C                   EVAL      MSG = MSG + %CHAR(%LEN(VS))
     C     MSG           DSPLY
      * LG: [ff]
     C                   EVAL      MSG = 'LG [' + F + ']'
     C     MSG           DSPLY
      * LH: [qu] 2
     C                   EVAL      Q.V = 'qual'
     C                   EVAL      %LEN(Q.V) = 2
     C                   EVAL      MSG = 'LH [' + Q.V + '] '
     C                   EVAL      MSG = MSG + %CHAR(%LEN(Q.V))
     C     MSG           DSPLY
      * LI: [abc  ] 5
     C                   EVAL      V = 'abc'
     C                   EVAL      %LEN(V) = %LEN(V) + 2
     C                   EVAL      MSG = 'LI [' + V + '] '
     C                   EVAL      MSG = MSG + %CHAR(%LEN(V))
     C     MSG           DSPLY
      * LJ: [abc    ] 7
     C                   EVAL      N = 7
     C                   EVAL      %LEN(V) = N
     C                   EVAL      MSG = 'LJ [' + V + '] '
     C                   EVAL      MSG = MSG + %CHAR(%LEN(V))
     C     MSG           DSPLY
      * E1: 00115 [abc] 3
     C                   EVAL      V = 'abc'
     C                   EVAL      N = 11
     C                   MONITOR
     C                   EVAL      %LEN(V) = N
     C                   EVAL      MSG = 'E1 [' + V + '] '
     C                   EVAL      MSG = MSG + %CHAR(%LEN(V))
     C     MSG           DSPLY
     C                   ON-ERROR  00115
     C                   EVAL      MSG = 'E1 00115 [' + V + '] '
     C                   EVAL      MSG = MSG + %CHAR(%LEN(V))
     C     MSG           DSPLY
      * E2: 00103 [abc] 3
     C                   ENDMON
     C                   EVAL      V = 'abc'
     C                   EVAL      N = -1
     C                   MONITOR
     C                   EVAL      %LEN(V) = N
     C                   EVAL      MSG = 'E2 [' + V + '] '
     C                   EVAL      MSG = MSG + %CHAR(%LEN(V))
     C     MSG           DSPLY
     C                   ON-ERROR  00103
     C                   EVAL      MSG = 'E2 00103 [' + V + '] '
     C                   EVAL      MSG = MSG + %CHAR(%LEN(V))
     C     MSG           DSPLY
     C                   ENDMON
     C                   SETON                                        LR
