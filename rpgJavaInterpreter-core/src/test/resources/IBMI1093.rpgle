      * jariko #1093: %DECH: half-adjust, overflow after rounding, character
      * and integer arguments, the width of the result, and FOR from %DECH.
      * Every line run on IBM i (V7R5, CCSID 280).
      * Run by: evaluation/Ibmi1093Test
      * RPG notes: fixed format; D lines declare, C lines are code. %DECH(
      * value : digits : decimals) is %DEC with half-adjust; digits and
      * decimals are constants. 103 is the status of an overflow, 105 of a
      * character value that is not a number. DSPLY is the output the test
      * asserts on, SETON LR ends the program.
     D R               S             52    VARYING
     D P               S             11P 5
     D Z               S              7S 4
     D I               S             10I 0
     D U               S              5U 0
     D C               S             15
     D E               S             10    VARYING
     D LL              C                   CONST(9)
     D DD              C                   3
     D J               S              5P 0
     D N               S              9P 3
     D AR              S              7P 2 DIM(2)
      * Common data: P = 2.34567, Z = -2.3455, I = -7, U = 12, E = ''
     C                   EVAL      P = 2.34567
     C                   EVAL      Z = -2.3455
     C                   EVAL      I = -7
     C                   EVAL      U = 12
      * H1: %DECH(2.345 : 5 : 2))
      *   gives [2.35]
     C                   EVAL      R = 'H1 [' +
     C                             %CHAR(%DECH(2.345 : 5 : 2)) + ']'
     C     R             DSPLY
      * H2: %DECH(-2.345 : 5 : 2))
      *   gives [-2.35]
     C                   EVAL      R = 'H2 [' +
     C                             %CHAR(%DECH(-2.345 : 5 : 2)) + ']'
     C     R             DSPLY
      * H3: %DECH(2.344999 : 5 : 2))
      *   gives [2.34]
     C                   EVAL      R = 'H3 [' +
     C                             %CHAR(%DECH(2.344999 : 5 : 2)) + ']'
     C     R             DSPLY
      * H4: %DECH(2.5 : 3 : 0))
      *   gives [3]
     C                   EVAL      R = 'H4 [' +
     C                             %CHAR(%DECH(2.5 : 3 : 0)) + ']'
     C     R             DSPLY
      * H5: %DECH(-2.5 : 3 : 0))
      *   gives [-3]
     C                   EVAL      R = 'H5 [' +
     C                             %CHAR(%DECH(-2.5 : 3 : 0)) + ']'
     C     R             DSPLY
      * H6: %DECH(0.005 : 3 : 2))
      *   gives [.01]
     C                   EVAL      R = 'H6 [' +
     C                             %CHAR(%DECH(0.005 : 3 : 2)) + ']'
     C     R             DSPLY
      * H7: %DECH(-0.004 : 3 : 2))
      *   gives [.00]
     C                   EVAL      R = 'H7 [' +
     C                             %CHAR(%DECH(-0.004 : 3 : 2)) + ']'
     C     R             DSPLY
      * H8: %DECH(P : 9 : 4))
      *   gives [2.3457]
     C                   EVAL      R = 'H8 [' +
     C                             %CHAR(%DECH(P : 9 : 4)) + ']'
     C     R             DSPLY
      * H9: %DECH(Z : 7 : 3))
      *   gives [-2.346]
     C                   EVAL      R = 'H9 [' +
     C                             %CHAR(%DECH(Z : 7 : 3)) + ']'
     C     R             DSPLY
      * HA: %DECH(I : 5 : 2))
      *   gives [-7.00]
     C                   EVAL      R = 'HA [' +
     C                             %CHAR(%DECH(I : 5 : 2)) + ']'
     C     R             DSPLY
      * HB: %DECH(U : 5 : 0))
      *   gives [12]
     C                   EVAL      R = 'HB [' +
     C                             %CHAR(%DECH(U : 5 : 0)) + ']'
     C     R             DSPLY
      * HD: %DECH(P * 3 : 9 : 1))
      *   gives [7.0]
     C                   EVAL      R = 'HD [' +
     C                             %CHAR(%DECH(P * 3 : 9 : 1)) + ']'
     C     R             DSPLY
      * O1: %DECH(99.995 : 4 : 2))
      *   gives 00103
      * HE removed: digits and decimals must be constants (RNF0328)
     C                   MONITOR
     C                   EVAL      R = 'O1 [' +
     C                             %CHAR(%DECH(99.995 : 4 : 2)) + ']'
     C                   ON-ERROR  103
     C                   EVAL      R = 'O1 00103'
     C                   ON-ERROR  *PROGRAM
     C                   EVAL      R = 'O1 other'
     C                   ENDMON
     C     R             DSPLY
      * O2: %DECH(999.4 : 3 : 0))
      *   gives [999]
     C                   MONITOR
     C                   EVAL      R = 'O2 [' +
     C                             %CHAR(%DECH(999.4 : 3 : 0)) + ']'
     C                   ON-ERROR  103
     C                   EVAL      R = 'O2 00103'
     C                   ON-ERROR  *PROGRAM
     C                   EVAL      R = 'O2 other'
     C                   ENDMON
     C     R             DSPLY
      * O3: %DECH(999.5 : 3 : 0))
      *   gives 00103
     C                   MONITOR
     C                   EVAL      R = 'O3 [' +
     C                             %CHAR(%DECH(999.5 : 3 : 0)) + ']'
     C                   ON-ERROR  103
     C                   EVAL      R = 'O3 00103'
     C                   ON-ERROR  *PROGRAM
     C                   EVAL      R = 'O3 other'
     C                   ENDMON
     C     R             DSPLY
      * O4: %DECH(-99.995 : 4 : 2))
      *   gives 00103
     C                   MONITOR
     C                   EVAL      R = 'O4 [' +
     C                             %CHAR(%DECH(-99.995 : 4 : 2)) + ']'
     C                   ON-ERROR  103
     C                   EVAL      R = 'O4 00103'
     C                   ON-ERROR  *PROGRAM
     C                   EVAL      R = 'O4 other'
     C                   ENDMON
     C     R             DSPLY
      * S1: %DECH(C : 7 : 2))
      *   with C = '12.345' gives [12.35]
     C                   EVAL      C = '12.345'
     C                   MONITOR
     C                   EVAL      R = 'S1 [' +
     C                             %CHAR(%DECH(C : 7 : 2)) + ']'
     C                   ON-ERROR  105
     C                   EVAL      R = 'S1 00105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'S1 00103'
     C                   ON-ERROR  *PROGRAM
     C                   EVAL      R = 'S1 other'
     C                   ENDMON
     C     R             DSPLY
      * S2: %DECH(C : 7 : 2))
      *   with C = '-12.345' gives [-12.35]
     C                   EVAL      C = '-12.345'
     C                   MONITOR
     C                   EVAL      R = 'S2 [' +
     C                             %CHAR(%DECH(C : 7 : 2)) + ']'
     C                   ON-ERROR  105
     C                   EVAL      R = 'S2 00105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'S2 00103'
     C                   ON-ERROR  *PROGRAM
     C                   EVAL      R = 'S2 other'
     C                   ENDMON
     C     R             DSPLY
      * S3: %DECH(C : 7 : 2))
      *   with C = '12.345-' gives [-12.35]
     C                   EVAL      C = '12.345-'
     C                   MONITOR
     C                   EVAL      R = 'S3 [' +
     C                             %CHAR(%DECH(C : 7 : 2)) + ']'
     C                   ON-ERROR  105
     C                   EVAL      R = 'S3 00105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'S3 00103'
     C                   ON-ERROR  *PROGRAM
     C                   EVAL      R = 'S3 other'
     C                   ENDMON
     C     R             DSPLY
      * S4: %DECH(C : 7 : 2))
      *   with C = ' + 1 2.5' gives [12.50]
     C                   EVAL      C = ' + 1 2.5'
     C                   MONITOR
     C                   EVAL      R = 'S4 [' +
     C                             %CHAR(%DECH(C : 7 : 2)) + ']'
     C                   ON-ERROR  105
     C                   EVAL      R = 'S4 00105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'S4 00103'
     C                   ON-ERROR  *PROGRAM
     C                   EVAL      R = 'S4 other'
     C                   ENDMON
     C     R             DSPLY
      * S5: %DECH(C : 7 : 2))
      *   with C = '12,345' gives [12.35]
     C                   EVAL      C = '12,345'
     C                   MONITOR
     C                   EVAL      R = 'S5 [' +
     C                             %CHAR(%DECH(C : 7 : 2)) + ']'
     C                   ON-ERROR  105
     C                   EVAL      R = 'S5 00105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'S5 00103'
     C                   ON-ERROR  *PROGRAM
     C                   EVAL      R = 'S5 other'
     C                   ENDMON
     C     R             DSPLY
      * S6: %DECH(C : 7 : 2))
      *   with C = '.5' gives [.50]
     C                   EVAL      C = '.5'
     C                   MONITOR
     C                   EVAL      R = 'S6 [' +
     C                             %CHAR(%DECH(C : 7 : 2)) + ']'
     C                   ON-ERROR  105
     C                   EVAL      R = 'S6 00105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'S6 00103'
     C                   ON-ERROR  *PROGRAM
     C                   EVAL      R = 'S6 other'
     C                   ENDMON
     C     R             DSPLY
      * S7: %DECH(C : 7 : 2))
      *   with C = 'abc' gives 00105
     C                   EVAL      C = 'abc'
     C                   MONITOR
     C                   EVAL      R = 'S7 [' +
     C                             %CHAR(%DECH(C : 7 : 2)) + ']'
     C                   ON-ERROR  105
     C                   EVAL      R = 'S7 00105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'S7 00103'
     C                   ON-ERROR  *PROGRAM
     C                   EVAL      R = 'S7 other'
     C                   ENDMON
     C     R             DSPLY
      * S8: %DECH(C : 7 : 2))
      *   with C = ' ' gives 00105
     C                   EVAL      C = ' '
     C                   MONITOR
     C                   EVAL      R = 'S8 [' +
     C                             %CHAR(%DECH(C : 7 : 2)) + ']'
     C                   ON-ERROR  105
     C                   EVAL      R = 'S8 00105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'S8 00103'
     C                   ON-ERROR  *PROGRAM
     C                   EVAL      R = 'S8 other'
     C                   ENDMON
     C     R             DSPLY
      * S9: %DECH(C : 7 : 2))
      *   with C = '1.9999999999' gives [2.00]
     C                   EVAL      C = '1.9999999999'
     C                   MONITOR
     C                   EVAL      R = 'S9 [' +
     C                             %CHAR(%DECH(C : 7 : 2)) + ']'
     C                   ON-ERROR  105
     C                   EVAL      R = 'S9 00105'
     C                   ON-ERROR  103
     C                   EVAL      R = 'S9 00103'
     C                   ON-ERROR  *PROGRAM
     C                   EVAL      R = 'S9 other'
     C                   ENDMON
     C     R             DSPLY
      * SA: %DECH(E : 5 : 2))
      *   gives 00105
     C                   EVAL      E = ''
     C                   MONITOR
     C                   EVAL      R = 'SA [' +
     C                             %CHAR(%DECH(E : 5 : 2)) + ']'
     C                   ON-ERROR  105
     C                   EVAL      R = 'SA 00105'
     C                   ON-ERROR  *PROGRAM
     C                   EVAL      R = 'SA other'
     C                   ENDMON
     C     R             DSPLY
      * W1: %DECH(P : 7 : 2) : 'X')
      *   gives [0000235]
     C                   EVAL      R = 'W1 [' +
     C                             %EDITC(%DECH(P : 7 : 2) : 'X') + ']'
     C     R             DSPLY
      * W2: %LEN(%DECH(P : 7 : 2)))
      *   gives [7]
     C                   EVAL      R = 'W2 [' +
     C                             %CHAR(%LEN(%DECH(P : 7 : 2))) + ']'
     C     R             DSPLY
      * W4: %DECH(2.345 : 5 : 2) : 'X')
      *   gives [00235]
     C                   EVAL      R = 'W4 [' +
     C                             %EDITC(%DECH(2.345 : 5 : 2) : 'X') + ']'
     C     R             DSPLY
      * W8: %DECH(P : 7 : 2) : 'J')
      *   gives [     2.35 ]
     C                   EVAL      R = 'W8 [' +
     C                             %EDITC(%DECH(P : 7 : 2) : 'J') + ']'
     C     R             DSPLY
      * W9: %DECH(P : 7 : 2)
      *   gives [2.350]
     C                   EVAL      N = %DECH(P : 7 : 2)
     C                   EVAL      R = 'W9 [' +
     C                             %CHAR(N) + ']'
     C     R             DSPLY
      * WA: %DECH(P : 7 : 2)
      *   gives [2.352.35]
     C                   EVAL      AR = %DECH(P : 7 : 2)
     C                   EVAL      R = 'WA [' +
     C                             %CHAR(AR(1)) + %CHAR(AR(2)) + ']'
     C     R             DSPLY
      * WB: %DECH(P : LL : DD))
      *   gives [2.346]
     C                   EVAL      R = 'WB [' +
     C                             %CHAR(%DECH(P : LL : DD)) + ']'
     C     R             DSPLY
      * WC: %LEN(%DECH(P : LL : DD)))
      *   gives [9]
     C                   EVAL      R = 'WC [' +
     C                             %CHAR(%LEN(%DECH(P : LL : DD))) + ']'
     C     R             DSPLY
      * WD: %LEN(%DECH(2.345 : 5 : 2)))
      *   gives [5]
     C                   EVAL      R = 'WD [' +
     C                             %CHAR(%LEN(%DECH(2.345 : 5 : 2))) + ']'
     C     R             DSPLY
      * WG: %DECH(P : 7 : 0) : 'X')
      *   gives [0000002]
     C                   EVAL      R = 'WG [' +
     C                             %EDITC(%DECH(P : 7 : 0) : 'X') + ']'
     C     R             DSPLY
      * X1: %DECH(C : 9 : 0) TO 5
      *   with C = '2.5' gives 345
     C                   EVAL      C = '2.5'
     C                   EVAL      R = 'X1 '
     C                   FOR       J = %DECH(C : 9 : 0) TO 5
     C                   EVAL      R = R + %CHAR(J)
     C                   ENDFOR
     C     R             DSPLY
     C                   SETON                                        LR
