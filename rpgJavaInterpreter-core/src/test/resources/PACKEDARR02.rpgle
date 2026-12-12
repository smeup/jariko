     V* A packed element is written and read back: the last byte of the packed encoding can be a
     V* whitespace character (0x0D: negative, last digit 0, odd number of digits) that must not be trimmed.
     D DSX             DS
     D  XPE                           2    DIM(20)
     D  XI                           20P 6 DIM(20) INZ
     D XO              S             20P 6 DIM(20) INZ
     D MSG             S             50
     C                   EVAL      XO(1)=3.25
     C                   EVAL      XI(1)=XO(1)
     C                   EVAL      MSG=%CHAR(XI(1))
     C     MSG           DSPLY
     C                   EVAL      XO(1)=-3.25
     C                   EVAL      XI(1)=XO(1)
     C                   EVAL      MSG=%CHAR(XI(1))
     C     MSG           DSPLY
     C                   EVAL      XO(1)=12.5
     C                   EVAL      XI(1)=XO(1)
     C                   EVAL      MSG=%CHAR(XI(1))
     C     MSG           DSPLY
     C                   EVAL      XO(1)=-12.5
     C                   EVAL      XI(1)=XO(1)
     C                   EVAL      MSG=%CHAR(XI(1))
     C     MSG           DSPLY
     C                   EVAL      XO(1)=-100
     C                   EVAL      XI(1)=XO(1)
     C                   EVAL      MSG=%CHAR(XI(1))
     C     MSG           DSPLY
     C                   EVAL      XO(1)=100
     C                   EVAL      XI(1)=XO(1)
     C                   EVAL      MSG=%CHAR(XI(1))
     C     MSG           DSPLY
     C                   EVAL      XO(1)=-105508.61
     C                   EVAL      XI(1)=XO(1)
     C                   EVAL      MSG=%CHAR(XI(1))
     C     MSG           DSPLY
     C                   EVAL      XO(1)=1.000001
     C                   EVAL      XI(1)=XO(1)
     C                   EVAL      MSG=%CHAR(XI(1))
     C     MSG           DSPLY
     C                   EVAL      XO(1)=-1.000001
     C                   EVAL      XI(1)=XO(1)
     C                   EVAL      MSG=%CHAR(XI(1))
     C     MSG           DSPLY
     C                   SETON                                        LR
