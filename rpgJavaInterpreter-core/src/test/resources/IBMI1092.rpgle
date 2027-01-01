      * jariko #1092: %CHECKR: result, start, empty strings, array elements
      * and status 100. Every line run on IBM i (V7R5, CCSID 280).
      * Run by: evaluation/Ibmi1092Test
      * RPG notes: fixed format; D lines declare, C lines are code. %CHECKR(
      * characters : string : start) is the last position of string, from
      * start back to 1, whose character is not one of characters, 0 if none.
      * DSPLY is the output the test asserts on, SETON LR ends the program.
     D R               S             60    VARYING
     D N               S              5S 0
     D V               S             20    VARYING
     D E               S             10    VARYING
     D C10             S             10
     D C3              S              3
     D POS             S              3P 0 DIM(2)
     D AR              S              3    DIM(2)
     D I               S              3P 0
     D BIG             S             11P 0
      * Common data: C10 = 'abc', C3 = 'c', V = 'abab  ', E = ''
     C                   EVAL      C10 = 'abc'
     C                   EVAL      C3 = 'c'
     C                   EVAL      V = 'abab  '
     C                   EVAL      E = ''
     C                   EVAL      POS(1) = 3
     C                   EVAL      AR(1) = 'ab'
     C                   EVAL      AR(2) = 'xab'
      * C1: %CHECKR('0123456789' : '12a45')
      *   gives 3
     C                   EVAL      N = %CHECKR('0123456789' : '12a45')
     C                   EVAL      R = 'C1 ' + %CHAR(N)
     C     R             DSPLY
      * C2: %CHECKR('ab' : 'abab')
      *   gives 0
     C                   EVAL      N = %CHECKR('ab' : 'abab')
     C                   EVAL      R = 'C2 ' + %CHAR(N)
     C     R             DSPLY
      * C3: %CHECKR(' ' : C10)
      *   gives 3
     C                   EVAL      N = %CHECKR(' ' : C10)
     C                   EVAL      R = 'C3 ' + %CHAR(N)
     C     R             DSPLY
      * C4: %CHECKR('x' : C10)
      *   gives 10
     C                   EVAL      N = %CHECKR('x' : C10)
     C                   EVAL      R = 'C4 ' + %CHAR(N)
     C     R             DSPLY
      * C5: %CHECKR('a' : 'abaab' : 3)
      *   gives 2
     C                   EVAL      N = %CHECKR('a' : 'abaab' : 3)
     C                   EVAL      R = 'C5 ' + %CHAR(N)
     C     R             DSPLY
      * C6: %CHECKR('b' : 'abaab' : 5)
      *   gives 4
     C                   EVAL      N = %CHECKR('b' : 'abaab' : 5)
     C                   EVAL      R = 'C6 ' + %CHAR(N)
     C     R             DSPLY
      * C7: %CHECKR('a' : 'abaab' : 1)
      *   gives 0
     C                   EVAL      N = %CHECKR('a' : 'abaab' : 1)
     C                   EVAL      R = 'C7 ' + %CHAR(N)
     C     R             DSPLY
      * C8: %CHECKR('ab' : V)
      *   gives 6
     C                   EVAL      N = %CHECKR('ab' : V)
     C                   EVAL      R = 'C8 ' + %CHAR(N)
     C     R             DSPLY
      * C9: %CHECKR(E : 'abc')
      *   gives 3
     C                   EVAL      N = %CHECKR(E : 'abc')
     C                   EVAL      R = 'C9 ' + %CHAR(N)
     C     R             DSPLY
      * CA: %CHECKR(E : 'abc' : 2)
      *   gives 2
     C                   EVAL      N = %CHECKR(E : 'abc' : 2)
     C                   EVAL      R = 'CA ' + %CHAR(N)
     C     R             DSPLY
      * CB: %CHECKR('a' : E)
      *   gives 0
     C                   EVAL      N = %CHECKR('a' : E)
     C                   EVAL      R = 'CB ' + %CHAR(N)
     C     R             DSPLY
      * CD: %CHECKR(C3 : 'ccxc  ')
      *   gives 3
     C                   EVAL      N = %CHECKR(C3 : 'ccxc  ')
     C                   EVAL      R = 'CD ' + %CHAR(N)
     C     R             DSPLY
      * CE: %CHECKR('àè' : 'aàè')
      *   gives 1
     C                   EVAL      N = %CHECKR('àè' : 'aàè')
     C                   EVAL      R = 'CE ' + %CHAR(N)
     C     R             DSPLY
      * CF: %CHECKR(AR(1) : AR(2) : POS(1))
      *   gives 1
     C                   EVAL      N = %CHECKR(AR(1) : AR(2) : POS(1))
     C                   EVAL      R = 'CF ' + %CHAR(N)
     C     R             DSPLY
      * CG: %CHECKR('a' : 'A')
      *   gives 1
     C                   EVAL      N = %CHECKR('a' : 'A')
     C                   EVAL      R = 'CG ' + %CHAR(N)
     C     R             DSPLY
      * CH: %SUBST('abc   ' : 1 : %CHECKR(' ' : 'abc   ')) + '|'
      *   gives abc|
     C                   EVAL      V = %SUBST('abc   ' : 1 :
     C                             %CHECKR(' ' : 'abc   ')) + '|'
     C                   EVAL      R = 'CH ' + V
     C     R             DSPLY
      * CC: %CHECKR('a' : E : I)
      *   with I = 1 gives 00100
     C                   EVAL      I = 1
     C                   MONITOR
     C                   EVAL      N = %CHECKR('a' : E : I)
     C                   EVAL      R = 'CC ' + %CHAR(N)
     C                   ON-ERROR  100
     C                   EVAL      R = 'CC 00100'
     C                   ON-ERROR  *PROGRAM
     C                   EVAL      R = 'CC other'
     C                   ENDMON
     C     R             DSPLY
      * E1: %CHECKR('a' : 'abaab' : I)
      *   with I = 0 gives 00100
     C                   EVAL      I = 0
     C                   MONITOR
     C                   EVAL      N = %CHECKR('a' : 'abaab' : I)
     C                   EVAL      R = 'E1 ' + %CHAR(N)
     C                   ON-ERROR  100
     C                   EVAL      R = 'E1 00100'
     C                   ON-ERROR  *PROGRAM
     C                   EVAL      R = 'E1 other'
     C                   ENDMON
     C     R             DSPLY
      * E2: %CHECKR('a' : 'abaab' : I)
      *   with I = -1 gives 00100
     C                   EVAL      I = -1
     C                   MONITOR
     C                   EVAL      N = %CHECKR('a' : 'abaab' : I)
     C                   EVAL      R = 'E2 ' + %CHAR(N)
     C                   ON-ERROR  100
     C                   EVAL      R = 'E2 00100'
     C                   ON-ERROR  *PROGRAM
     C                   EVAL      R = 'E2 other'
     C                   ENDMON
     C     R             DSPLY
      * E3: %CHECKR('a' : 'abaab' : I)
      *   with I = 5 gives 5
     C                   EVAL      I = 5
     C                   MONITOR
     C                   EVAL      N = %CHECKR('a' : 'abaab' : I)
     C                   EVAL      R = 'E3 ' + %CHAR(N)
     C                   ON-ERROR  100
     C                   EVAL      R = 'E3 00100'
     C                   ON-ERROR  *PROGRAM
     C                   EVAL      R = 'E3 other'
     C                   ENDMON
     C     R             DSPLY
      * E4: %CHECKR('a' : 'abaab' : I)
      *   with I = 6 gives 00100
     C                   EVAL      I = 6
     C                   MONITOR
     C                   EVAL      N = %CHECKR('a' : 'abaab' : I)
     C                   EVAL      R = 'E4 ' + %CHAR(N)
     C                   ON-ERROR  100
     C                   EVAL      R = 'E4 00100'
     C                   ON-ERROR  *PROGRAM
     C                   EVAL      R = 'E4 other'
     C                   ENDMON
     C     R             DSPLY
      * E5: %CHECKR('a' : E : I)
      *   with I = 2 gives 00100
     C                   EVAL      I = 2
     C                   MONITOR
     C                   EVAL      N = %CHECKR('a' : E : I)
     C                   EVAL      R = 'E5 ' + %CHAR(N)
     C                   ON-ERROR  100
     C                   EVAL      R = 'E5 00100'
     C                   ON-ERROR  *PROGRAM
     C                   EVAL      R = 'E5 other'
     C                   ENDMON
     C     R             DSPLY
      * E6: %CHECKR('a' : 'abaab' : BIG)
      *   with BIG = 4294967297 gives 00100
     C                   EVAL      BIG = 4294967297
     C                   MONITOR
     C                   EVAL      N = %CHECKR('a' : 'abaab' : BIG)
     C                   EVAL      R = 'E6 ' + %CHAR(N)
     C                   ON-ERROR  100
     C                   EVAL      R = 'E6 00100'
     C                   ON-ERROR  *PROGRAM
     C                   EVAL      R = 'E6 other'
     C                   ENDMON
     C     R             DSPLY
     C                   SETON                                        LR
