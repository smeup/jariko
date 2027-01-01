     H DFTACTGRP(*NO) ACTGRP(*CALLER)
      * Checks *ALL, *ZEROS and empty values into indicators and type A arrays.
      * Jariko issue 1137; expected lines verified on IBM i.
      * Run by: evaluation/Ibmi1137Test
      * Removed (RNF7531): EVAL of '10', ' 1' or *ALL'10' into an indicator.
      * V removed: EVAL AI = *IN is another defect of jariko.
      * RPG notes: *ALL'x' repeats x to fill each field or element; indicators
      * are '1' (on) or '0'; *IN is the array of the indicators 01-99; MOVE
      * aligns to the right, MOVEL to the left, (P) blanks the rest.
     D M               S             52
     D AI              S              1N   DIM(3)
     D SI              S              1N
     D V               S              3    VARYING
     D DS1             DS
     D  A                             3A   DIM(2)
     D  B                             3A
     D DS2             DS
     D  C                             3A   DIM(2) INZ(*ALL'-')
      * A: value set by INZ
      * Expected: A ---|---
     C                   EVAL      M = 'A '+C(1)+'|'+
     C                             C(2)
     C     M             DSPLY
      * B: EVAL A = *ALL'-'
      * Expected: B ---|---|qqq
     C                   EVAL      A(1) = 'qqq'
     C                   EVAL      A(2) = 'qqq'
     C                   EVAL      B = 'qqq'
     C                   EVAL      A = *ALL'-'
     C                   EVAL      M = 'B '+A(1)+'|'+
     C                             A(2)+'|'+
     C                             B
     C     M             DSPLY
      * C: MOVE *ALL'-' A
      * Expected: C ---|---|qqq
     C                   EVAL      A(1) = 'qqq'
     C                   EVAL      A(2) = 'qqq'
     C                   EVAL      B = 'qqq'
     C                   MOVE      *ALL'-'       A
     C                   EVAL      M = 'C '+A(1)+'|'+
     C                             A(2)+'|'+
     C                             B
     C     M             DSPLY
      * D: MOVEL *ALL'-' A
      * Expected: D ---|---|qqq
     C                   EVAL      A(1) = 'qqq'
     C                   EVAL      A(2) = 'qqq'
     C                   EVAL      B = 'qqq'
     C                   MOVEL     *ALL'-'       A
     C                   EVAL      M = 'D '+A(1)+'|'+
     C                             A(2)+'|'+
     C                             B
     C     M             DSPLY
      * E: EVAL B = *ALL'-'
      * Expected: E qqq|qqq|---
     C                   EVAL      A(1) = 'qqq'
     C                   EVAL      A(2) = 'qqq'
     C                   EVAL      B = 'qqq'
     C                   EVAL      B = *ALL'-'
     C                   EVAL      M = 'E '+A(1)+'|'+
     C                             A(2)+'|'+
     C                             B
     C     M             DSPLY
      * F: MOVE *ZEROS A
      * Expected: F 000|000|qqq
     C                   EVAL      A(1) = 'qqq'
     C                   EVAL      A(2) = 'qqq'
     C                   EVAL      B = 'qqq'
     C                   MOVE      *ZEROS        A
     C                   EVAL      M = 'F '+A(1)+'|'+
     C                             A(2)+'|'+
     C                             B
     C     M             DSPLY
      * G: EVAL A = *ZEROS
      * Expected: G 000|000|qqq
     C                   EVAL      A(1) = 'qqq'
     C                   EVAL      A(2) = 'qqq'
     C                   EVAL      B = 'qqq'
     C                   EVAL      A = *ZEROS
     C                   EVAL      M = 'G '+A(1)+'|'+
     C                             A(2)+'|'+
     C                             B
     C     M             DSPLY
      * H: MOVE *ZEROS B
      * Expected: H qqq|qqq|000
     C                   EVAL      A(1) = 'qqq'
     C                   EVAL      A(2) = 'qqq'
     C                   EVAL      B = 'qqq'
     C                   MOVE      *ZEROS        B
     C                   EVAL      M = 'H '+A(1)+'|'+
     C                             A(2)+'|'+
     C                             B
     C     M             DSPLY
      * I: MOVE V AI
      * Expected: I 1|1|1
     C                   EVAL      AI = *ON
     C                   EVAL      SI = *ON
     C                   EVAL      *IN = *OFF
     C                   EVAL      *IN(1) = *ON
     C                   EVAL      *IN(50) = *ON
     C                   EVAL      V = ''
     C                   MOVE      V             AI
     C                   EVAL      M = 'I '+AI(1)+'|'+
     C                             AI(2)+'|'+
     C                             AI(3)
     C     M             DSPLY
      * J: MOVEL V AI
      * Expected: J 1|1|1
     C                   EVAL      AI = *ON
     C                   EVAL      SI = *ON
     C                   EVAL      *IN = *OFF
     C                   EVAL      *IN(1) = *ON
     C                   EVAL      *IN(50) = *ON
     C                   EVAL      V = ''
     C                   MOVEL     V             AI
     C                   EVAL      M = 'J '+AI(1)+'|'+
     C                             AI(2)+'|'+
     C                             AI(3)
     C     M             DSPLY
      * K: MOVEL(P) V AI
      * Expected: K 0|0|0
     C                   EVAL      AI = *ON
     C                   EVAL      SI = *ON
     C                   EVAL      *IN = *OFF
     C                   EVAL      *IN(1) = *ON
     C                   EVAL      *IN(50) = *ON
     C                   EVAL      V = ''
     C                   MOVEL(P)  V             AI
     C                   EVAL      M = 'K '+AI(1)+'|'+
     C                             AI(2)+'|'+
     C                             AI(3)
     C     M             DSPLY
      * L: MOVE V *IN
      * Expected: L 1|0|1
     C                   EVAL      AI = *ON
     C                   EVAL      SI = *ON
     C                   EVAL      *IN = *OFF
     C                   EVAL      *IN(1) = *ON
     C                   EVAL      *IN(50) = *ON
     C                   EVAL      V = ''
     C                   MOVE      V             *IN
     C                   EVAL      M = 'L '+*IN(1)+'|'+
     C                             *IN(2)+'|'+
     C                             *IN(50)
     C     M             DSPLY
      * M: MOVE V SI
      * Expected: M 1
     C                   EVAL      AI = *ON
     C                   EVAL      SI = *ON
     C                   EVAL      *IN = *OFF
     C                   EVAL      *IN(1) = *ON
     C                   EVAL      *IN(50) = *ON
     C                   EVAL      V = ''
     C                   MOVE      V             SI
     C                   EVAL      M = 'M '+SI
     C     M             DSPLY
      * N: MOVE V *IN50
      * Expected: N 1
     C                   EVAL      AI = *ON
     C                   EVAL      SI = *ON
     C                   EVAL      *IN = *OFF
     C                   EVAL      *IN(1) = *ON
     C                   EVAL      *IN(50) = *ON
     C                   EVAL      V = ''
     C                   MOVE      V             *IN50
     C                   EVAL      M = 'N '+*IN50
     C     M             DSPLY
      * O: EVAL AI = V
      * Expected: O 0|0|0
     C                   EVAL      AI = *ON
     C                   EVAL      SI = *ON
     C                   EVAL      *IN = *OFF
     C                   EVAL      *IN(1) = *ON
     C                   EVAL      *IN(50) = *ON
     C                   EVAL      V = ''
     C                   EVAL      AI = V
     C                   EVAL      M = 'O '+AI(1)+'|'+
     C                             AI(2)+'|'+
     C                             AI(3)
     C     M             DSPLY
      * P: MOVE *ALL'10' *IN
      * Expected: P 1|1|1
     C                   EVAL      AI = *OFF
     C                   EVAL      SI = *OFF
     C                   EVAL      *IN = *OFF
     C                   MOVE      *ALL'10'      *IN
     C                   EVAL      M = 'P '+*IN(1)+'|'+
     C                             *IN(2)+'|'+
     C                             *IN(50)
     C     M             DSPLY
      * Q: MOVE *ALL'10' *IN50
      * Expected: Q 1
     C                   EVAL      AI = *OFF
     C                   EVAL      SI = *OFF
     C                   EVAL      *IN = *OFF
     C                   MOVE      *ALL'10'      *IN50
     C                   EVAL      M = 'Q '+*IN50
     C     M             DSPLY
      * R: MOVE *ALL'10' SI
      * Expected: R 1
     C                   EVAL      AI = *OFF
     C                   EVAL      SI = *OFF
     C                   EVAL      *IN = *OFF
     C                   MOVE      *ALL'10'      SI
     C                   EVAL      M = 'R '+SI
     C     M             DSPLY
      * T: MOVE *ALL'10' AI(2)
      * Expected: T 0|1|0
     C                   EVAL      AI = *OFF
     C                   EVAL      SI = *OFF
     C                   EVAL      *IN = *OFF
     C                   MOVE      *ALL'10'      AI(2)
     C                   EVAL      M = 'T '+AI(1)+'|'+
     C                             AI(2)+'|'+
     C                             AI(3)
     C     M             DSPLY
     C                   SETON                                        LR
