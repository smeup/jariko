     V* ==============================================================
     V* An element written into a packed (or blank type with decimals)
     V* array subfield of a DS must be stored packed (11 bytes for 20,6
     V* digits) and be readable back. Reproduces D5AP26B: £6I(1)=£6LIM(1)
     V* ==============================================================
     D DSX             DS
     D  XPE                           2    DIM(20)
     D  XLIM                         21  6 DIM(20) INZ
     D  XPK                          20P 6 DIM(20) INZ
     D  XPN                          10P 2 DIM(20) INZ
     D MSG             S             50
      *
     C                   EVAL      XLIM(1)=105508.61
     C                   EVAL      XLIM(2)=-2294.67
     C                   EVAL      XPK(1)=XLIM(1)
     C                   EVAL      XPK(2)=XLIM(2)
     C                   EVAL      XPN(3)=-12.5
     C                   EVAL      MSG=%CHAR(XPK(1))
     C     MSG           DSPLY
     C                   EVAL      MSG=%CHAR(XPK(2))
     C     MSG           DSPLY
     C                   EVAL      MSG=%CHAR(XPN(3))
     C     MSG           DSPLY
     C                   SETON                                        LR
