      * jariko #1108: MOVEA(P) and MOVEA of a VARYING field into arrays.
      * Every line run on IBM i (V7R5, CCSID 280): the four elements of A3,
      * each 'zzz' before the move.
      * Run by: evaluation/Ibmi1108Test
      * RPG notes: fixed format; D lines declare, C lines are code. MOVEA
      * moves the characters of the second operand into the array, one
      * element after the other; (P) blanks what is left. DSPLY is the
      * output the test asserts on, SETON LR ends the program.
     D MSG             S             52    VARYING
     D A3              S              3    DIM(4)
     D V10             S             10    VARYING
     D V20             S             20    VARYING
     D F10             S             10
     D S12             S             12
     D DS1             DS
     D  VS                            6    VARYING
     D AV              S              4    DIM(3)
      * P1: MOVEA(P) V10 A3, V10 = 'MNOP'
      * gives [MNO/P  /   /   ]
     C                   EVAL      A3(1) = 'zzz'
     C                   EVAL      A3(2) = 'zzz'
     C                   EVAL      A3(3) = 'zzz'
     C                   EVAL      A3(4) = 'zzz'
     C                   EVAL      V10 = 'MNOP'
     C                   MOVEA(P)  V10           A3
     C                   EVAL      MSG = 'P1 [' + A3(1) + '/' + A3(2) + '/'
     C                   EVAL      MSG = MSG + A3(3) + '/' + A3(4) + ']'
     C     MSG           DSPLY
      * P2: MOVEA(P) V10 A3, V10 = ''
      * gives [   /   /   /   ]
     C                   EVAL      A3(1) = 'zzz'
     C                   EVAL      A3(2) = 'zzz'
     C                   EVAL      A3(3) = 'zzz'
     C                   EVAL      A3(4) = 'zzz'
     C                   EVAL      V10 = ''
     C                   MOVEA(P)  V10           A3
     C                   EVAL      MSG = 'P2 [' + A3(1) + '/' + A3(2) + '/'
     C                   EVAL      MSG = MSG + A3(3) + '/' + A3(4) + ']'
     C     MSG           DSPLY
      * P3: MOVEA(P) V10 A3, V10 = 'ABCDEFGHIJ'
      * gives [ABC/DEF/GHI/J  ]
     C                   EVAL      A3(1) = 'zzz'
     C                   EVAL      A3(2) = 'zzz'
     C                   EVAL      A3(3) = 'zzz'
     C                   EVAL      A3(4) = 'zzz'
     C                   EVAL      V10 = 'ABCDEFGHIJ'
     C                   MOVEA(P)  V10           A3
     C                   EVAL      MSG = 'P3 [' + A3(1) + '/' + A3(2) + '/'
     C                   EVAL      MSG = MSG + A3(3) + '/' + A3(4) + ']'
     C     MSG           DSPLY
      * P4: MOVEA(P) V20 A3, V20 = 'ABCDEFGHIJKLMNOP'
      * gives [ABC/DEF/GHI/JKL]
     C                   EVAL      A3(1) = 'zzz'
     C                   EVAL      A3(2) = 'zzz'
     C                   EVAL      A3(3) = 'zzz'
     C                   EVAL      A3(4) = 'zzz'
     C                   EVAL      V20 = 'ABCDEFGHIJKLMNOP'
     C                   MOVEA(P)  V20           A3
     C                   EVAL      MSG = 'P4 [' + A3(1) + '/' + A3(2) + '/'
     C                   EVAL      MSG = MSG + A3(3) + '/' + A3(4) + ']'
     C     MSG           DSPLY
      * P5: MOVEA(P) V10 A3(2), V10 = 'MNOP'
      * gives [zzz/MNO/P  /   ]
     C                   EVAL      A3(1) = 'zzz'
     C                   EVAL      A3(2) = 'zzz'
     C                   EVAL      A3(3) = 'zzz'
     C                   EVAL      A3(4) = 'zzz'
     C                   EVAL      V10 = 'MNOP'
     C                   MOVEA(P)  V10           A3(2)
     C                   EVAL      MSG = 'P5 [' + A3(1) + '/' + A3(2) + '/'
     C                   EVAL      MSG = MSG + A3(3) + '/' + A3(4) + ']'
     C     MSG           DSPLY
      * P6: MOVEA(P) V10 A3(4), V10 = 'ABCDEFGH'
      * gives [zzz/zzz/zzz/ABC]
     C                   EVAL      A3(1) = 'zzz'
     C                   EVAL      A3(2) = 'zzz'
     C                   EVAL      A3(3) = 'zzz'
     C                   EVAL      A3(4) = 'zzz'
     C                   EVAL      V10 = 'ABCDEFGH'
     C                   MOVEA(P)  V10           A3(4)
     C                   EVAL      MSG = 'P6 [' + A3(1) + '/' + A3(2) + '/'
     C                   EVAL      MSG = MSG + A3(3) + '/' + A3(4) + ']'
     C     MSG           DSPLY
      * P7: MOVEA(P) F10 A3, F10 = 'MNOP'
      * gives [MNO/P  /   /   ]
     C                   EVAL      A3(1) = 'zzz'
     C                   EVAL      A3(2) = 'zzz'
     C                   EVAL      A3(3) = 'zzz'
     C                   EVAL      A3(4) = 'zzz'
     C                   EVAL      F10 = 'MNOP'
     C                   MOVEA(P)  F10           A3
     C                   EVAL      MSG = 'P7 [' + A3(1) + '/' + A3(2) + '/'
     C                   EVAL      MSG = MSG + A3(3) + '/' + A3(4) + ']'
     C     MSG           DSPLY
      * P8: MOVEA(P) VS A3, VS = 'QR'
      * gives [QR /   /   /   ]
     C                   EVAL      A3(1) = 'zzz'
     C                   EVAL      A3(2) = 'zzz'
     C                   EVAL      A3(3) = 'zzz'
     C                   EVAL      A3(4) = 'zzz'
     C                   EVAL      VS = 'QR'
     C                   MOVEA(P)  VS            A3
     C                   EVAL      MSG = 'P8 [' + A3(1) + '/' + A3(2) + '/'
     C                   EVAL      MSG = MSG + A3(3) + '/' + A3(4) + ']'
     C     MSG           DSPLY
      * P9: MOVEA(P) AV A3, AV(1) = 'ab', AV(2) = 'cdef', AV(3) = 'g'
      * gives [ab / cd/efg/   ]
     C                   EVAL      A3(1) = 'zzz'
     C                   EVAL      A3(2) = 'zzz'
     C                   EVAL      A3(3) = 'zzz'
     C                   EVAL      A3(4) = 'zzz'
     C                   EVAL      AV(1) = 'ab'
     C                   EVAL      AV(2) = 'cdef'
     C                   EVAL      AV(3) = 'g'
     C                   MOVEA(P)  AV            A3
     C                   EVAL      MSG = 'P9 [' + A3(1) + '/' + A3(2) + '/'
     C                   EVAL      MSG = MSG + A3(3) + '/' + A3(4) + ']'
     C     MSG           DSPLY
      * PA: MOVEA(P) AV(2) A3, AV(1) = 'ab', AV(2) = 'cd', AV(3) = 'g'
      * gives [cd / g /   /   ]
     C                   EVAL      A3(1) = 'zzz'
     C                   EVAL      A3(2) = 'zzz'
     C                   EVAL      A3(3) = 'zzz'
     C                   EVAL      A3(4) = 'zzz'
     C                   EVAL      AV(1) = 'ab'
     C                   EVAL      AV(2) = 'cd'
     C                   EVAL      AV(3) = 'g'
     C                   MOVEA(P)  AV(2)         A3
     C                   EVAL      MSG = 'PA [' + A3(1) + '/' + A3(2) + '/'
     C                   EVAL      MSG = MSG + A3(3) + '/' + A3(4) + ']'
     C     MSG           DSPLY
      * PB: MOVEA(P) 'hello' A3
      * gives [hel/lo /   /   ]
     C                   EVAL      A3(1) = 'zzz'
     C                   EVAL      A3(2) = 'zzz'
     C                   EVAL      A3(3) = 'zzz'
     C                   EVAL      A3(4) = 'zzz'
     C                   MOVEA(P)  'hello'       A3
     C                   EVAL      MSG = 'PB [' + A3(1) + '/' + A3(2) + '/'
     C                   EVAL      MSG = MSG + A3(3) + '/' + A3(4) + ']'
     C     MSG           DSPLY
      * N1: MOVEA V10 A3, V10 = 'MNOP'
      * gives [MNO/Pzz/zzz/zzz]
     C                   EVAL      A3(1) = 'zzz'
     C                   EVAL      A3(2) = 'zzz'
     C                   EVAL      A3(3) = 'zzz'
     C                   EVAL      A3(4) = 'zzz'
     C                   EVAL      V10 = 'MNOP'
     C                   MOVEA     V10           A3
     C                   EVAL      MSG = 'N1 [' + A3(1) + '/' + A3(2) + '/'
     C                   EVAL      MSG = MSG + A3(3) + '/' + A3(4) + ']'
     C     MSG           DSPLY
      * N2: MOVEA V10 A3, V10 = ''
      * gives [zzz/zzz/zzz/zzz]
     C                   EVAL      A3(1) = 'zzz'
     C                   EVAL      A3(2) = 'zzz'
     C                   EVAL      A3(3) = 'zzz'
     C                   EVAL      A3(4) = 'zzz'
     C                   EVAL      V10 = ''
     C                   MOVEA     V10           A3
     C                   EVAL      MSG = 'N2 [' + A3(1) + '/' + A3(2) + '/'
     C                   EVAL      MSG = MSG + A3(3) + '/' + A3(4) + ']'
     C     MSG           DSPLY
      * N3: MOVEA V10 A3, V10 = 'ABCDEFGHIJ'
      * gives [ABC/DEF/GHI/Jzz]
     C                   EVAL      A3(1) = 'zzz'
     C                   EVAL      A3(2) = 'zzz'
     C                   EVAL      A3(3) = 'zzz'
     C                   EVAL      A3(4) = 'zzz'
     C                   EVAL      V10 = 'ABCDEFGHIJ'
     C                   MOVEA     V10           A3
     C                   EVAL      MSG = 'N3 [' + A3(1) + '/' + A3(2) + '/'
     C                   EVAL      MSG = MSG + A3(3) + '/' + A3(4) + ']'
     C     MSG           DSPLY
      * N4: MOVEA V20 A3, V20 = 'ABCDEFGHIJKLMNOP'
      * gives [ABC/DEF/GHI/JKL]
     C                   EVAL      A3(1) = 'zzz'
     C                   EVAL      A3(2) = 'zzz'
     C                   EVAL      A3(3) = 'zzz'
     C                   EVAL      A3(4) = 'zzz'
     C                   EVAL      V20 = 'ABCDEFGHIJKLMNOP'
     C                   MOVEA     V20           A3
     C                   EVAL      MSG = 'N4 [' + A3(1) + '/' + A3(2) + '/'
     C                   EVAL      MSG = MSG + A3(3) + '/' + A3(4) + ']'
     C     MSG           DSPLY
      * N5: MOVEA V10 A3(2), V10 = 'MNOP'
      * gives [zzz/MNO/Pzz/zzz]
     C                   EVAL      A3(1) = 'zzz'
     C                   EVAL      A3(2) = 'zzz'
     C                   EVAL      A3(3) = 'zzz'
     C                   EVAL      A3(4) = 'zzz'
     C                   EVAL      V10 = 'MNOP'
     C                   MOVEA     V10           A3(2)
     C                   EVAL      MSG = 'N5 [' + A3(1) + '/' + A3(2) + '/'
     C                   EVAL      MSG = MSG + A3(3) + '/' + A3(4) + ']'
     C     MSG           DSPLY
      * N6: MOVEA V10 A3(4), V10 = 'ABCDEFGH'
      * gives [zzz/zzz/zzz/ABC]
     C                   EVAL      A3(1) = 'zzz'
     C                   EVAL      A3(2) = 'zzz'
     C                   EVAL      A3(3) = 'zzz'
     C                   EVAL      A3(4) = 'zzz'
     C                   EVAL      V10 = 'ABCDEFGH'
     C                   MOVEA     V10           A3(4)
     C                   EVAL      MSG = 'N6 [' + A3(1) + '/' + A3(2) + '/'
     C                   EVAL      MSG = MSG + A3(3) + '/' + A3(4) + ']'
     C     MSG           DSPLY
      * N7: MOVEA F10 A3, F10 = 'MNOP'
      * gives [MNO/P  /   / zz]
     C                   EVAL      A3(1) = 'zzz'
     C                   EVAL      A3(2) = 'zzz'
     C                   EVAL      A3(3) = 'zzz'
     C                   EVAL      A3(4) = 'zzz'
     C                   EVAL      F10 = 'MNOP'
     C                   MOVEA     F10           A3
     C                   EVAL      MSG = 'N7 [' + A3(1) + '/' + A3(2) + '/'
     C                   EVAL      MSG = MSG + A3(3) + '/' + A3(4) + ']'
     C     MSG           DSPLY
      * N8: MOVEA VS A3, VS = 'QR'
      * gives [QRz/zzz/zzz/zzz]
     C                   EVAL      A3(1) = 'zzz'
     C                   EVAL      A3(2) = 'zzz'
     C                   EVAL      A3(3) = 'zzz'
     C                   EVAL      A3(4) = 'zzz'
     C                   EVAL      VS = 'QR'
     C                   MOVEA     VS            A3
     C                   EVAL      MSG = 'N8 [' + A3(1) + '/' + A3(2) + '/'
     C                   EVAL      MSG = MSG + A3(3) + '/' + A3(4) + ']'
     C     MSG           DSPLY
      * N9: MOVEA AV A3, AV(1) = 'ab', AV(2) = 'cdef', AV(3) = 'g'
      * gives [ab / cd/efg/   ]
     C                   EVAL      A3(1) = 'zzz'
     C                   EVAL      A3(2) = 'zzz'
     C                   EVAL      A3(3) = 'zzz'
     C                   EVAL      A3(4) = 'zzz'
     C                   EVAL      AV(1) = 'ab'
     C                   EVAL      AV(2) = 'cdef'
     C                   EVAL      AV(3) = 'g'
     C                   MOVEA     AV            A3
     C                   EVAL      MSG = 'N9 [' + A3(1) + '/' + A3(2) + '/'
     C                   EVAL      MSG = MSG + A3(3) + '/' + A3(4) + ']'
     C     MSG           DSPLY
      * NA: MOVEA AV(2) A3, AV(1) = 'ab', AV(2) = 'cd', AV(3) = 'g'
      * gives [cd / g /  z/zzz]
     C                   EVAL      A3(1) = 'zzz'
     C                   EVAL      A3(2) = 'zzz'
     C                   EVAL      A3(3) = 'zzz'
     C                   EVAL      A3(4) = 'zzz'
     C                   EVAL      AV(1) = 'ab'
     C                   EVAL      AV(2) = 'cd'
     C                   EVAL      AV(3) = 'g'
     C                   MOVEA     AV(2)         A3
     C                   EVAL      MSG = 'NA [' + A3(1) + '/' + A3(2) + '/'
     C                   EVAL      MSG = MSG + A3(3) + '/' + A3(4) + ']'
     C     MSG           DSPLY
      * NB: MOVEA 'hello' A3
      * gives [hel/loz/zzz/zzz]
     C                   EVAL      A3(1) = 'zzz'
     C                   EVAL      A3(2) = 'zzz'
     C                   EVAL      A3(3) = 'zzz'
     C                   EVAL      A3(4) = 'zzz'
     C                   MOVEA     'hello'       A3
     C                   EVAL      MSG = 'NB [' + A3(1) + '/' + A3(2) + '/'
     C                   EVAL      MSG = MSG + A3(3) + '/' + A3(4) + ']'
     C     MSG           DSPLY
     C                   SETON                                        LR
