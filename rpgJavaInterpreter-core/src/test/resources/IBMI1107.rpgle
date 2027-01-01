      * jariko #1107: DIV with a quotient too large for the result field,
      * and the MVR after it. Every line run on IBM i (V7R5, CCSID 280).
      * Packed, zoned and binary fields lose the high-order digits; an
      * integer or unsigned one raises an error (ERR, with the result).
      * Run by: evaluation/Ibmi1107Test
      * RPG notes: fixed format; D lines declare, C lines are code. DIV
      * divides the first operand (or the result) by the second, MVR moves
      * the remainder. MONITOR ... ON-ERROR catches an error. DSPLY is the
      * output the test asserts on, SETON LR ends the program.
     D MSG             S             52    VARYING
     D P30             S              3P 0
     D S30             S              3S 0
     D P20             S              2P 0
     D P52             S              5P 2
     D B40             S              4B 0
     D I3              S              3I 0
     D I5              S              5I 0
     D U3              S              3U 0
     D N               S             15P 5
     D D               S             15P 5
     D R53             S              5P 3
     D R10             S              1P 0
     D R3I             S              3I 0
      * P1: DIV without factor 1, P30 (999) / D (0.1): [990]
     C                   EVAL      P30 = 7
     C                   EVAL      N = 999
     C                   EVAL      D = 0.1
     C                   MONITOR
     C                   EVAL      P30 = 999
     C                   DIV       D             P30
     C                   EVAL      MSG = 'P1 [' + %CHAR(P30)
     C                   EVAL      MSG = MSG + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'P1 ERR [' + %CHAR(P30) + ']'
     C                   ENDMON
     C     MSG           DSPLY
      * P2: DIV N = 999, D = 0.1: [990]
     C                   EVAL      P30 = 7
     C                   EVAL      N = 999
     C                   EVAL      D = 0.1
     C                   MONITOR
     C     N             DIV       D             P30
     C                   EVAL      MSG = 'P2 [' + %CHAR(P30)
     C                   EVAL      MSG = MSG + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'P2 ERR [' + %CHAR(P30) + ']'
     C                   ENDMON
     C     MSG           DSPLY
      * P3: DIV N = -999, D = 0.1: [-990]
     C                   EVAL      P30 = 7
     C                   EVAL      N = -999
     C                   EVAL      D = 0.1
     C                   MONITOR
     C     N             DIV       D             P30
     C                   EVAL      MSG = 'P3 [' + %CHAR(P30)
     C                   EVAL      MSG = MSG + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'P3 ERR [' + %CHAR(P30) + ']'
     C                   ENDMON
     C     MSG           DSPLY
      * P4: DIV N = 999, D = -0.001: [0]
     C                   EVAL      P30 = 7
     C                   EVAL      N = 999
     C                   EVAL      D = -0.001
     C                   MONITOR
     C     N             DIV       D             P30
     C                   EVAL      MSG = 'P4 [' + %CHAR(P30)
     C                   EVAL      MSG = MSG + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'P4 ERR [' + %CHAR(P30) + ']'
     C                   ENDMON
     C     MSG           DSPLY
      * P5: DIV N = 12345, D = 1: [345]
     C                   EVAL      P30 = 7
     C                   EVAL      N = 12345
     C                   EVAL      D = 1
     C                   MONITOR
     C     N             DIV       D             P30
     C                   EVAL      MSG = 'P5 [' + %CHAR(P30)
     C                   EVAL      MSG = MSG + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'P5 ERR [' + %CHAR(P30) + ']'
     C                   ENDMON
     C     MSG           DSPLY
      * P6: DIV N = 99999999, D = 1: [999]
     C                   EVAL      P30 = 7
     C                   EVAL      N = 99999999
     C                   EVAL      D = 1
     C                   MONITOR
     C     N             DIV       D             P30
     C                   EVAL      MSG = 'P6 [' + %CHAR(P30)
     C                   EVAL      MSG = MSG + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'P6 ERR [' + %CHAR(P30) + ']'
     C                   ENDMON
     C     MSG           DSPLY
      * S1: DIV N = 999, D = 0.1: [990]
     C                   EVAL      S30 = 7
     C                   EVAL      N = 999
     C                   EVAL      D = 0.1
     C                   MONITOR
     C     N             DIV       D             S30
     C                   EVAL      MSG = 'S1 [' + %CHAR(S30)
     C                   EVAL      MSG = MSG + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'S1 ERR [' + %CHAR(S30) + ']'
     C                   ENDMON
     C     MSG           DSPLY
      * S2: DIV N = -1234, D = 1: [-234]
     C                   EVAL      S30 = 7
     C                   EVAL      N = -1234
     C                   EVAL      D = 1
     C                   MONITOR
     C     N             DIV       D             S30
     C                   EVAL      MSG = 'S2 [' + %CHAR(S30)
     C                   EVAL      MSG = MSG + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'S2 ERR [' + %CHAR(S30) + ']'
     C                   ENDMON
     C     MSG           DSPLY
      * E1: DIV N = 99, D = 0.01: [0]
     C                   EVAL      P20 = 7
     C                   EVAL      N = 99
     C                   EVAL      D = 0.01
     C                   MONITOR
     C     N             DIV       D             P20
     C                   EVAL      MSG = 'E1 [' + %CHAR(P20)
     C                   EVAL      MSG = MSG + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'E1 ERR [' + %CHAR(P20) + ']'
     C                   ENDMON
     C     MSG           DSPLY
      * E2: DIV N = 1234, D = 1: [34]
     C                   EVAL      P20 = 7
     C                   EVAL      N = 1234
     C                   EVAL      D = 1
     C                   MONITOR
     C     N             DIV       D             P20
     C                   EVAL      MSG = 'E2 [' + %CHAR(P20)
     C                   EVAL      MSG = MSG + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'E2 ERR [' + %CHAR(P20) + ']'
     C                   ENDMON
     C     MSG           DSPLY
      * D1: DIV N = 9999, D = 0.7: [284.28]
     C                   EVAL      P52 = 7
     C                   EVAL      N = 9999
     C                   EVAL      D = 0.7
     C                   MONITOR
     C     N             DIV       D             P52
     C                   EVAL      MSG = 'D1 [' + %CHAR(P52)
     C                   EVAL      MSG = MSG + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'D1 ERR [' + %CHAR(P52) + ']'
     C                   ENDMON
     C     MSG           DSPLY
      * D2: DIV N = -9999, D = 0.7: [-284.28]
     C                   EVAL      P52 = 7
     C                   EVAL      N = -9999
     C                   EVAL      D = 0.7
     C                   MONITOR
     C     N             DIV       D             P52
     C                   EVAL      MSG = 'D2 [' + %CHAR(P52)
     C                   EVAL      MSG = MSG + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'D2 ERR [' + %CHAR(P52) + ']'
     C                   ENDMON
     C     MSG           DSPLY
      * B1: DIV N = 9999, D = 0.1: [9990]
     C                   EVAL      B40 = 7
     C                   EVAL      N = 9999
     C                   EVAL      D = 0.1
     C                   MONITOR
     C     N             DIV       D             B40
     C                   EVAL      MSG = 'B1 [' + %CHAR(B40)
     C                   EVAL      MSG = MSG + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'B1 ERR [' + %CHAR(B40) + ']'
     C                   ENDMON
     C     MSG           DSPLY
      * B2: DIV N = -12345, D = 1: [-2345]
     C                   EVAL      B40 = 7
     C                   EVAL      N = -12345
     C                   EVAL      D = 1
     C                   MONITOR
     C     N             DIV       D             B40
     C                   EVAL      MSG = 'B2 [' + %CHAR(B40)
     C                   EVAL      MSG = MSG + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'B2 ERR [' + %CHAR(B40) + ']'
     C                   ENDMON
     C     MSG           DSPLY
      * I1: DIV N = 127, D = 0.1: ERR [7]
     C                   EVAL      I3 = 7
     C                   EVAL      N = 127
     C                   EVAL      D = 0.1
     C                   MONITOR
     C     N             DIV       D             I3
     C                   EVAL      MSG = 'I1 [' + %CHAR(I3)
     C                   EVAL      MSG = MSG + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'I1 ERR [' + %CHAR(I3) + ']'
     C                   ENDMON
     C     MSG           DSPLY
      * I2: DIV N = 200, D = 1: ERR [7]
     C                   EVAL      I3 = 7
     C                   EVAL      N = 200
     C                   EVAL      D = 1
     C                   MONITOR
     C     N             DIV       D             I3
     C                   EVAL      MSG = 'I2 [' + %CHAR(I3)
     C                   EVAL      MSG = MSG + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'I2 ERR [' + %CHAR(I3) + ']'
     C                   ENDMON
     C     MSG           DSPLY
      * I3: DIV N = 32767, D = 0.5: ERR [7]
     C                   EVAL      I5 = 7
     C                   EVAL      N = 32767
     C                   EVAL      D = 0.5
     C                   MONITOR
     C     N             DIV       D             I5
     C                   EVAL      MSG = 'I3 [' + %CHAR(I5)
     C                   EVAL      MSG = MSG + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'I3 ERR [' + %CHAR(I5) + ']'
     C                   ENDMON
     C     MSG           DSPLY
      * I4: DIV N = -1290, D = 10: ERR [7]
     C                   EVAL      I3 = 7
     C                   EVAL      N = -1290
     C                   EVAL      D = 10
     C                   MONITOR
     C     N             DIV       D             I3
     C                   EVAL      MSG = 'I4 [' + %CHAR(I3)
     C                   EVAL      MSG = MSG + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'I4 ERR [' + %CHAR(I3) + ']'
     C                   ENDMON
     C     MSG           DSPLY
      * U1: DIV N = 255, D = 0.1: ERR [7]
     C                   EVAL      U3 = 7
     C                   EVAL      N = 255
     C                   EVAL      D = 0.1
     C                   MONITOR
     C     N             DIV       D             U3
     C                   EVAL      MSG = 'U1 [' + %CHAR(U3)
     C                   EVAL      MSG = MSG + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'U1 ERR [' + %CHAR(U3) + ']'
     C                   ENDMON
     C     MSG           DSPLY
      * U2: DIV N = 300, D = 1: ERR [7]
     C                   EVAL      U3 = 7
     C                   EVAL      N = 300
     C                   EVAL      D = 1
     C                   MONITOR
     C     N             DIV       D             U3
     C                   EVAL      MSG = 'U2 [' + %CHAR(U3)
     C                   EVAL      MSG = MSG + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'U2 ERR [' + %CHAR(U3) + ']'
     C                   ENDMON
     C     MSG           DSPLY
      * U3: DIV N = -4, D = 2: ERR [7]
     C                   EVAL      U3 = 7
     C                   EVAL      N = -4
     C                   EVAL      D = 2
     C                   MONITOR
     C     N             DIV       D             U3
     C                   EVAL      MSG = 'U3 [' + %CHAR(U3)
     C                   EVAL      MSG = MSG + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'U3 ERR [' + %CHAR(U3) + ']'
     C                   ENDMON
     C     MSG           DSPLY
      * H1: DIV(H) N = 199, D = 2: [0]
     C                   EVAL      P20 = 7
     C                   EVAL      N = 199
     C                   EVAL      D = 2
     C                   MONITOR
     C     N             DIV(H)    D             P20
     C                   EVAL      MSG = 'H1 [' + %CHAR(P20)
     C                   EVAL      MSG = MSG + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'H1 ERR [' + %CHAR(P20) + ']'
     C                   ENDMON
     C     MSG           DSPLY
      * H2: DIV(H) N = 999, D = 2: [0]
     C                   EVAL      P20 = 7
     C                   EVAL      N = 999
     C                   EVAL      D = 2
     C                   MONITOR
     C     N             DIV(H)    D             P20
     C                   EVAL      MSG = 'H2 [' + %CHAR(P20)
     C                   EVAL      MSG = MSG + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'H2 ERR [' + %CHAR(P20) + ']'
     C                   ENDMON
     C     MSG           DSPLY
      * H3: DIV(H) N = -199, D = 2: [0]
     C                   EVAL      P20 = 7
     C                   EVAL      N = -199
     C                   EVAL      D = 2
     C                   MONITOR
     C     N             DIV(H)    D             P20
     C                   EVAL      MSG = 'H3 [' + %CHAR(P20)
     C                   EVAL      MSG = MSG + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'H3 ERR [' + %CHAR(P20) + ']'
     C                   ENDMON
     C     MSG           DSPLY
      * M1: DIV N = 999, D = 0.7: [427 / .100]
     C                   EVAL      P30 = 7
     C                   EVAL      N = 999
     C                   EVAL      D = 0.7
     C                   EVAL      R53 = 1
     C                   MONITOR
     C     N             DIV       D             P30
     C                   MVR                     R53
     C                   EVAL      MSG = 'M1 [' + %CHAR(P30)
     C                   EVAL      MSG = MSG + ' / ' + %CHAR(R53)
     C                   EVAL      MSG = MSG + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'M1 ERR [' + %CHAR(P30) + ']'
     C                   ENDMON
     C     MSG           DSPLY
      * M2: DIV N = -999, D = 0.7: [-427 / -.100]
     C                   EVAL      P30 = 7
     C                   EVAL      N = -999
     C                   EVAL      D = 0.7
     C                   EVAL      R53 = 1
     C                   MONITOR
     C     N             DIV       D             P30
     C                   MVR                     R53
     C                   EVAL      MSG = 'M2 [' + %CHAR(P30)
     C                   EVAL      MSG = MSG + ' / ' + %CHAR(R53)
     C                   EVAL      MSG = MSG + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'M2 ERR [' + %CHAR(P30) + ']'
     C                   ENDMON
     C     MSG           DSPLY
      * M3: DIV N = 12345, D = 100: [23 / 45.000]
     C                   EVAL      P20 = 7
     C                   EVAL      N = 12345
     C                   EVAL      D = 100
     C                   EVAL      R53 = 1
     C                   MONITOR
     C     N             DIV       D             P20
     C                   MVR                     R53
     C                   EVAL      MSG = 'M3 [' + %CHAR(P20)
     C                   EVAL      MSG = MSG + ' / ' + %CHAR(R53)
     C                   EVAL      MSG = MSG + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'M3 ERR [' + %CHAR(P20) + ']'
     C                   ENDMON
     C     MSG           DSPLY
      * M4: DIV N = 500, D = 300: [1 / 0]
     C                   EVAL      P30 = 7
     C                   EVAL      N = 500
     C                   EVAL      D = 300
     C                   EVAL      R10 = 1
     C                   MONITOR
     C     N             DIV       D             P30
     C                   MVR                     R10
     C                   EVAL      MSG = 'M4 [' + %CHAR(P30)
     C                   EVAL      MSG = MSG + ' / ' + %CHAR(R10)
     C                   EVAL      MSG = MSG + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'M4 ERR [' + %CHAR(P30) + ']'
     C                   ENDMON
     C     MSG           DSPLY
      * M5: DIV N = 700000, D = 300: [333 / 100]
     C                   EVAL      P30 = 7
     C                   EVAL      N = 700000
     C                   EVAL      D = 300
     C                   EVAL      R3I = 1
     C                   MONITOR
     C     N             DIV       D             P30
     C                   MVR                     R3I
     C                   EVAL      MSG = 'M5 [' + %CHAR(P30)
     C                   EVAL      MSG = MSG + ' / ' + %CHAR(R3I)
     C                   EVAL      MSG = MSG + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'M5 ERR [' + %CHAR(P30) + ']'
     C                   ENDMON
     C     MSG           DSPLY
      * M6: DIV N = 500, D = 300: ERR [1]
     C                   EVAL      P30 = 7
     C                   EVAL      N = 500
     C                   EVAL      D = 300
     C                   EVAL      R3I = 1
     C                   MONITOR
     C     N             DIV       D             P30
     C                   MVR                     R3I
     C                   EVAL      MSG = 'M6 [' + %CHAR(P30)
     C                   EVAL      MSG = MSG + ' / ' + %CHAR(R3I)
     C                   EVAL      MSG = MSG + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'M6 ERR [' + %CHAR(P30) + ']'
     C                   ENDMON
     C     MSG           DSPLY
      * M7: DIV N = 999999, D = 1000: [99 / 9]
     C                   EVAL      P20 = 7
     C                   EVAL      N = 999999
     C                   EVAL      D = 1000
     C                   EVAL      R10 = 1
     C                   MONITOR
     C     N             DIV       D             P20
     C                   MVR                     R10
     C                   EVAL      MSG = 'M7 [' + %CHAR(P20)
     C                   EVAL      MSG = MSG + ' / ' + %CHAR(R10)
     C                   EVAL      MSG = MSG + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'M7 ERR [' + %CHAR(P20) + ']'
     C                   ENDMON
     C     MSG           DSPLY
     C                   SETON                                        LR
