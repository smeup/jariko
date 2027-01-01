      * jariko #1109: MOVEA from *IN and *IN(nn), and MOVEA of an array into
      * a VARYING field, which keeps its current length. Every line run on
      * IBM i (V7R5, CCSID 280). Before each case indicators 41-45 are 11011,
      * 97-99 are 101 and 01 is on.
      * Run by: evaluation/Ibmi1109Test
      * RPG notes: fixed format; D lines declare, C lines are code. MOVEA
      * moves the characters of the second operand, or one per indicator,
      * into the result; (P) blanks what is left. DSPLY is the output the
      * test asserts on, SETON LR ends the program.
     D MSG             S             52    VARYING
     D C5              S              5
     D C3              S              3
     D C99             S             99
     D A3              S              3    DIM(4)
     D AV              S              3    DIM(3)
     D V10             S             10    VARYING
     D DS              DS
     D  F8                            8
      * C1: MOVEA '11011' *IN(41) gives [11011]
     C                   SETOFF                                       414243
     C                   MOVEA     '11011'       *IN(41)
     C                   MOVEA     '101'         *IN(97)
     C                   EVAL      *IN01 = '1'
     C                   EVAL      C5 = 'zzzzz'
     C                   MOVEA     *IN(41)       C5
     C                   EVAL      MSG = 'C1 ['
     C                   EVAL      MSG = MSG + C5
     C                   EVAL      MSG = MSG + ']'
     C     MSG           DSPLY
      * C2: MOVEA '11011' *IN(41) gives [101]
     C                   SETOFF                                       414243
     C                   MOVEA     '11011'       *IN(41)
     C                   MOVEA     '101'         *IN(97)
     C                   EVAL      *IN01 = '1'
     C                   EVAL      C3 = 'zzz'
     C                   MOVEA     *IN(42)       C3
     C                   EVAL      MSG = 'C2 ['
     C                   EVAL      MSG = MSG + C3
     C                   EVAL      MSG = MSG + ']'
     C     MSG           DSPLY
      * C3: MOVEA '11011' *IN(41) gives [101zz]
     C                   SETOFF                                       414243
     C                   MOVEA     '11011'       *IN(41)
     C                   MOVEA     '101'         *IN(97)
     C                   EVAL      *IN01 = '1'
     C                   EVAL      C5 = 'zzzzz'
     C                   MOVEA     *IN(97)       C5
     C                   EVAL      MSG = 'C3 ['
     C                   EVAL      MSG = MSG + C5
     C                   EVAL      MSG = MSG + ']'
     C     MSG           DSPLY
      * C4: MOVEA '11011' *IN(41) gives [101  ]
     C                   SETOFF                                       414243
     C                   MOVEA     '11011'       *IN(41)
     C                   MOVEA     '101'         *IN(97)
     C                   EVAL      *IN01 = '1'
     C                   EVAL      C5 = 'zzzzz'
     C                   MOVEA(P)  *IN(97)       C5
     C                   EVAL      MSG = 'C4 ['
     C                   EVAL      MSG = MSG + C5
     C                   EVAL      MSG = MSG + ']'
     C     MSG           DSPLY
      * C5: MOVEA '11011' *IN(41) gives [10000/00101]
     C                   SETOFF                                       414243
     C                   MOVEA     '11011'       *IN(41)
     C                   MOVEA     '101'         *IN(97)
     C                   EVAL      *IN01 = '1'
     C                   EVAL      C99 = *ALL'z'
     C                   MOVEA     *IN           C99
     C                   EVAL      MSG = 'C5 ['
     C                   EVAL      MSG = MSG + %SUBST(C99:1:5)
     C                   EVAL      MSG = MSG + '/'
     C                   EVAL      MSG = MSG + %SUBST(C99:95:5)
     C                   EVAL      MSG = MSG + ']'
     C     MSG           DSPLY
      * C6: MOVEA '11011' *IN(41) gives [011/000]
     C                   SETOFF                                       414243
     C                   MOVEA     '11011'       *IN(41)
     C                   MOVEA     '101'         *IN(97)
     C                   EVAL      *IN01 = '1'
     C                   EVAL      A3(1) = 'zzz'
     C                   EVAL      A3(2) = 'zzz'
     C                   EVAL      A3(3) = 'zzz'
     C                   EVAL      A3(4) = 'zzz'
     C                   MOVEA     *IN(43)       A3
     C                   EVAL      MSG = 'C6 ['
     C                   EVAL      MSG = MSG + A3(1)
     C                   EVAL      MSG = MSG + '/'
     C                   EVAL      MSG = MSG + A3(2)
     C                   EVAL      MSG = MSG + ']'
     C     MSG           DSPLY
      * C7: MOVEA '11011' *IN(41) gives [101/   ]
     C                   SETOFF                                       414243
     C                   MOVEA     '11011'       *IN(41)
     C                   MOVEA     '101'         *IN(97)
     C                   EVAL      *IN01 = '1'
     C                   EVAL      A3(1) = 'zzz'
     C                   EVAL      A3(2) = 'zzz'
     C                   EVAL      A3(3) = 'zzz'
     C                   EVAL      A3(4) = 'zzz'
     C                   MOVEA(P)  *IN(97)       A3
     C                   EVAL      MSG = 'C7 ['
     C                   EVAL      MSG = MSG + A3(1)
     C                   EVAL      MSG = MSG + '/'
     C                   EVAL      MSG = MSG + A3(2)
     C                   EVAL      MSG = MSG + ']'
     C     MSG           DSPLY
      * C8: MOVEA '11011' *IN(41) gives [zzz/110/110]
     C                   SETOFF                                       414243
     C                   MOVEA     '11011'       *IN(41)
     C                   MOVEA     '101'         *IN(97)
     C                   EVAL      *IN01 = '1'
     C                   EVAL      A3(1) = 'zzz'
     C                   EVAL      A3(2) = 'zzz'
     C                   EVAL      A3(3) = 'zzz'
     C                   EVAL      A3(4) = 'zzz'
     C                   MOVEA     *IN(41)       A3(3)
     C                   EVAL      MSG = 'C8 ['
     C                   EVAL      MSG = MSG + A3(2)
     C                   EVAL      MSG = MSG + '/'
     C                   EVAL      MSG = MSG + A3(3)
     C                   EVAL      MSG = MSG + '/'
     C                   EVAL      MSG = MSG + A3(4)
     C                   EVAL      MSG = MSG + ']'
     C     MSG           DSPLY
      * C9: MOVEA '11011' *IN(41) gives [11011000]
     C                   SETOFF                                       414243
     C                   MOVEA     '11011'       *IN(41)
     C                   MOVEA     '101'         *IN(97)
     C                   EVAL      *IN01 = '1'
     C                   EVAL      F8 = 'zzzzzzzz'
     C                   MOVEA     *IN(41)       F8
     C                   EVAL      MSG = 'C9 ['
     C                   EVAL      MSG = MSG + F8
     C                   EVAL      MSG = MSG + ']'
     C     MSG           DSPLY
      * CA: MOVEA '11011' *IN(41) gives [1       ]
     C                   SETOFF                                       414243
     C                   MOVEA     '11011'       *IN(41)
     C                   MOVEA     '101'         *IN(97)
     C                   EVAL      *IN01 = '1'
     C                   EVAL      F8 = 'zzzzzzzz'
     C                   MOVEA(P)  *IN(99)       F8
     C                   EVAL      MSG = 'CA ['
     C                   EVAL      MSG = MSG + F8
     C                   EVAL      MSG = MSG + ']'
     C     MSG           DSPLY
      * CB: MOVEA '11011' *IN(41) gives [1101100]
     C                   SETOFF                                       414243
     C                   MOVEA     '11011'       *IN(41)
     C                   MOVEA     '101'         *IN(97)
     C                   EVAL      *IN01 = '1'
     C                   EVAL      V10 = 'zzzzzzz'
     C                   MOVEA     *IN(41)       V10
     C                   EVAL      MSG = 'CB ['
     C                   EVAL      MSG = MSG + V10
     C                   EVAL      MSG = MSG + ']'
     C     MSG           DSPLY
      * CC: MOVEA '11011' *IN(41) gives [11011000]
     C                   SETOFF                                       414243
     C                   MOVEA     '11011'       *IN(41)
     C                   MOVEA     '101'         *IN(97)
     C                   EVAL      *IN01 = '1'
     C                   EVAL      DS = *ALL'z'
     C                   MOVEA     *IN(41)       DS
     C                   EVAL      MSG = 'CC ['
     C                   EVAL      MSG = MSG + F8
     C                   EVAL      MSG = MSG + ']'
     C     MSG           DSPLY
      * CG: MOVEA '11011' *IN(41) gives [1101100]
     C                   SETOFF                                       414243
     C                   MOVEA     '11011'       *IN(41)
     C                   MOVEA     '101'         *IN(97)
     C                   EVAL      *IN01 = '1'
     C                   EVAL      V10 = 'zzzzzzz'
     C                   MOVEA(P)  *IN(41)       V10
     C                   EVAL      MSG = 'CG ['
     C                   EVAL      MSG = MSG + V10
     C                   EVAL      MSG = MSG + ']'
     C     MSG           DSPLY
     C                   EVAL      AV(1) = 'ABC'
     C                   EVAL      AV(2) = 'DEF'
     C                   EVAL      AV(3) = 'GHI'
      * CJ: MOVEA '11011' *IN(41) gives [ABCDEFG]
     C                   SETOFF                                       414243
     C                   MOVEA     '11011'       *IN(41)
     C                   MOVEA     '101'         *IN(97)
     C                   EVAL      *IN01 = '1'
     C                   EVAL      V10 = 'zzzzzzz'
     C                   MOVEA     AV            V10
     C                   EVAL      MSG = 'CJ ['
     C                   EVAL      MSG = MSG + V10
     C                   EVAL      MSG = MSG + ']'
     C     MSG           DSPLY
      * CK: MOVEA '11011' *IN(41) gives [AB]
     C                   SETOFF                                       414243
     C                   MOVEA     '11011'       *IN(41)
     C                   MOVEA     '101'         *IN(97)
     C                   EVAL      *IN01 = '1'
     C                   EVAL      V10 = 'zz'
     C                   MOVEA     AV            V10
     C                   EVAL      MSG = 'CK ['
     C                   EVAL      MSG = MSG + V10
     C                   EVAL      MSG = MSG + ']'
     C     MSG           DSPLY
      * CL: MOVEA '11011' *IN(41) gives [ABCDEFGHI ]
     C                   SETOFF                                       414243
     C                   MOVEA     '11011'       *IN(41)
     C                   MOVEA     '101'         *IN(97)
     C                   EVAL      *IN01 = '1'
     C                   EVAL      V10 = 'zzzzzzzzzz'
     C                   MOVEA(P)  AV            V10
     C                   EVAL      MSG = 'CL ['
     C                   EVAL      MSG = MSG + V10
     C                   EVAL      MSG = MSG + ']'
     C     MSG           DSPLY
      * CM: MOVEA '11011' *IN(41) gives [1      ]
     C                   SETOFF                                       414243
     C                   MOVEA     '11011'       *IN(41)
     C                   MOVEA     '101'         *IN(97)
     C                   EVAL      *IN01 = '1'
     C                   EVAL      V10 = 'zzzzzzz'
     C                   MOVEA(P)  *IN(99)       V10
     C                   EVAL      MSG = 'CM ['
     C                   EVAL      MSG = MSG + V10
     C                   EVAL      MSG = MSG + ']'
     C     MSG           DSPLY
      * CN: MOVEA '11011' *IN(41) gives []
     C                   SETOFF                                       414243
     C                   MOVEA     '11011'       *IN(41)
     C                   MOVEA     '101'         *IN(97)
     C                   EVAL      *IN01 = '1'
     C                   EVAL      V10 = ''
     C                   MOVEA     AV            V10
     C                   EVAL      MSG = 'CN ['
     C                   EVAL      MSG = MSG + V10
     C                   EVAL      MSG = MSG + ']'
     C     MSG           DSPLY
      * CO: MOVEA '11011' *IN(41) gives [GHI    ]
     C                   SETOFF                                       414243
     C                   MOVEA     '11011'       *IN(41)
     C                   MOVEA     '101'         *IN(97)
     C                   EVAL      *IN01 = '1'
     C                   EVAL      V10 = 'zzzzzzz'
     C                   MOVEA(P)  AV(3)         V10
     C                   EVAL      MSG = 'CO ['
     C                   EVAL      MSG = MSG + V10
     C                   EVAL      MSG = MSG + ']'
     C     MSG           DSPLY
     C                   SETON                                        LR
