      * MOVEA of a character value into the indicators (jariko #919)
     DV                S              4    INZ('0110')
     DR                S             60    VARYING
     DX                S              2  0 INZ(70)
     C                   SETOFF                                       313233
     C                   SETON                                        34
     C                   MOVEA     '101'         *IN(31)
     C                   EVAL      R = 'M01'
     C                   EVAL      R = R + '-' + %CHAR(*IN31)
     C                   EVAL      R = R + '-' + %CHAR(*IN32)
     C                   EVAL      R = R + '-' + %CHAR(*IN33)
     C                   EVAL      R = R + '-' + %CHAR(*IN34)
     C                   EVAL      R = R + '-' + %CHAR(*IN35)
     C     R             DSPLY
     C                   EVAL      *IN41 = *ON
     C                   EVAL      *IN45 = *ON
     C                   MOVEA     V             *IN(41)
     C                   EVAL      R = 'M02'
     C                   EVAL      R = R + '-' + %CHAR(*IN41)
     C                   EVAL      R = R + '-' + %CHAR(*IN42)
     C                   EVAL      R = R + '-' + %CHAR(*IN43)
     C                   EVAL      R = R + '-' + %CHAR(*IN44)
     C                   EVAL      R = R + '-' + %CHAR(*IN45)
     C     R             DSPLY
     C                   MOVEA     '1111'        *IN(97)
     C                   EVAL      R = 'M03'
     C                   EVAL      R = R + '-' + %CHAR(*IN96)
     C                   EVAL      R = R + '-' + %CHAR(*IN97)
     C                   EVAL      R = R + '-' + %CHAR(*IN98)
     C                   EVAL      R = R + '-' + %CHAR(*IN99)
     C     R             DSPLY
     C                   MOVEA     *ALL'1'       *IN(61)
     C                   EVAL      R = 'M04'
     C                   EVAL      R = R + '-' + %CHAR(*IN60)
     C                   EVAL      R = R + '-' + %CHAR(*IN61)
     C                   EVAL      R = R + '-' + %CHAR(*IN62)
     C                   EVAL      R = R + '-' + %CHAR(*IN80)
     C                   EVAL      R = R + '-' + %CHAR(*IN99)
     C     R             DSPLY
     C                   MOVEA     *OFF          *IN(61)
     C                   EVAL      R = 'M05'
     C                   EVAL      R = R + '-' + %CHAR(*IN61)
     C                   EVAL      R = R + '-' + %CHAR(*IN62)
     C                   EVAL      R = R + '-' + %CHAR(*IN80)
     C                   EVAL      R = R + '-' + %CHAR(*IN99)
     C     R             DSPLY
     C                   EVAL      *IN01 = *ON
     C                   EVAL      *IN04 = *ON
     C                   MOVEA     '011'         *IN
     C                   EVAL      R = 'M06'
     C                   EVAL      R = R + '-' + %CHAR(*IN01)
     C                   EVAL      R = R + '-' + %CHAR(*IN02)
     C                   EVAL      R = R + '-' + %CHAR(*IN03)
     C                   EVAL      R = R + '-' + %CHAR(*IN04)
     C     R             DSPLY
     C                   MOVEA     '1'           *IN(50)
     C                   EVAL      R = 'M07'
     C                   EVAL      R = R + '-' + %CHAR(*IN49)
     C                   EVAL      R = R + '-' + %CHAR(*IN50)
     C                   EVAL      R = R + '-' + %CHAR(*IN51)
     C     R             DSPLY
     C                   EVAL      *IN72 = *ON
     C                   MOVEA     '10'          *IN(X)
     C                   EVAL      R = 'M08'
     C                   EVAL      R = R + '-' + %CHAR(*IN69)
     C                   EVAL      R = R + '-' + %CHAR(*IN70)
     C                   EVAL      R = R + '-' + %CHAR(*IN71)
     C                   EVAL      R = R + '-' + %CHAR(*IN72)
     C     R             DSPLY
     C                   SETON                                        LR
