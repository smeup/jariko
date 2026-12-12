     V* A DS with a packed array subfield copied through a string and back (as a DS passed by PARM
     V* to another program): the elements keep their fixed width, the sign and the value.
     D DSA             DS
     D  XI                           20P 6 DIM(3)
     D DSB             DS
     D  YI                           20P 6 DIM(3)
     D XSTR            S             33
     D MSG             S             50
      *
     C                   EVAL      XI(1)=-4889.81
     C                   EVAL      XI(2)=4852.83
     C                   EVAL      XI(3)=-1
     C                   EVAL      XSTR=XI
     C                   EVAL      DSB=XSTR
     C                   EVAL      MSG=%CHAR(YI(1))
     C     MSG           DSPLY
     C                   EVAL      MSG=%CHAR(YI(2))
     C     MSG           DSPLY
     C                   EVAL      MSG=%CHAR(YI(3))
     C     MSG           DSPLY
     C                   SETON                                        LR
