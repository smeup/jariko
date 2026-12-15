     DV1               S             10    VARYING INZ(*ZEROS)
     DV2               S             10    VARYING INZ('ab')
     DV3               S             10    VARYING INZ('ab')
     DR                S             40
     DL                S              3  0
     C                   EVAL      L = %LEN(V1)
     C                   EVAL      R = 'inz len ' + %CHAR(L)
     C     R             DSPLY
     C                   EVAL      R = 'inz [' + V1 + ']'
     C     R             DSPLY
     C                   EVAL      V2 = *ZEROS
     C                   EVAL      L = %LEN(V2)
     C                   EVAL      R = 'eval len ' + %CHAR(L)
     C     R             DSPLY
     C                   EVAL      R = 'eval [' + V2 + ']'
     C     R             DSPLY
     C                   MOVEL     *ZEROS        V3
     C                   EVAL      L = %LEN(V3)
     C                   EVAL      R = 'movel len ' + %CHAR(L)
     C     R             DSPLY
     C                   EVAL      R = 'movel [' + V3 + ']'
     C     R             DSPLY
     C                   SETON                                        LR
