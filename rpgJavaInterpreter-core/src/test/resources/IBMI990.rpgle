      * jariko #990: MOVEA into an indicator array: figurative constants,
      * character values, fields, arrays, indicators and a data structure.
      * Every line run on IBM i (V7R5, CCSID 280).
      * Run by: evaluation/Ibmi990Test
      * RPG notes: fixed format; D lines declare, C lines are code. A result
      * FLAGS(3) starts from element 3. MOVEA moves one character for each
      * indicator ('1' on) and leaves the rest unchanged, (P) sets the rest
      * off. DSPLY is the output the test asserts on, SETON LR ends.
     D R               S             52    VARYING
     D FLAGS           S               N   DIM(6)
     D CH              S              1    DIM(6)
     D DS              DS
     D  G                              N   DIM(4)
     D I               S              3P 0
     D DS2             DS
     D  TXT                           3
     D C3              S              3
     D V               S              3    VARYING
      * V1: MOVEA *ZEROS FLAGS(3) gives 110000
     C                   EVAL      FLAGS = *ON
     C                   MOVEA     *ZEROS        FLAGS(3)
     C                   EVAL      R = 'V1 '
     C                   EVAL      R = R + FLAGS(1)
     C                   EVAL      R = R + FLAGS(2)
     C                   EVAL      R = R + FLAGS(3)
     C                   EVAL      R = R + FLAGS(4)
     C                   EVAL      R = R + FLAGS(5)
     C                   EVAL      R = R + FLAGS(6)
     C     R             DSPLY
      * V2: MOVEA *OFF FLAGS(3) gives 110000
     C                   EVAL      FLAGS = *ON
     C                   MOVEA     *OFF          FLAGS(3)
     C                   EVAL      R = 'V2 '
     C                   EVAL      R = R + FLAGS(1)
     C                   EVAL      R = R + FLAGS(2)
     C                   EVAL      R = R + FLAGS(3)
     C                   EVAL      R = R + FLAGS(4)
     C                   EVAL      R = R + FLAGS(5)
     C                   EVAL      R = R + FLAGS(6)
     C     R             DSPLY
      * V3: MOVEA *ON FLAGS(3) gives 001111
     C                   EVAL      FLAGS = *OFF
     C                   MOVEA     *ON           FLAGS(3)
     C                   EVAL      R = 'V3 '
     C                   EVAL      R = R + FLAGS(1)
     C                   EVAL      R = R + FLAGS(2)
     C                   EVAL      R = R + FLAGS(3)
     C                   EVAL      R = R + FLAGS(4)
     C                   EVAL      R = R + FLAGS(5)
     C                   EVAL      R = R + FLAGS(6)
     C     R             DSPLY
      * V4: MOVEA *ALL'10' FLAGS(3) gives 111010
     C                   EVAL      FLAGS = *ON
     C                   MOVEA     *ALL'10'      FLAGS(3)
     C                   EVAL      R = 'V4 '
     C                   EVAL      R = R + FLAGS(1)
     C                   EVAL      R = R + FLAGS(2)
     C                   EVAL      R = R + FLAGS(3)
     C                   EVAL      R = R + FLAGS(4)
     C                   EVAL      R = R + FLAGS(5)
     C                   EVAL      R = R + FLAGS(6)
     C     R             DSPLY
      * V5: MOVEA *ALL'10' FLAGS gives 101010
     C                   EVAL      FLAGS = *OFF
     C                   MOVEA     *ALL'10'      FLAGS
     C                   EVAL      R = 'V5 '
     C                   EVAL      R = R + FLAGS(1)
     C                   EVAL      R = R + FLAGS(2)
     C                   EVAL      R = R + FLAGS(3)
     C                   EVAL      R = R + FLAGS(4)
     C                   EVAL      R = R + FLAGS(5)
     C                   EVAL      R = R + FLAGS(6)
     C     R             DSPLY
      * V6: MOVEA *ZEROS FLAGS gives 000000
     C                   EVAL      FLAGS = *ON
     C                   MOVEA     *ZEROS        FLAGS
     C                   EVAL      R = 'V6 '
     C                   EVAL      R = R + FLAGS(1)
     C                   EVAL      R = R + FLAGS(2)
     C                   EVAL      R = R + FLAGS(3)
     C                   EVAL      R = R + FLAGS(4)
     C                   EVAL      R = R + FLAGS(5)
     C                   EVAL      R = R + FLAGS(6)
     C     R             DSPLY
      * V7: MOVEA *ZERO FLAGS(6) gives 111110
     C                   EVAL      FLAGS = *ON
     C                   MOVEA     *ZERO         FLAGS(6)
     C                   EVAL      R = 'V7 '
     C                   EVAL      R = R + FLAGS(1)
     C                   EVAL      R = R + FLAGS(2)
     C                   EVAL      R = R + FLAGS(3)
     C                   EVAL      R = R + FLAGS(4)
     C                   EVAL      R = R + FLAGS(5)
     C                   EVAL      R = R + FLAGS(6)
     C     R             DSPLY
      * V8: MOVEA *ALL'1' FLAGS(2) gives 011111
     C                   EVAL      FLAGS = *OFF
     C                   MOVEA     *ALL'1'       FLAGS(2)
     C                   EVAL      R = 'V8 '
     C                   EVAL      R = R + FLAGS(1)
     C                   EVAL      R = R + FLAGS(2)
     C                   EVAL      R = R + FLAGS(3)
     C                   EVAL      R = R + FLAGS(4)
     C                   EVAL      R = R + FLAGS(5)
     C                   EVAL      R = R + FLAGS(6)
     C     R             DSPLY
      * V9: MOVEA *ALL'0' FLAGS(2) gives 100000
     C                   EVAL      FLAGS = *ON
     C                   MOVEA     *ALL'0'       FLAGS(2)
     C                   EVAL      R = 'V9 '
     C                   EVAL      R = R + FLAGS(1)
     C                   EVAL      R = R + FLAGS(2)
     C                   EVAL      R = R + FLAGS(3)
     C                   EVAL      R = R + FLAGS(4)
     C                   EVAL      R = R + FLAGS(5)
     C                   EVAL      R = R + FLAGS(6)
     C     R             DSPLY
      * VA: MOVEA *ALL'110' FLAGS(2) gives 011011
     C                   EVAL      FLAGS = *OFF
     C                   MOVEA     *ALL'110'     FLAGS(2)
     C                   EVAL      R = 'VA '
     C                   EVAL      R = R + FLAGS(1)
     C                   EVAL      R = R + FLAGS(2)
     C                   EVAL      R = R + FLAGS(3)
     C                   EVAL      R = R + FLAGS(4)
     C                   EVAL      R = R + FLAGS(5)
     C                   EVAL      R = R + FLAGS(6)
     C     R             DSPLY
      * VC: MOVEA '11' FLAGS(2) gives 011000
     C                   EVAL      FLAGS = *OFF
     C                   MOVEA     '11'          FLAGS(2)
     C                   EVAL      R = 'VC '
     C                   EVAL      R = R + FLAGS(1)
     C                   EVAL      R = R + FLAGS(2)
     C                   EVAL      R = R + FLAGS(3)
     C                   EVAL      R = R + FLAGS(4)
     C                   EVAL      R = R + FLAGS(5)
     C                   EVAL      R = R + FLAGS(6)
     C     R             DSPLY
      * VD: MOVEA '00' FLAGS(5) gives 111100
     C                   EVAL      FLAGS = *ON
     C                   MOVEA     '00'          FLAGS(5)
     C                   EVAL      R = 'VD '
     C                   EVAL      R = R + FLAGS(1)
     C                   EVAL      R = R + FLAGS(2)
     C                   EVAL      R = R + FLAGS(3)
     C                   EVAL      R = R + FLAGS(4)
     C                   EVAL      R = R + FLAGS(5)
     C                   EVAL      R = R + FLAGS(6)
     C     R             DSPLY
      * VE: MOVEA(P) *ALL'10' FLAGS(3) gives 111010
     C                   EVAL      FLAGS = *ON
     C                   MOVEA(P)  *ALL'10'      FLAGS(3)
     C                   EVAL      R = 'VE '
     C                   EVAL      R = R + FLAGS(1)
     C                   EVAL      R = R + FLAGS(2)
     C                   EVAL      R = R + FLAGS(3)
     C                   EVAL      R = R + FLAGS(4)
     C                   EVAL      R = R + FLAGS(5)
     C                   EVAL      R = R + FLAGS(6)
     C     R             DSPLY
      * VF: MOVEA(P) '0' FLAGS(2) gives 100000
     C                   EVAL      FLAGS = *ON
     C                   MOVEA(P)  '0'           FLAGS(2)
     C                   EVAL      R = 'VF '
     C                   EVAL      R = R + FLAGS(1)
     C                   EVAL      R = R + FLAGS(2)
     C                   EVAL      R = R + FLAGS(3)
     C                   EVAL      R = R + FLAGS(4)
     C                   EVAL      R = R + FLAGS(5)
     C                   EVAL      R = R + FLAGS(6)
     C     R             DSPLY
      * VG: MOVEA *ZEROS G(2) gives 1000
     C                   EVAL      G = *ON
     C                   MOVEA     *ZEROS        G(2)
     C                   EVAL      R = 'VG '
     C                   EVAL      R = R + G(1)
     C                   EVAL      R = R + G(2)
     C                   EVAL      R = R + G(3)
     C                   EVAL      R = R + G(4)
     C     R             DSPLY
      * VH: MOVEA *ALL'10' G gives 1010
     C                   EVAL      G = *OFF
     C                   MOVEA     *ALL'10'      G
     C                   EVAL      R = 'VH '
     C                   EVAL      R = R + G(1)
     C                   EVAL      R = R + G(2)
     C                   EVAL      R = R + G(3)
     C                   EVAL      R = R + G(4)
     C     R             DSPLY
      * VI: MOVEA *ZEROS CH(3) gives zz0000
     C                   EVAL      CH = 'z'
     C                   MOVEA     *ZEROS        CH(3)
     C                   EVAL      R = 'VI '
     C                   EVAL      R = R + CH(1)
     C                   EVAL      R = R + CH(2)
     C                   EVAL      R = R + CH(3)
     C                   EVAL      R = R + CH(4)
     C                   EVAL      R = R + CH(5)
     C                   EVAL      R = R + CH(6)
     C     R             DSPLY
      * VJ: MOVEA *ALL'10' CH(3) gives zz1010
     C                   EVAL      CH = 'z'
     C                   MOVEA     *ALL'10'      CH(3)
     C                   EVAL      R = 'VJ '
     C                   EVAL      R = R + CH(1)
     C                   EVAL      R = R + CH(2)
     C                   EVAL      R = R + CH(3)
     C                   EVAL      R = R + CH(4)
     C                   EVAL      R = R + CH(5)
     C                   EVAL      R = R + CH(6)
     C     R             DSPLY
      * VK: MOVEA *ZEROS FLAGS(I) gives 111000
     C                   EVAL      I = 4
     C                   EVAL      FLAGS = *ON
     C                   MOVEA     *ZEROS        FLAGS(I)
     C                   EVAL      R = 'VK '
     C                   EVAL      R = R + FLAGS(1)
     C                   EVAL      R = R + FLAGS(2)
     C                   EVAL      R = R + FLAGS(3)
     C                   EVAL      R = R + FLAGS(4)
     C                   EVAL      R = R + FLAGS(5)
     C                   EVAL      R = R + FLAGS(6)
     C     R             DSPLY
      * VL: MOVEA '0' FLAGS(2) gives 101111
     C                   EVAL      FLAGS = *ON
     C                   MOVEA     '0'           FLAGS(2)
     C                   EVAL      R = 'VL '
     C                   EVAL      R = R + FLAGS(1)
     C                   EVAL      R = R + FLAGS(2)
     C                   EVAL      R = R + FLAGS(3)
     C                   EVAL      R = R + FLAGS(4)
     C                   EVAL      R = R + FLAGS(5)
     C                   EVAL      R = R + FLAGS(6)
     C     R             DSPLY
      * VN: MOVEA CH FLAGS(2) gives 010111
     C                   EVAL      FLAGS = *OFF
     C                   EVAL      CH = '1'
     C                   EVAL      CH(2) = '0'
     C                   MOVEA     CH            FLAGS(2)
     C                   EVAL      R = 'VN '
     C                   EVAL      R = R + FLAGS(1)
     C                   EVAL      R = R + FLAGS(2)
     C                   EVAL      R = R + FLAGS(3)
     C                   EVAL      R = R + FLAGS(4)
     C                   EVAL      R = R + FLAGS(5)
     C                   EVAL      R = R + FLAGS(6)
     C     R             DSPLY
      * VO: MOVEA '0101010101' FLAGS(3) gives 000101
     C                   EVAL      FLAGS = *OFF
     C                   MOVEA     '0101010101'  FLAGS(3)
     C                   EVAL      R = 'VO '
     C                   EVAL      R = R + FLAGS(1)
     C                   EVAL      R = R + FLAGS(2)
     C                   EVAL      R = R + FLAGS(3)
     C                   EVAL      R = R + FLAGS(4)
     C                   EVAL      R = R + FLAGS(5)
     C                   EVAL      R = R + FLAGS(6)
     C     R             DSPLY
      * VP: MOVEA G FLAGS(2) gives 011110
     C                   EVAL      FLAGS = *OFF
     C                   EVAL      G = *ON
     C                   MOVEA     G             FLAGS(2)
     C                   EVAL      R = 'VP '
     C                   EVAL      R = R + FLAGS(1)
     C                   EVAL      R = R + FLAGS(2)
     C                   EVAL      R = R + FLAGS(3)
     C                   EVAL      R = R + FLAGS(4)
     C                   EVAL      R = R + FLAGS(5)
     C                   EVAL      R = R + FLAGS(6)
     C     R             DSPLY
      * VQ: MOVEA *IN(31) FLAGS gives 010000
     C                   EVAL      FLAGS = *ON
     C                   EVAL      *IN31 = *OFF
     C                   EVAL      *IN32 = *ON
     C                   MOVEA     *IN(31)       FLAGS
     C                   EVAL      R = 'VQ '
     C                   EVAL      R = R + FLAGS(1)
     C                   EVAL      R = R + FLAGS(2)
     C                   EVAL      R = R + FLAGS(3)
     C                   EVAL      R = R + FLAGS(4)
     C                   EVAL      R = R + FLAGS(5)
     C                   EVAL      R = R + FLAGS(6)
     C     R             DSPLY
      * VR: MOVEA '0' G(2) gives 1011
     C                   EVAL      G = *ON
     C                   MOVEA     '0'           G(2)
     C                   EVAL      R = 'VR '
     C                   EVAL      R = R + G(1)
     C                   EVAL      R = R + G(2)
     C                   EVAL      R = R + G(3)
     C                   EVAL      R = R + G(4)
     C     R             DSPLY
      * VS: MOVEA(P) V FLAGS(3) gives 110000
     C                   EVAL      FLAGS = *ON
     C                   EVAL      V = '0'
     C                   MOVEA(P)  V             FLAGS(3)
     C                   EVAL      R = 'VS '
     C                   EVAL      R = R + FLAGS(1)
     C                   EVAL      R = R + FLAGS(2)
     C                   EVAL      R = R + FLAGS(3)
     C                   EVAL      R = R + FLAGS(4)
     C                   EVAL      R = R + FLAGS(5)
     C                   EVAL      R = R + FLAGS(6)
     C     R             DSPLY
      * VT: MOVEA FLAGS(3) G gives 0100
     C                   EVAL      FLAGS = *OFF
     C                   EVAL      FLAGS(4) = *ON
     C                   EVAL      G = *OFF
     C                   MOVEA     FLAGS(3)      G
     C                   EVAL      R = 'VT '
     C                   EVAL      R = R + G(1)
     C                   EVAL      R = R + G(2)
     C                   EVAL      R = R + G(3)
     C                   EVAL      R = R + G(4)
     C     R             DSPLY
      * VU: MOVEA '1' FLAGS(I) gives 00121
     C                   EVAL      I = 7
     C                   EVAL      FLAGS = *OFF
     C                   MONITOR
     C                   MOVEA     '1'           FLAGS(I)
     C                   EVAL      R = 'VU moved'
     C                   ON-ERROR  121
     C                   EVAL      R = 'VU 00121'
     C                   ENDMON
     C     R             DSPLY
      * VW: MOVEA C3 FLAGS(2) gives 101111
     C                   EVAL      FLAGS = *ON
     C                   EVAL      C3 = '011'
     C                   MOVEA     C3            FLAGS(2)
     C                   EVAL      R = 'VW '
     C                   EVAL      R = R + FLAGS(1)
     C                   EVAL      R = R + FLAGS(2)
     C                   EVAL      R = R + FLAGS(3)
     C                   EVAL      R = R + FLAGS(4)
     C                   EVAL      R = R + FLAGS(5)
     C                   EVAL      R = R + FLAGS(6)
     C     R             DSPLY
      * VX: MOVEA DS2 FLAGS(2) gives 010100
     C                   EVAL      FLAGS = *OFF
     C                   EVAL      TXT = '101'
     C                   MOVEA     DS2           FLAGS(2)
     C                   EVAL      R = 'VX '
     C                   EVAL      R = R + FLAGS(1)
     C                   EVAL      R = R + FLAGS(2)
     C                   EVAL      R = R + FLAGS(3)
     C                   EVAL      R = R + FLAGS(4)
     C                   EVAL      R = R + FLAGS(5)
     C                   EVAL      R = R + FLAGS(6)
     C     R             DSPLY
      * VY: MOVEA *ALL'10' *IN(32) gives 010101
     C                   EVAL      *IN31 = *OFF
     C                   EVAL      *IN32 = *OFF
     C                   EVAL      *IN33 = *OFF
     C                   EVAL      *IN34 = *OFF
     C                   EVAL      *IN35 = *OFF
     C                   EVAL      *IN36 = *OFF
     C                   MOVEA     *ALL'10'      *IN(32)
     C                   EVAL      R = 'VY '
     C                   EVAL      R = R + *IN31
     C                   EVAL      R = R + *IN32
     C                   EVAL      R = R + *IN33
     C                   EVAL      R = R + *IN34
     C                   EVAL      R = R + *IN35
     C                   EVAL      R = R + *IN36
     C     R             DSPLY
      * VZ: MOVEA *ZEROS *IN(33) gives 110000
     C                   EVAL      *IN31 = *ON
     C                   EVAL      *IN32 = *ON
     C                   EVAL      *IN33 = *ON
     C                   EVAL      *IN34 = *ON
     C                   EVAL      *IN35 = *ON
     C                   EVAL      *IN36 = *ON
     C                   MOVEA     *ZEROS        *IN(33)
     C                   EVAL      R = 'VZ '
     C                   EVAL      R = R + *IN31
     C                   EVAL      R = R + *IN32
     C                   EVAL      R = R + *IN33
     C                   EVAL      R = R + *IN34
     C                   EVAL      R = R + *IN35
     C                   EVAL      R = R + *IN36
     C     R             DSPLY
      * W0: MOVEA *ALL'10' *IN gives 101010
     C                   EVAL      *IN31 = *OFF
     C                   EVAL      *IN32 = *OFF
     C                   EVAL      *IN33 = *OFF
     C                   EVAL      *IN34 = *OFF
     C                   EVAL      *IN35 = *OFF
     C                   EVAL      *IN36 = *OFF
     C                   MOVEA     *ALL'10'      *IN
     C                   EVAL      R = 'W0 '
     C                   EVAL      R = R + *IN31
     C                   EVAL      R = R + *IN32
     C                   EVAL      R = R + *IN33
     C                   EVAL      R = R + *IN34
     C                   EVAL      R = R + *IN35
     C                   EVAL      R = R + *IN36
     C     R             DSPLY
     C                   SETON                                        LR
