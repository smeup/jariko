     H DFTACTGRP(*NO) ACTGRP(*CALLER)
      * Checks *ALL'..' into a whole array, by EVAL and by INZ.
      * Jariko issue 1070; expected lines verified on IBM i.
      * Run by: evaluation/Ibmi1070Test
      * Each case shows the elements of the target, separated by |.
      * RPG notes: *ALL'x' repeats x to fill each field or element; indicators
      * are '1' (on) or '0'; *IN is the array of the indicators 01-99; MOVE
      * aligns to the right, MOVEL to the left, (P) blanks the rest.
     D M               S             52
     D DS1             DS                  QUALIFIED INZ
     D  A                             3    DIM(3)
     D  N                             3S 0 DIM(3)
     D  P                             5P 2 DIM(3)
     D CA              S              3    DIM(3)
     D ZA              S              3S 0 DIM(3)
     D PA              S              5P 2 DIM(3)
     D VA              S              4    DIM(3) VARYING
     D IC              S              3    DIM(3) INZ(*ALL'xy')
     D IN              S              3  0 DIM(3) INZ(*ALL'12')
     D DS2             DS                  QUALIFIED
     D  A                             3    DIM(3) INZ(*ALL'xy')
     D  N                             3S 0 DIM(3) INZ(*ALL'12')
      * A: value set by INZ
      * Expected: A xyx|xyx|xyx
     C                   EVAL      M = 'A '+IC(1)+'|'+
     C                             IC(2)+'|'+
     C                             IC(3)
     C     M             DSPLY
      * B: value set by INZ
      * Expected: B 121|121|121
     C                   EVAL      M = 'B '+%CHAR(IN(1))+'|'+
     C                             %CHAR(IN(2))+'|'+
     C                             %CHAR(IN(3))
     C     M             DSPLY
      * C: value set by INZ
      * Expected: C xyx|xyx|xyx
     C                   EVAL      M = 'C '+DS2.A(1)+'|'+
     C                             DS2.A(2)+'|'+
     C                             DS2.A(3)
     C     M             DSPLY
      * D: value set by INZ
      * Expected: D 121|121|121
     C                   EVAL      M = 'D '+%CHAR(DS2.N(1))+'|'+
     C                             %CHAR(DS2.N(2))+'|'+
     C                             %CHAR(DS2.N(3))
     C     M             DSPLY
      * E: EVAL CA = *ALL'xy'
      * Expected: E xyx|xyx|xyx
     C                   EVAL      CA = 'q'
     C                   EVAL      CA = *ALL'xy'
     C                   EVAL      M = 'E '+CA(1)+'|'+
     C                             CA(2)+'|'+
     C                             CA(3)
     C     M             DSPLY
      * F: EVAL DS1.A = *ALL'xy'
      * Expected: F xyx|xyx|xyx
     C                   EVAL      DS1.A = 'q'
     C                   EVAL      DS1.A = *ALL'xy'
     C                   EVAL      M = 'F '+DS1.A(1)+'|'+
     C                             DS1.A(2)+'|'+
     C                             DS1.A(3)
     C     M             DSPLY
      * G: EVAL ZA = *ALL'12'
      * Expected: G 121|121|121
     C                   EVAL      ZA = 5
     C                   EVAL      ZA = *ALL'12'
     C                   EVAL      M = 'G '+%CHAR(ZA(1))+'|'+
     C                             %CHAR(ZA(2))+'|'+
     C                             %CHAR(ZA(3))
     C     M             DSPLY
      * H: EVAL DS1.N = *ALL'12'
      * Expected: H 121|121|121
     C                   EVAL      DS1.N = 5
     C                   EVAL      DS1.N = *ALL'12'
     C                   EVAL      M = 'H '+%CHAR(DS1.N(1))+'|'+
     C                             %CHAR(DS1.N(2))+'|'+
     C                             %CHAR(DS1.N(3))
     C     M             DSPLY
      * I: EVAL PA = *ALL'12'
      * Expected: I 121.21|121.21|121.21
     C                   EVAL      PA = 5
     C                   EVAL      PA = *ALL'12'
     C                   EVAL      M = 'I '+%CHAR(PA(1))+'|'+
     C                             %CHAR(PA(2))+'|'+
     C                             %CHAR(PA(3))
     C     M             DSPLY
      * J: EVAL DS1.P = *ALL'12'
      * Expected: J 121.21|121.21|121.21
     C                   EVAL      DS1.P = 5
     C                   EVAL      DS1.P = *ALL'12'
     C                   EVAL      M = 'J '+%CHAR(DS1.P(1))+'|'+
     C                             %CHAR(DS1.P(2))+'|'+
     C                             %CHAR(DS1.P(3))
     C     M             DSPLY
      * K: EVAL VA = *ALL'xy'
      * Expected: K xyxy|xyxy|xyxy
     C                   EVAL      VA = 'q'
     C                   EVAL      VA = *ALL'xy'
     C                   EVAL      M = 'K '+VA(1)+'|'+
     C                             VA(2)+'|'+
     C                             VA(3)
     C     M             DSPLY
     C                   SETON                                        LR
