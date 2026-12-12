      * Benchmark of writes and reads of packed array subfields of a data
      * structure (ProjectedArrayValue.setElement/getElement).
      * 20 rounds x 99 elements written, then the 99 elements read back.
      * The DSPLY checksum must not change with an optimization:
      * sum over R=1..20 and I=1..99 of (3*I+R) = 317790.
     D DSX             DS
     D  XPE                           2    DIM(99)
     D  XIM                          20P 6 DIM(99) INZ
     D Tot             S             21  6
     D I               S              5  0
     D R               S              5  0
     D TotChar         S             30A
      *
     C                   DO        20            R
     C                   DO        99            I
     C                   EVAL      XIM(I)=XIM(I)+I*3+R
     C                   ENDDO
     C                   ENDDO
     C                   CLEAR                   Tot
     C                   DO        99            I
     C                   EVAL      Tot=Tot+XIM(I)
     C                   ENDDO
     C                   EVAL      TotChar=%CHAR(Tot)
     C     TotChar       DSPLY
     C                   SETON                                        LR
