     V* ==============================================================
     V* An element written into a zoned array subfield of a DS must be
     V* readable back: element by element and by the whole array (XFOOT).
     V* ==============================================================
     D DSX             DS
     D  XPE                           2    DIM(20)
     D  XIM                          21  6 DIM(20) INZ
     D WI              S             21  6 DIM(20)
     D XTOT            S             21  6
     D MSG             S             50
      *
     C                   EVAL      WI(1)=11473.3
     C                   EVAL      WI(2)=-2294.67
     C                   ADD       WI(1)         XIM(1)
     C                   ADD       WI(2)         XIM(2)
     C                   XFOOT     XIM           XTOT
     C                   EVAL      MSG=%CHAR(XIM(1))
     C     MSG           DSPLY
     C                   EVAL      MSG=%CHAR(XIM(2))
     C     MSG           DSPLY
     C                   EVAL      MSG=%CHAR(XTOT)
     C     MSG           DSPLY
     C                   SETON                                        LR
