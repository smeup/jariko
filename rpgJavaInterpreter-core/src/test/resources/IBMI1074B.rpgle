     D AI              S             10I 0 DIM(5)
     D AU              S              5U 0 DIM(5)
     D AB              S              4B 0 DIM(5)
     D AP              S              5P 2 DIM(5)
     D SI              S             10I 0
     D DS1             DS
     D  XI                                 LIKE(AI) INZ
     D  XU                                 LIKE(AU) INZ
     D  XB                                 LIKE(AB) INZ
     D  XP                                 LIKE(AP) INZ
     D  XS                                 LIKE(SI) INZ
     D MSG             S             50
     C                   EVAL      MSG='1 I '+%CHAR(XI)
     C     MSG           DSPLY
     C                   EVAL      MSG='2 U '+%CHAR(XU)
     C     MSG           DSPLY
     C                   EVAL      MSG='3 B '+%CHAR(XB)
     C     MSG           DSPLY
     C                   EVAL      MSG='4 P '+%CHAR(XP)
     C     MSG           DSPLY
     C                   EVAL      MSG='5 SCALAR I '+%CHAR(XS)
     C     MSG           DSPLY
     C                   SETON                                        LR
