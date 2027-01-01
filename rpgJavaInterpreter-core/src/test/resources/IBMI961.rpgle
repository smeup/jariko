     H DFTACTGRP(*NO) ACTGRP(*CALLER)
      * Checks MOVE and MOVEL of a figurative constant into a whole array.
      * Jariko issue 961; expected lines verified on IBM i.
      * Run by: evaluation/Ibmi961Test
      * Each case shows the elements of the target, separated by |.
      * RPG notes: *ALL'x' repeats x to fill each field or element; indicators
      * are '1' (on) or '0'; *IN is the array of the indicators 01-99; MOVE
      * aligns to the right, MOVEL to the left, (P) blanks the rest.
     D M               S             52
     D ZA              S              3  0 DIM(3)
     D PA              S              5P 2 DIM(3)
     D IA              S             10I 0 DIM(3)
     D CA              S              3    DIM(3)
      * A: MOVE *ZEROS ZA
      * Expected: A 0|0|0
     C                   EVAL      ZA = 5
     C                   MOVE      *ZEROS        ZA
     C                   EVAL      M = 'A '+%CHAR(ZA(1))+'|'+
     C                             %CHAR(ZA(2))+'|'+
     C                             %CHAR(ZA(3))
     C     M             DSPLY
      * B: MOVEL *ZEROS ZA
      * Expected: B 0|0|0
     C                   EVAL      ZA = 5
     C                   MOVEL     *ZEROS        ZA
     C                   EVAL      M = 'B '+%CHAR(ZA(1))+'|'+
     C                             %CHAR(ZA(2))+'|'+
     C                             %CHAR(ZA(3))
     C     M             DSPLY
      * C: MOVE *ALL'12' ZA
      * Expected: C 121|121|121
     C                   EVAL      ZA = 5
     C                   MOVE      *ALL'12'      ZA
     C                   EVAL      M = 'C '+%CHAR(ZA(1))+'|'+
     C                             %CHAR(ZA(2))+'|'+
     C                             %CHAR(ZA(3))
     C     M             DSPLY
      * D: MOVEL *ALL'12' ZA
      * Expected: D 121|121|121
     C                   EVAL      ZA = 5
     C                   MOVEL     *ALL'12'      ZA
     C                   EVAL      M = 'D '+%CHAR(ZA(1))+'|'+
     C                             %CHAR(ZA(2))+'|'+
     C                             %CHAR(ZA(3))
     C     M             DSPLY
      * E: MOVE *ALL'12' PA
      * Expected: E 121.21|121.21|121.21
     C                   EVAL      PA = 5
     C                   MOVE      *ALL'12'      PA
     C                   EVAL      M = 'E '+%CHAR(PA(1))+'|'+
     C                             %CHAR(PA(2))+'|'+
     C                             %CHAR(PA(3))
     C     M             DSPLY
      * F: MOVE *ALL'12' IA
      * Expected: F 1212121212|1212121212|1212121212
     C                   EVAL      IA = 5
     C                   MOVE      *ALL'12'      IA
     C                   EVAL      M = 'F '+%CHAR(IA(1))+'|'+
     C                             %CHAR(IA(2))+'|'+
     C                             %CHAR(IA(3))
     C     M             DSPLY
      * G: MOVE *ALL'xy' CA
      * Expected: G xyx|xyx|xyx
     C                   EVAL      CA = 'qq'
     C                   MOVE      *ALL'xy'      CA
     C                   EVAL      M = 'G '+CA(1)+'|'+
     C                             CA(2)+'|'+
     C                             CA(3)
     C     M             DSPLY
      * H: MOVEL *ALL'xy' CA
      * Expected: H xyx|xyx|xyx
     C                   EVAL      CA = 'qq'
     C                   MOVEL     *ALL'xy'      CA
     C                   EVAL      M = 'H '+CA(1)+'|'+
     C                             CA(2)+'|'+
     C                             CA(3)
     C     M             DSPLY
      * I: MOVE *ZEROS CA
      * Expected: I 000|000|000
     C                   EVAL      CA = 'qq'
     C                   MOVE      *ZEROS        CA
     C                   EVAL      M = 'I '+CA(1)+'|'+
     C                             CA(2)+'|'+
     C                             CA(3)
     C     M             DSPLY
     C                   SETON                                        LR
