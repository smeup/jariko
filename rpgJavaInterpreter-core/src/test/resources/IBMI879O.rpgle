     DDSO              DS                  OCCURS(3)
     D C                              3A
     D Z                              3S 0
     D P                              5P 2
     DR                S             30
     DI                S              3  0
     C                   DO        3             I
     C     I             OCCUR     DSO
     C                   EVAL      C = 'abc'
     C                   EVAL      Z = 123
     C                   EVAL      P = 4.56
     C                   ENDDO
     C     2             OCCUR     DSO
     C                   CLEAR                   DSO
     C                   DO        3             I
     C     I             OCCUR     DSO
     C                   EVAL      R = %CHAR(I) + ' [' + C + '] ' + %CHAR(Z)
     C     R             DSPLY
     C                   EVAL      R = %CHAR(I) + ' P ' + %CHAR(P)
     C     R             DSPLY
     C                   ENDDO
     C                   SETON                                        LR
