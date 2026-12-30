      * jariko #1099: MOVEL(P) into a negative field loses the old sign.
      * The cases are those of the IBM i grid with the same names.
     DM                S             52
     DC3               S              3
     DZ30              S              3S 0
     DZ50              S              5S 0
     DP72              S              7P 2
     DP96              S              9P 6
     DI10              S             10I 0
     DR50              S              5P 0
     DIND              S              1N
     C                   EVAL      C3 = '12'
     C                   EVAL      P96 = -111.111111
     C                   MOVEL(P)  C3            P96
     C                   EVAL      M = 'MVL096 [' + %CHAR(P96) + ']'
     C     M             DSPLY
     C                   Z-ADD     45            Z30
     C                   EVAL      P96 = -111.111111
     C                   MOVEL(P)  Z30           P96
     C                   EVAL      M = 'MVL116 [' + %CHAR(P96) + ']'
     C     M             DSPLY
     C                   Z-SUB     123           Z50
     C                   Z-ADD     99999         R50
     C                   MOVEL(P)  Z50           R50
     C                   EVAL      M = 'MVL119 [' + %CHAR(R50) + ']'
     C     M             DSPLY
     C                   Z-SUB     123           Z50
     C                   EVAL      P96 = -111.111111
     C                   MOVEL(P)  Z50           P96
     C                   EVAL      M = 'MVL120 [' + %CHAR(P96) + ']'
     C     M             DSPLY
     C                   EVAL      P72 = -12.34
     C                   Z-ADD     99999         R50
     C                   MOVEL(P)  P72           R50
     C                   EVAL      M = 'MVL123 [' + %CHAR(R50) + ']'
     C     M             DSPLY
     C                   EVAL      P72 = -12.34
     C                   EVAL      P96 = -111.111111
     C                   MOVEL(P)  P72           P96
     C                   EVAL      M = 'MVL124 [' + %CHAR(P96) + ']'
     C     M             DSPLY
     C                   Z-ADD     99999         R50
     C                   MOVEL(P)  -12.5         R50
     C                   EVAL      M = 'MVL127 [' + %CHAR(R50) + ']'
     C     M             DSPLY
     C                   EVAL      P96 = -111.111111
     C                   MOVEL(P)  -12.5         P96
     C                   EVAL      M = 'MVL128 [' + %CHAR(P96) + ']'
     C     M             DSPLY
     C                   EVAL      I10 = -7
     C                   EVAL      P96 = -111.111111
     C                   MOVEL(P)  I10           P96
     C                   EVAL      M = 'MVL132 [' + %CHAR(P96) + ']'
     C     M             DSPLY
     C                   EVAL      IND = *ON
     C                   EVAL      P96 = -111.111111
     C                   MOVEL(P)  IND           P96
     C                   EVAL      M = 'MVL136 [' + %CHAR(P96) + ']'
     C     M             DSPLY
     C                   SETON                                        LR
