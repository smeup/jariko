      * jariko #1091: %SCANRPL: matches, start and length, status 100, and
      * the result inside other expressions. Every line run on IBM i
      * (V7R5, CCSID 280).
      * Run by: evaluation/Ibmi1091Test
      * RPG notes: fixed format; D lines declare, C lines are code; an
      * expression goes on in column 36 of the next line. %SCANRPL(search :
      * replacement : source : start : length) replaces every match lying
      * inside start and length. DSPLY is the output the test asserts on,
      * SETON LR ends the program.
     D R               S             60    VARYING
     D V               S             40    VARYING
     D V5              S              5    VARYING
     D W               S             10    VARYING
     D E               S             10    VARYING
     D C10             S             10
     D C3              S              3
     D POS             S              3P 0 DIM(2)
     D AR              S              3    VARYING DIM(2)
     D I               S              3P 0
     D J               S              3P 0
     D BIG             S             11P 0
      * Common data: W = C10 = 'banana', C3 = 'a', E = '', AR = 'an' 'AN'
     C                   EVAL      C10 = 'banana'
     C                   EVAL      C3 = 'a'
     C                   EVAL      W = 'banana'
     C                   EVAL      E = ''
     C                   EVAL      POS(1) = 3
     C                   EVAL      POS(2) = 2
     C                   EVAL      AR(1) = 'an'
     C                   EVAL      AR(2) = 'AN'
      * S1: %SCANRPL('a' : 'xx' : 'banana')
      *   gives [bxxnxxnxx/9]
     C                   EVAL      V = %SCANRPL('a' : 'xx' : 'banana')
     C                   EVAL      R = 'S1 [' + V + '/'
     C                   EVAL      R = R + %CHAR(%LEN(V)) + ']'
     C     R             DSPLY
      * S2: %SCANRPL('a' : '' : 'banana')
      *   gives [bnn/3]
     C                   EVAL      V = %SCANRPL('a' : '' : 'banana')
     C                   EVAL      R = 'S2 [' + V + '/'
     C                   EVAL      R = R + %CHAR(%LEN(V)) + ']'
     C     R             DSPLY
      * S3: %SCANRPL('a' : 'o' : 'banana' : 3 : 2)
      *   gives [banona/6]
     C                   EVAL      V = %SCANRPL('a' : 'o' : 'banana' : 3 : 2)
     C                   EVAL      R = 'S3 [' + V + '/'
     C                   EVAL      R = R + %CHAR(%LEN(V)) + ']'
     C     R             DSPLY
      * S4: %SCANRPL('z' : 'q' : W)
      *   gives [banana/6]
     C                   EVAL      V = %SCANRPL('z' : 'q' : W)
     C                   EVAL      R = 'S4 [' + V + '/'
     C                   EVAL      R = R + %CHAR(%LEN(V)) + ']'
     C     R             DSPLY
      * S5: %SCANRPL('aa' : 'b' : 'aaaa')
      *   gives [bb/2]
     C                   EVAL      V = %SCANRPL('aa' : 'b' : 'aaaa')
     C                   EVAL      R = 'S5 [' + V + '/'
     C                   EVAL      R = R + %CHAR(%LEN(V)) + ']'
     C     R             DSPLY
      * S6: %SCANRPL('aa' : 'b' : 'aaa')
      *   gives [ba/2]
     C                   EVAL      V = %SCANRPL('aa' : 'b' : 'aaa')
     C                   EVAL      R = 'S6 [' + V + '/'
     C                   EVAL      R = R + %CHAR(%LEN(V)) + ']'
     C     R             DSPLY
      * S7: %SCANRPL('a' : 'aa' : 'aba')
      *   gives [aabaa/5]
     C                   EVAL      V = %SCANRPL('a' : 'aa' : 'aba')
     C                   EVAL      R = 'S7 [' + V + '/'
     C                   EVAL      R = R + %CHAR(%LEN(V)) + ']'
     C     R             DSPLY
      * S8: %SCANRPL('a' : 'o' : C10)
      *   gives [bonono    /10]
     C                   EVAL      V = %SCANRPL('a' : 'o' : C10)
     C                   EVAL      R = 'S8 [' + V + '/'
     C                   EVAL      R = R + %CHAR(%LEN(V)) + ']'
     C     R             DSPLY
      * S9: %SCANRPL(' ' : '_' : C10)
      *   gives [banana____/10]
     C                   EVAL      V = %SCANRPL(' ' : '_' : C10)
     C                   EVAL      R = 'S9 [' + V + '/'
     C                   EVAL      R = R + %CHAR(%LEN(V)) + ']'
     C     R             DSPLY
      * SA: %SCANRPL('a' : 'o' : W : 3)
      *   gives [banono/6]
     C                   EVAL      V = %SCANRPL('a' : 'o' : W : 3)
     C                   EVAL      R = 'SA [' + V + '/'
     C                   EVAL      R = R + %CHAR(%LEN(V)) + ']'
     C     R             DSPLY
      * SB: %SCANRPL('na' : 'X' : W : 3 : 3)
      *   gives [baXna/5]
     C                   EVAL      V = %SCANRPL('na' : 'X' : W : 3 : 3)
     C                   EVAL      R = 'SB [' + V + '/'
     C                   EVAL      R = R + %CHAR(%LEN(V)) + ']'
     C     R             DSPLY
      * SC: %SCANRPL('na' : 'X' : W : 1 : 3)
      *   gives [banana/6]
     C                   EVAL      V = %SCANRPL('na' : 'X' : W : 1 : 3)
     C                   EVAL      R = 'SC [' + V + '/'
     C                   EVAL      R = R + %CHAR(%LEN(V)) + ']'
     C     R             DSPLY
      * SD: %SCANRPL('an' : 'X' : W : 3)
      *   gives [banXa/5]
     C                   EVAL      V = %SCANRPL('an' : 'X' : W : 3)
     C                   EVAL      R = 'SD [' + V + '/'
     C                   EVAL      R = R + %CHAR(%LEN(V)) + ']'
     C     R             DSPLY
      * SE: %SCANRPL('a' : 'o' : E)
      *   gives [/0]
     C                   EVAL      V = %SCANRPL('a' : 'o' : E)
     C                   EVAL      R = 'SE [' + V + '/'
     C                   EVAL      R = R + %CHAR(%LEN(V)) + ']'
     C     R             DSPLY
      * SF: %SCANRPL('bananas' : 'X' : W)
      *   gives [banana/6]
     C                   EVAL      V = %SCANRPL('bananas' : 'X' : W)
     C                   EVAL      R = 'SF [' + V + '/'
     C                   EVAL      R = R + %CHAR(%LEN(V)) + ']'
     C     R             DSPLY
      * SG: %SCANRPL('A' : 'o' : W)
      *   gives [banana/6]
     C                   EVAL      V = %SCANRPL('A' : 'o' : W)
     C                   EVAL      R = 'SG [' + V + '/'
     C                   EVAL      R = R + %CHAR(%LEN(V)) + ']'
     C     R             DSPLY
      * SH: %SCANRPL('a' : 'o' : W : 3 : 0)
      *   gives [banana/6]
     C                   EVAL      V = %SCANRPL('a' : 'o' : W : 3 : 0)
     C                   EVAL      R = 'SH [' + V + '/'
     C                   EVAL      R = R + %CHAR(%LEN(V)) + ']'
     C     R             DSPLY
      * SI: %SCANRPL(C3 : 'o' : C10)
      *   gives [banano  /8]
     C                   EVAL      V = %SCANRPL(C3 : 'o' : C10)
     C                   EVAL      R = 'SI [' + V + '/'
     C                   EVAL      R = R + %CHAR(%LEN(V)) + ']'
     C     R             DSPLY
      * SJ: %SCANRPL('a' : C3 : W)
      *   gives [ba  na  na  /12]
     C                   EVAL      V = %SCANRPL('a' : C3 : W)
     C                   EVAL      R = 'SJ [' + V + '/'
     C                   EVAL      R = R + %CHAR(%LEN(V)) + ']'
     C     R             DSPLY
      * SK: %SCANRPL('banana' : '' : W)
      *   gives [/0]
     C                   EVAL      V = %SCANRPL('banana' : '' : W)
     C                   EVAL      R = 'SK [' + V + '/'
     C                   EVAL      R = R + %CHAR(%LEN(V)) + ']'
     C     R             DSPLY
      * SL: %SCANRPL(AR(1) : AR(2) : W : POS(2) : POS(1))
      *   gives [bANana/6]
     C                   EVAL      V =
     C                             %SCANRPL(AR(1) : AR(2) : W : POS(2) :
     C                             POS(1))
     C                   EVAL      R = 'SL [' + V + '/'
     C                   EVAL      R = R + %CHAR(%LEN(V)) + ']'
     C     R             DSPLY
      * SM: %SCANRPL('a' : 'xx' : W)
      *   gives [bxxnx]
     C                   EVAL      V5 = %SCANRPL('a' : 'xx' : W)
     C                   EVAL      R = 'SM [' + V5 + ']'
     C     R             DSPLY
      * SN: %REPLACE('z' : %SCANRPL('a' : 'xxx' : W) : 1 : 1)
      *   gives [zxxxnxxxnxxx/12]
     C                   EVAL      V =
     C                             %REPLACE('z' : %SCANRPL('a' : 'xxx' : W) : 1
     C                             : 1)
     C                   EVAL      R = 'SN [' + V + '/'
     C                   EVAL      R = R + %CHAR(%LEN(V)) + ']'
     C     R             DSPLY
      * SO: %TRIM(%SCANRPL('a' : ' ' : W)) + '|'
      *   gives [b n n|/6]
     C                   EVAL      V = %TRIM(%SCANRPL('a' : ' ' : W)) + '|'
     C                   EVAL      R = 'SO [' + V + '/'
     C                   EVAL      R = R + %CHAR(%LEN(V)) + ']'
     C     R             DSPLY
      * SP: %SUBST(%SCANRPL('a' : 'xxxx' : W) : 10)
      *   gives [xnxxxx/6]
     C                   EVAL      V = %SUBST(%SCANRPL('a' : 'xxxx' : W) : 10)
     C                   EVAL      R = 'SP [' + V + '/'
     C                   EVAL      R = R + %CHAR(%LEN(V)) + ']'
     C     R             DSPLY
      * SQ: %SCANRPL('x' : 'y' : %SCANRPL('a' : 'x' : W))
      *   gives [bynyny/6]
     C                   EVAL      V =
     C                             %SCANRPL('x' : 'y' : %SCANRPL('a' : 'x' :
     C                             W))
     C                   EVAL      R = 'SQ [' + V + '/'
     C                   EVAL      R = R + %CHAR(%LEN(V)) + ']'
     C     R             DSPLY
      * SR: %SCANRPL('a' : '' : W) = 'bnn'
      *   gives yes
     C                   EVAL      R = 'SR no'
     C                   IF        %SCANRPL('a' : '' : W) = 'bnn'
     C                   EVAL      R = 'SR yes'
     C                   ENDIF
     C     R             DSPLY
      * SS: %CHAR(%LEN(%SCANRPL('a' : 'xx' : W)))
      *   gives 9
     C                   EVAL      R =
     C                             'SS ' + %CHAR(%LEN(%SCANRPL('a' : 'xx' :
     C                             W)))
     C     R             DSPLY
      * E1: %SCANRPL('a' : 'o' : W : I)
      *   with I = 0 gives 00100
     C                   EVAL      I = 0
     C                   MONITOR
     C                   EVAL      V = %SCANRPL('a' : 'o' : W : I)
     C                   EVAL      R = 'E1 [' + V + ']'
     C                   ON-ERROR  100
     C                   EVAL      R = 'E1 00100'
     C                   ON-ERROR  *PROGRAM
     C                   EVAL      R = 'E1 other'
     C                   ENDMON
     C     R             DSPLY
      * E2: %SCANRPL('a' : 'o' : W : I)
      *   with I = -1 gives 00100
     C                   EVAL      I = -1
     C                   MONITOR
     C                   EVAL      V = %SCANRPL('a' : 'o' : W : I)
     C                   EVAL      R = 'E2 [' + V + ']'
     C                   ON-ERROR  100
     C                   EVAL      R = 'E2 00100'
     C                   ON-ERROR  *PROGRAM
     C                   EVAL      R = 'E2 other'
     C                   ENDMON
     C     R             DSPLY
      * E3: %SCANRPL('a' : 'o' : W : I)
      *   with I = 6 gives [banano]
     C                   EVAL      I = 6
     C                   MONITOR
     C                   EVAL      V = %SCANRPL('a' : 'o' : W : I)
     C                   EVAL      R = 'E3 [' + V + ']'
     C                   ON-ERROR  100
     C                   EVAL      R = 'E3 00100'
     C                   ON-ERROR  *PROGRAM
     C                   EVAL      R = 'E3 other'
     C                   ENDMON
     C     R             DSPLY
      * E4: %SCANRPL('a' : 'o' : W : I)
      *   with I = 7 gives 00100
     C                   EVAL      I = 7
     C                   MONITOR
     C                   EVAL      V = %SCANRPL('a' : 'o' : W : I)
     C                   EVAL      R = 'E4 [' + V + ']'
     C                   ON-ERROR  100
     C                   EVAL      R = 'E4 00100'
     C                   ON-ERROR  *PROGRAM
     C                   EVAL      R = 'E4 other'
     C                   ENDMON
     C     R             DSPLY
      * E5: %SCANRPL('a' : 'o' : W : I : J)
      *   with I = 3, J = 4 gives [banono]
     C                   EVAL      I = 3
     C                   EVAL      J = 4
     C                   MONITOR
     C                   EVAL      V = %SCANRPL('a' : 'o' : W : I : J)
     C                   EVAL      R = 'E5 [' + V + ']'
     C                   ON-ERROR  100
     C                   EVAL      R = 'E5 00100'
     C                   ON-ERROR  *PROGRAM
     C                   EVAL      R = 'E5 other'
     C                   ENDMON
     C     R             DSPLY
      * E6: %SCANRPL('a' : 'o' : W : I : J)
      *   with I = 3, J = 5 gives 00100
     C                   EVAL      I = 3
     C                   EVAL      J = 5
     C                   MONITOR
     C                   EVAL      V = %SCANRPL('a' : 'o' : W : I : J)
     C                   EVAL      R = 'E6 [' + V + ']'
     C                   ON-ERROR  100
     C                   EVAL      R = 'E6 00100'
     C                   ON-ERROR  *PROGRAM
     C                   EVAL      R = 'E6 other'
     C                   ENDMON
     C     R             DSPLY
      * E7: %SCANRPL('a' : 'o' : W : I : J)
      *   with I = 3, J = -1 gives 00100
     C                   EVAL      I = 3
     C                   EVAL      J = -1
     C                   MONITOR
     C                   EVAL      V = %SCANRPL('a' : 'o' : W : I : J)
     C                   EVAL      R = 'E7 [' + V + ']'
     C                   ON-ERROR  100
     C                   EVAL      R = 'E7 00100'
     C                   ON-ERROR  *PROGRAM
     C                   EVAL      R = 'E7 other'
     C                   ENDMON
     C     R             DSPLY
      * E8: %SCANRPL('a' : 'o' : E : I)
      *   with I = 1 gives []
     C                   EVAL      I = 1
     C                   MONITOR
     C                   EVAL      V = %SCANRPL('a' : 'o' : E : I)
     C                   EVAL      R = 'E8 [' + V + ']'
     C                   ON-ERROR  100
     C                   EVAL      R = 'E8 00100'
     C                   ON-ERROR  *PROGRAM
     C                   EVAL      R = 'E8 other'
     C                   ENDMON
     C     R             DSPLY
      * E9: %SCANRPL('a' : 'o' : E : I)
      *   with I = 2 gives 00100
     C                   EVAL      I = 2
     C                   MONITOR
     C                   EVAL      V = %SCANRPL('a' : 'o' : E : I)
     C                   EVAL      R = 'E9 [' + V + ']'
     C                   ON-ERROR  100
     C                   EVAL      R = 'E9 00100'
     C                   ON-ERROR  *PROGRAM
     C                   EVAL      R = 'E9 other'
     C                   ENDMON
     C     R             DSPLY
      * EA: %SCANRPL(E : 'o' : W : I)
      *   with I = 1 gives 00100
     C                   EVAL      I = 1
     C                   MONITOR
     C                   EVAL      V = %SCANRPL(E : 'o' : W : I)
     C                   EVAL      R = 'EA [' + V + ']'
     C                   ON-ERROR  100
     C                   EVAL      R = 'EA 00100'
     C                   ON-ERROR  *PROGRAM
     C                   EVAL      R = 'EA other'
     C                   ENDMON
     C     R             DSPLY
      * EB: %SCANRPL('a' : 'o' : W : BIG)
      *   gives 00100
     C                   EVAL      BIG = 4294967297
     C                   MONITOR
     C                   EVAL      V = %SCANRPL('a' : 'o' : W : BIG)
     C                   EVAL      R = 'EB [' + V + ']'
     C                   ON-ERROR  100
     C                   EVAL      R = 'EB 00100'
     C                   ENDMON
     C     R             DSPLY
      * EC: %SCANRPL('a' : 'o' : W : 1 : BIG)
      *   gives 00100
     C                   EVAL      BIG = 4294967296
     C                   MONITOR
     C                   EVAL      V = %SCANRPL('a' : 'o' : W : 1 : BIG)
     C                   EVAL      R = 'EC [' + V + ']'
     C                   ON-ERROR  100
     C                   EVAL      R = 'EC 00100'
     C                   ENDMON
     C     R             DSPLY
     C                   SETON                                        LR
