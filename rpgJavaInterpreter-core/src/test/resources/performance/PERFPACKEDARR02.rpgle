      * Benchmark of the conversion of a packed array subfield of a data
      * structure to a string (ProjectedArrayValue.takeAll, via coerce to StringType).
      * 20 rounds x (99 elements written, array converted to string).
      * The DSPLY checksum must not change with an optimization: 20 rounds,
      * final sum of I*3+20 over I=1..99 = 3*4950+20*99 = 16830.
     D DSX             DS
     D  XPE                           2    DIM(99)
     D  XIM                          20P 6 DIM(99) INZ
     D XSTR            S           1089
     D Tot             S             21  6
     D I               S              5  0
     D R               S              5  0
     D TotChar         S             30A
      *
     C                   DO        20            R
     C                   DO        99            I
     C                   EVAL      XIM(I)=I*3+R
     C                   ENDDO
     C                   EVAL      XSTR=XIM
     C                   ENDDO
     C                   CLEAR                   Tot
     C                   DO        99            I
     C                   EVAL      Tot=Tot+XIM(I)
     C                   ENDDO
     C                   EVAL      TotChar=%CHAR(Tot)
     C     TotChar       DSPLY
     C                   SETON                                        LR
