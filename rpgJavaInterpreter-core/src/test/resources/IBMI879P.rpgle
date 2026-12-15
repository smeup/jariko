     DDSO              DS                  OCCURS(3)
     D Z                       1      3S 0
     D ALL                     1      3
     DDSF              DS                  OCCURS(3)
     D FALL                    1      3
     D FZ                      1      3S 0
     DR                S             30
     DI                S              3  0
     C                   DO        3             I
     C     I             OCCUR     DSO
     C                   EVAL      Z = 123
     C     I             OCCUR     DSF
     C                   EVAL      FZ = 123
     C                   ENDDO
     C     2             OCCUR     DSO
     C                   CLEAR                   DSO
     C     2             OCCUR     DSF
     C                   CLEAR                   DSF
     C                   DO        3             I
     C     I             OCCUR     DSO
     C                   EVAL      R = 'last ' + %CHAR(I) + ' [' + ALL + ']'
     C     R             DSPLY
     C     I             OCCUR     DSF
     C                   EVAL      R = 'first ' + %CHAR(I) + ' [' + FALL + ']'
     C     R             DSPLY
     C                   ENDDO
     C                   SETON                                        LR
