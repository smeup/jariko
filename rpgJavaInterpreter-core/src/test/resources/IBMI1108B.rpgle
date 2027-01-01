      * jariko #1108: MOVEA and MOVEA(P) starting past the end of the array
      * raise an error and move nothing. Every line run on IBM i (V7R5).
      * Run by: evaluation/Ibmi1108Test
      * RPG notes: fixed format; D lines declare, C lines are code. The
      * result A3(I) starts the move at element I. MONITOR ... ON-ERROR
      * catches an error. DSPLY is the output the test asserts on, SETON LR
      * ends the program.
      * A3 has 4 elements, I is 5 and 6: each line must be ERR [zzz].
     D MSG             S             52    VARYING
     D A3              S              3    DIM(4)
     D V10             S             10    VARYING
     D I               S              3P 0
     C                   EVAL      V10 = 'MNOP'
     C                   EVAL      A3(1) = 'zzz'
     C                   EVAL      A3(2) = 'zzz'
     C                   EVAL      A3(3) = 'zzz'
     C                   EVAL      A3(4) = 'zzz'
     C                   EVAL      I = 5
     C                   MONITOR
     C                   MOVEA(P)  V10           A3(I)
     C                   EVAL      MSG = 'P5 [' + A3(4) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'P5 ERR [' + A3(4) + ']'
     C                   ENDMON
     C     MSG           DSPLY
     C                   EVAL      A3(1) = 'zzz'
     C                   EVAL      A3(2) = 'zzz'
     C                   EVAL      A3(3) = 'zzz'
     C                   EVAL      A3(4) = 'zzz'
     C                   EVAL      I = 6
     C                   MONITOR
     C                   MOVEA(P)  V10           A3(I)
     C                   EVAL      MSG = 'P6 [' + A3(4) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'P6 ERR [' + A3(4) + ']'
     C                   ENDMON
     C     MSG           DSPLY
     C                   EVAL      A3(1) = 'zzz'
     C                   EVAL      A3(2) = 'zzz'
     C                   EVAL      A3(3) = 'zzz'
     C                   EVAL      A3(4) = 'zzz'
     C                   EVAL      I = 5
     C                   MONITOR
     C                   MOVEA     V10           A3(I)
     C                   EVAL      MSG = 'N5 [' + A3(4) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'N5 ERR [' + A3(4) + ']'
     C                   ENDMON
     C     MSG           DSPLY
     C                   EVAL      A3(1) = 'zzz'
     C                   EVAL      A3(2) = 'zzz'
     C                   EVAL      A3(3) = 'zzz'
     C                   EVAL      A3(4) = 'zzz'
     C                   EVAL      I = 6
     C                   MONITOR
     C                   MOVEA     V10           A3(I)
     C                   EVAL      MSG = 'N6 [' + A3(4) + ']'
     C                   ON-ERROR
     C                   EVAL      MSG = 'N6 ERR [' + A3(4) + ']'
     C                   ENDMON
     C     MSG           DSPLY
     C                   SETON                                        LR
