      * jariko #990, #1180: MOVEA of fields, arrays and indicators into *IN
      * and *IN(nn), with (P), and with a wrong index. Every line run on
      * IBM i (V7R5, CCSID 280).
      * Run by: evaluation/Ibmi990Test
      * RPG notes: fixed format; D lines declare, C lines are code. MOVEA
      * sets one indicator per character from *IN(nn) on ('1' on) and leaves
      * the rest unchanged, (P) sets the rest off. 121 is the status of a
      * wrong array index. DSPLY is the output the test asserts on, SETON LR
      * ends the program.
     D R               S             52    VARYING
     D FLAGS           S               N   DIM(6)
     D CH              S              1    DIM(6)
     D AV              S              3    DIM(3)
     D C3              S              3
     D I               S              3P 0
      * Common data: CH = 110100, FLAGS = 010100, AV = 101 110 000
     C                   EVAL      AV(1) = '101'
     C                   EVAL      AV(2) = '110'
     C                   EVAL      AV(3) = '000'
     C                   EVAL      CH = '0'
     C                   EVAL      CH(1) = '1'
     C                   EVAL      CH(2) = '1'
     C                   EVAL      CH(4) = '1'
     C                   EVAL      FLAGS = *OFF
     C                   EVAL      FLAGS(2) = *ON
     C                   EVAL      FLAGS(4) = *ON
      * X1: MOVEA FLAGS(2) *IN(31) gives 1010011
     C                   EVAL      *IN31 = *ON
     C                   EVAL      *IN32 = *ON
     C                   EVAL      *IN33 = *ON
     C                   EVAL      *IN34 = *ON
     C                   EVAL      *IN35 = *ON
     C                   EVAL      *IN36 = *ON
     C                   EVAL      *IN37 = *ON
     C                   MOVEA     FLAGS(2)      *IN(31)
     C                   EVAL      R = 'X1 '
     C                   EVAL      R = R + *IN31
     C                   EVAL      R = R + *IN32
     C                   EVAL      R = R + *IN33
     C                   EVAL      R = R + *IN34
     C                   EVAL      R = R + *IN35
     C                   EVAL      R = R + *IN36
     C                   EVAL      R = R + *IN37
     C     R             DSPLY
      * X2: MOVEA CH(2) *IN(31) gives 1010011
     C                   EVAL      *IN31 = *ON
     C                   EVAL      *IN32 = *ON
     C                   EVAL      *IN33 = *ON
     C                   EVAL      *IN34 = *ON
     C                   EVAL      *IN35 = *ON
     C                   EVAL      *IN36 = *ON
     C                   EVAL      *IN37 = *ON
     C                   MOVEA     CH(2)         *IN(31)
     C                   EVAL      R = 'X2 '
     C                   EVAL      R = R + *IN31
     C                   EVAL      R = R + *IN32
     C                   EVAL      R = R + *IN33
     C                   EVAL      R = R + *IN34
     C                   EVAL      R = R + *IN35
     C                   EVAL      R = R + *IN36
     C                   EVAL      R = R + *IN37
     C     R             DSPLY
      * X3: MOVEA CH *IN(31) gives 1101001
     C                   EVAL      *IN31 = *ON
     C                   EVAL      *IN32 = *ON
     C                   EVAL      *IN33 = *ON
     C                   EVAL      *IN34 = *ON
     C                   EVAL      *IN35 = *ON
     C                   EVAL      *IN36 = *ON
     C                   EVAL      *IN37 = *ON
     C                   MOVEA     CH            *IN(31)
     C                   EVAL      R = 'X3 '
     C                   EVAL      R = R + *IN31
     C                   EVAL      R = R + *IN32
     C                   EVAL      R = R + *IN33
     C                   EVAL      R = R + *IN34
     C                   EVAL      R = R + *IN35
     C                   EVAL      R = R + *IN36
     C                   EVAL      R = R + *IN37
     C     R             DSPLY
      * X4: MOVEA FLAGS *IN(31) gives 0101001
     C                   EVAL      *IN31 = *ON
     C                   EVAL      *IN32 = *ON
     C                   EVAL      *IN33 = *ON
     C                   EVAL      *IN34 = *ON
     C                   EVAL      *IN35 = *ON
     C                   EVAL      *IN36 = *ON
     C                   EVAL      *IN37 = *ON
     C                   MOVEA     FLAGS         *IN(31)
     C                   EVAL      R = 'X4 '
     C                   EVAL      R = R + *IN31
     C                   EVAL      R = R + *IN32
     C                   EVAL      R = R + *IN33
     C                   EVAL      R = R + *IN34
     C                   EVAL      R = R + *IN35
     C                   EVAL      R = R + *IN36
     C                   EVAL      R = R + *IN37
     C     R             DSPLY
      * X5: MOVEA FLAGS *IN gives 010100111
     C                   EVAL      *IN01 = *ON
     C                   EVAL      *IN02 = *ON
     C                   EVAL      *IN03 = *ON
     C                   EVAL      *IN04 = *ON
     C                   EVAL      *IN05 = *ON
     C                   EVAL      *IN06 = *ON
     C                   EVAL      *IN07 = *ON
     C                   EVAL      *IN08 = *ON
     C                   EVAL      *IN09 = *ON
     C                   MOVEA     FLAGS         *IN
     C                   EVAL      R = 'X5 '
     C                   EVAL      R = R + *IN01
     C                   EVAL      R = R + *IN02
     C                   EVAL      R = R + *IN03
     C                   EVAL      R = R + *IN04
     C                   EVAL      R = R + *IN05
     C                   EVAL      R = R + *IN06
     C                   EVAL      R = R + *IN07
     C                   EVAL      R = R + *IN08
     C                   EVAL      R = R + *IN09
     C     R             DSPLY
      * X6: MOVEA CH *IN gives 110100111
     C                   EVAL      *IN01 = *ON
     C                   EVAL      *IN02 = *ON
     C                   EVAL      *IN03 = *ON
     C                   EVAL      *IN04 = *ON
     C                   EVAL      *IN05 = *ON
     C                   EVAL      *IN06 = *ON
     C                   EVAL      *IN07 = *ON
     C                   EVAL      *IN08 = *ON
     C                   EVAL      *IN09 = *ON
     C                   MOVEA     CH            *IN
     C                   EVAL      R = 'X6 '
     C                   EVAL      R = R + *IN01
     C                   EVAL      R = R + *IN02
     C                   EVAL      R = R + *IN03
     C                   EVAL      R = R + *IN04
     C                   EVAL      R = R + *IN05
     C                   EVAL      R = R + *IN06
     C                   EVAL      R = R + *IN07
     C                   EVAL      R = R + *IN08
     C                   EVAL      R = R + *IN09
     C     R             DSPLY
      * X7: MOVEA(P) '0' *IN(31) gives 0000000
     C                   EVAL      *IN31 = *ON
     C                   EVAL      *IN32 = *ON
     C                   EVAL      *IN33 = *ON
     C                   EVAL      *IN34 = *ON
     C                   EVAL      *IN35 = *ON
     C                   EVAL      *IN36 = *ON
     C                   EVAL      *IN37 = *ON
     C                   MOVEA(P)  '0'           *IN(31)
     C                   EVAL      R = 'X7 '
     C                   EVAL      R = R + *IN31
     C                   EVAL      R = R + *IN32
     C                   EVAL      R = R + *IN33
     C                   EVAL      R = R + *IN34
     C                   EVAL      R = R + *IN35
     C                   EVAL      R = R + *IN36
     C                   EVAL      R = R + *IN37
     C     R             DSPLY
      * X8: MOVEA(P) '01' *IN gives 010000000
     C                   EVAL      *IN01 = *ON
     C                   EVAL      *IN02 = *ON
     C                   EVAL      *IN03 = *ON
     C                   EVAL      *IN04 = *ON
     C                   EVAL      *IN05 = *ON
     C                   EVAL      *IN06 = *ON
     C                   EVAL      *IN07 = *ON
     C                   EVAL      *IN08 = *ON
     C                   EVAL      *IN09 = *ON
     C                   MOVEA(P)  '01'          *IN
     C                   EVAL      R = 'X8 '
     C                   EVAL      R = R + *IN01
     C                   EVAL      R = R + *IN02
     C                   EVAL      R = R + *IN03
     C                   EVAL      R = R + *IN04
     C                   EVAL      R = R + *IN05
     C                   EVAL      R = R + *IN06
     C                   EVAL      R = R + *IN07
     C                   EVAL      R = R + *IN08
     C                   EVAL      R = R + *IN09
     C     R             DSPLY
      * X9: MOVEA(P) C3 *IN(31) gives 0100000
     C                   EVAL      *IN31 = *ON
     C                   EVAL      *IN32 = *ON
     C                   EVAL      *IN33 = *ON
     C                   EVAL      *IN34 = *ON
     C                   EVAL      *IN35 = *ON
     C                   EVAL      *IN36 = *ON
     C                   EVAL      *IN37 = *ON
     C                   EVAL      C3 = '010'
     C                   MOVEA(P)  C3            *IN(31)
     C                   EVAL      R = 'X9 '
     C                   EVAL      R = R + *IN31
     C                   EVAL      R = R + *IN32
     C                   EVAL      R = R + *IN33
     C                   EVAL      R = R + *IN34
     C                   EVAL      R = R + *IN35
     C                   EVAL      R = R + *IN36
     C                   EVAL      R = R + *IN37
     C     R             DSPLY
      * XA: MOVEA(P) CH(4) *IN(31) gives 1000000
     C                   EVAL      *IN31 = *ON
     C                   EVAL      *IN32 = *ON
     C                   EVAL      *IN33 = *ON
     C                   EVAL      *IN34 = *ON
     C                   EVAL      *IN35 = *ON
     C                   EVAL      *IN36 = *ON
     C                   EVAL      *IN37 = *ON
     C                   MOVEA(P)  CH(4)         *IN(31)
     C                   EVAL      R = 'XA '
     C                   EVAL      R = R + *IN31
     C                   EVAL      R = R + *IN32
     C                   EVAL      R = R + *IN33
     C                   EVAL      R = R + *IN34
     C                   EVAL      R = R + *IN35
     C                   EVAL      R = R + *IN36
     C                   EVAL      R = R + *IN37
     C     R             DSPLY
      * XB: MOVEA AV *IN(31) gives 1011100
     C                   EVAL      *IN31 = *ON
     C                   EVAL      *IN32 = *ON
     C                   EVAL      *IN33 = *ON
     C                   EVAL      *IN34 = *ON
     C                   EVAL      *IN35 = *ON
     C                   EVAL      *IN36 = *ON
     C                   EVAL      *IN37 = *ON
     C                   MOVEA     AV            *IN(31)
     C                   EVAL      R = 'XB '
     C                   EVAL      R = R + *IN31
     C                   EVAL      R = R + *IN32
     C                   EVAL      R = R + *IN33
     C                   EVAL      R = R + *IN34
     C                   EVAL      R = R + *IN35
     C                   EVAL      R = R + *IN36
     C                   EVAL      R = R + *IN37
     C     R             DSPLY
      * XC: MOVEA AV(2) *IN(31) gives 1100001
     C                   EVAL      *IN31 = *ON
     C                   EVAL      *IN32 = *ON
     C                   EVAL      *IN33 = *ON
     C                   EVAL      *IN34 = *ON
     C                   EVAL      *IN35 = *ON
     C                   EVAL      *IN36 = *ON
     C                   EVAL      *IN37 = *ON
     C                   MOVEA     AV(2)         *IN(31)
     C                   EVAL      R = 'XC '
     C                   EVAL      R = R + *IN31
     C                   EVAL      R = R + *IN32
     C                   EVAL      R = R + *IN33
     C                   EVAL      R = R + *IN34
     C                   EVAL      R = R + *IN35
     C                   EVAL      R = R + *IN36
     C                   EVAL      R = R + *IN37
     C     R             DSPLY
      * XD: MOVEA *IN31 *IN(41) gives 01111
     C                   EVAL      *IN41 = *ON
     C                   EVAL      *IN42 = *ON
     C                   EVAL      *IN43 = *ON
     C                   EVAL      *IN44 = *ON
     C                   EVAL      *IN45 = *ON
     C                   EVAL      *IN31 = *OFF
     C                   MOVEA     *IN31         *IN(41)
     C                   EVAL      R = 'XD '
     C                   EVAL      R = R + *IN41
     C                   EVAL      R = R + *IN42
     C                   EVAL      R = R + *IN43
     C                   EVAL      R = R + *IN44
     C                   EVAL      R = R + *IN45
     C     R             DSPLY
      * Y1: *IN(31) *IN(41) does not compile (RNF5107) with I = 0 gives 00121
      * XE removed: MOVEA *IN(31) *IN(41) does not compile (RNF5107)
     C                   EVAL      I = 0
     C                   MONITOR
     C                   MOVEA     '1'           *IN(I)
     C                   EVAL      R = 'Y1 moved'
     C                   ON-ERROR  121
     C                   EVAL      R = 'Y1 00121'
     C                   ENDMON
     C     R             DSPLY
      * Y2: MOVEA '1' *IN(I) with I = 100 gives 00121
     C                   EVAL      I = 100
     C                   MONITOR
     C                   MOVEA     '1'           *IN(I)
     C                   EVAL      R = 'Y2 moved'
     C                   ON-ERROR  121
     C                   EVAL      R = 'Y2 00121'
     C                   ENDMON
     C     R             DSPLY
      * Y3: MOVEA '1' *IN(I) with I = 105 gives 00121
     C                   EVAL      I = 105
     C                   MONITOR
     C                   MOVEA     '1'           *IN(I)
     C                   EVAL      R = 'Y3 moved'
     C                   ON-ERROR  121
     C                   EVAL      R = 'Y3 00121'
     C                   ENDMON
     C     R             DSPLY
      * Y4: MOVEA *ALL'10' *IN(I) with I = 0 gives 00121
     C                   EVAL      I = 0
     C                   MONITOR
     C                   MOVEA     *ALL'10'      *IN(I)
     C                   EVAL      R = 'Y4 moved'
     C                   ON-ERROR  121
     C                   EVAL      R = 'Y4 00121'
     C                   ENDMON
     C     R             DSPLY
      * Y5: MOVEA *ALL'10' *IN(I) with I = 105 gives 00121
     C                   EVAL      I = 105
     C                   MONITOR
     C                   MOVEA     *ALL'10'      *IN(I)
     C                   EVAL      R = 'Y5 moved'
     C                   ON-ERROR  121
     C                   EVAL      R = 'Y5 00121'
     C                   ENDMON
     C     R             DSPLY
      * Y6: MOVEA *ON *IN(I) with I = 105 gives 00121
     C                   EVAL      I = 105
     C                   MONITOR
     C                   MOVEA     *ON           *IN(I)
     C                   EVAL      R = 'Y6 moved'
     C                   ON-ERROR  121
     C                   EVAL      R = 'Y6 00121'
     C                   ENDMON
     C     R             DSPLY
      * Y7: MOVEA CH *IN(I) with I = 105 gives 00121
     C                   EVAL      I = 105
     C                   MONITOR
     C                   MOVEA     CH            *IN(I)
     C                   EVAL      R = 'Y7 moved'
     C                   ON-ERROR  121
     C                   EVAL      R = 'Y7 00121'
     C                   ENDMON
     C     R             DSPLY
     C                   SETON                                        LR
