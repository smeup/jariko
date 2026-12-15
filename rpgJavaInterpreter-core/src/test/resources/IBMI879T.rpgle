     DDS1              DS
     D S1                             4A
     D Z1                             5S 0
     D P1                             7P 2
     D I1                            10I 0
     DR                S             40
     C                   EVAL      S1 = 'abcd'
     C                   EVAL      Z1 = 12345
     C                   EVAL      P1 = 123.45
     C                   EVAL      I1 = 99
     C                   CLEAR                   DS1
     C                   EVAL      R = '[' + S1 + ']'
     C     R             DSPLY
     C                   EVAL      R = %CHAR(Z1)
     C     R             DSPLY
     C                   EVAL      R = %CHAR(P1)
     C     R             DSPLY
     C                   EVAL      R = %CHAR(I1)
     C     R             DSPLY
     C                   SETON                                        LR
