      * jariko #1109: MOVEA from one indicator (*IN01, *IN41, *INLR), from
      * *IN(I) with a wrong I, and into a data structure with (P). Every line
      * run on IBM i (V7R5, CCSID 280). Before each case indicators 41-45
      * are 11011, 97-99 are 101, 01 and LR are on and A3, C5, F8 are z.
      * Run by: evaluation/Ibmi1109Test
      * RPG notes: fixed format; D lines declare, C lines are code. MOVEA
      * moves characters, or one per indicator, into the result; (P) blanks
      * what is left. MONITOR ... ON-ERROR catches an error. DSPLY is the
      * output the test asserts on, SETON LR ends the program.
     D MSG             S             52    VARYING
     D C5              S              5
     D A3              S              3    DIM(4)
     D AV              S              3    DIM(3)
     D I               S              3P 0
     D DS              DS
     D  F8                            8
     C                   EVAL      AV(1) = 'ABC'
     C                   EVAL      AV(2) = 'DEF'
     C                   EVAL      AV(3) = 'GHI'
      * S1: MOVEA *IN01 A3 gives [1zzzzz]
     C                   SETOFF                                       414243
     C                   MOVEA     '11011'       *IN(41)
     C                   MOVEA     '101'         *IN(97)
     C                   EVAL      *IN01 = '1'
     C                   SETON                                        LR
     C                   EVAL      A3(1) = 'zzz'
     C                   EVAL      A3(2) = 'zzz'
     C                   EVAL      A3(3) = 'zzz'
     C                   EVAL      A3(4) = 'zzz'
     C                   EVAL      C5 = 'zzzzz'
     C                   EVAL      F8 = 'zzzzzzzz'
     C                   MONITOR
     C                   MOVEA     *IN01         A3
     C                   EVAL      MSG = 'S1 [' + A3(1) + A3(2) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'S1 ERR [' + A3(1) + A3(2) + ']'
     C                   ENDMON
     C     MSG           DSPLY
      * S2: MOVEA(P) *IN41 A3 gives [1     ]
     C                   SETOFF                                       414243
     C                   MOVEA     '11011'       *IN(41)
     C                   MOVEA     '101'         *IN(97)
     C                   EVAL      *IN01 = '1'
     C                   SETON                                        LR
     C                   EVAL      A3(1) = 'zzz'
     C                   EVAL      A3(2) = 'zzz'
     C                   EVAL      A3(3) = 'zzz'
     C                   EVAL      A3(4) = 'zzz'
     C                   EVAL      C5 = 'zzzzz'
     C                   EVAL      F8 = 'zzzzzzzz'
     C                   MONITOR
     C                   MOVEA(P)  *IN41         A3
     C                   EVAL      MSG = 'S2 [' + A3(1) + A3(2) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'S2 ERR [' + A3(1) + A3(2) + ']'
     C                   ENDMON
     C     MSG           DSPLY
      * S3: MOVEA *INLR A3 gives [1zzzzz]
     C                   SETOFF                                       414243
     C                   MOVEA     '11011'       *IN(41)
     C                   MOVEA     '101'         *IN(97)
     C                   EVAL      *IN01 = '1'
     C                   SETON                                        LR
     C                   EVAL      A3(1) = 'zzz'
     C                   EVAL      A3(2) = 'zzz'
     C                   EVAL      A3(3) = 'zzz'
     C                   EVAL      A3(4) = 'zzz'
     C                   EVAL      C5 = 'zzzzz'
     C                   EVAL      F8 = 'zzzzzzzz'
     C                   MONITOR
     C                   MOVEA     *INLR         A3
     C                   EVAL      MSG = 'S3 [' + A3(1) + A3(2) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'S3 ERR [' + A3(1) + A3(2) + ']'
     C                   ENDMON
     C     MSG           DSPLY
      * S4: MOVEA(P) *IN(I) C5, I = 0 gives ERR [zzzzz]
     C                   SETOFF                                       414243
     C                   MOVEA     '11011'       *IN(41)
     C                   MOVEA     '101'         *IN(97)
     C                   EVAL      *IN01 = '1'
     C                   SETON                                        LR
     C                   EVAL      A3(1) = 'zzz'
     C                   EVAL      A3(2) = 'zzz'
     C                   EVAL      A3(3) = 'zzz'
     C                   EVAL      A3(4) = 'zzz'
     C                   EVAL      C5 = 'zzzzz'
     C                   EVAL      F8 = 'zzzzzzzz'
     C                   EVAL      I = 0
     C                   MONITOR
     C                   MOVEA(P)  *IN(I)        C5
     C                   EVAL      MSG = 'S4 [' + C5 + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'S4 ERR [' + C5 + ']'
     C                   ENDMON
     C     MSG           DSPLY
      * S5: MOVEA(P) *IN(I) C5, I = 100 gives ERR [zzzzz]
     C                   SETOFF                                       414243
     C                   MOVEA     '11011'       *IN(41)
     C                   MOVEA     '101'         *IN(97)
     C                   EVAL      *IN01 = '1'
     C                   SETON                                        LR
     C                   EVAL      A3(1) = 'zzz'
     C                   EVAL      A3(2) = 'zzz'
     C                   EVAL      A3(3) = 'zzz'
     C                   EVAL      A3(4) = 'zzz'
     C                   EVAL      C5 = 'zzzzz'
     C                   EVAL      F8 = 'zzzzzzzz'
     C                   EVAL      I = 100
     C                   MONITOR
     C                   MOVEA(P)  *IN(I)        C5
     C                   EVAL      MSG = 'S5 [' + C5 + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'S5 ERR [' + C5 + ']'
     C                   ENDMON
     C     MSG           DSPLY
      * S6: MOVEA *IN(I) C5, I = 98 gives [01zzz]
     C                   SETOFF                                       414243
     C                   MOVEA     '11011'       *IN(41)
     C                   MOVEA     '101'         *IN(97)
     C                   EVAL      *IN01 = '1'
     C                   SETON                                        LR
     C                   EVAL      A3(1) = 'zzz'
     C                   EVAL      A3(2) = 'zzz'
     C                   EVAL      A3(3) = 'zzz'
     C                   EVAL      A3(4) = 'zzz'
     C                   EVAL      C5 = 'zzzzz'
     C                   EVAL      F8 = 'zzzzzzzz'
     C                   EVAL      I = 98
     C                   MONITOR
     C                   MOVEA     *IN(I)        C5
     C                   EVAL      MSG = 'S6 [' + C5 + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'S6 ERR [' + C5 + ']'
     C                   ENDMON
     C     MSG           DSPLY
      * D1: MOVEA(P) *IN(99) DS gives [1       ]
     C                   SETOFF                                       414243
     C                   MOVEA     '11011'       *IN(41)
     C                   MOVEA     '101'         *IN(97)
     C                   EVAL      *IN01 = '1'
     C                   SETON                                        LR
     C                   EVAL      A3(1) = 'zzz'
     C                   EVAL      A3(2) = 'zzz'
     C                   EVAL      A3(3) = 'zzz'
     C                   EVAL      A3(4) = 'zzz'
     C                   EVAL      C5 = 'zzzzz'
     C                   EVAL      F8 = 'zzzzzzzz'
     C                   MONITOR
     C                   MOVEA(P)  *IN(99)       DS
     C                   EVAL      MSG = 'D1 [' + F8 + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'D1 ERR [' + F8 + ']'
     C                   ENDMON
     C     MSG           DSPLY
      * D2: MOVEA AV(2) DS gives [DEFGHIzz]
     C                   SETOFF                                       414243
     C                   MOVEA     '11011'       *IN(41)
     C                   MOVEA     '101'         *IN(97)
     C                   EVAL      *IN01 = '1'
     C                   SETON                                        LR
     C                   EVAL      A3(1) = 'zzz'
     C                   EVAL      A3(2) = 'zzz'
     C                   EVAL      A3(3) = 'zzz'
     C                   EVAL      A3(4) = 'zzz'
     C                   EVAL      C5 = 'zzzzz'
     C                   EVAL      F8 = 'zzzzzzzz'
     C                   MONITOR
     C                   MOVEA     AV(2)         DS
     C                   EVAL      MSG = 'D2 [' + F8 + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'D2 ERR [' + F8 + ']'
     C                   ENDMON
     C     MSG           DSPLY
      * D3: MOVEA(P) AV(3) DS gives [GHI     ]
     C                   SETOFF                                       414243
     C                   MOVEA     '11011'       *IN(41)
     C                   MOVEA     '101'         *IN(97)
     C                   EVAL      *IN01 = '1'
     C                   SETON                                        LR
     C                   EVAL      A3(1) = 'zzz'
     C                   EVAL      A3(2) = 'zzz'
     C                   EVAL      A3(3) = 'zzz'
     C                   EVAL      A3(4) = 'zzz'
     C                   EVAL      C5 = 'zzzzz'
     C                   EVAL      F8 = 'zzzzzzzz'
     C                   MONITOR
     C                   MOVEA(P)  AV(3)         DS
     C                   EVAL      MSG = 'D3 [' + F8 + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'D3 ERR [' + F8 + ']'
     C                   ENDMON
     C     MSG           DSPLY
     C                   SETON                                        LR
