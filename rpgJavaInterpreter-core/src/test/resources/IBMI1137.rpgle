     H DFTACTGRP(*NO) ACTGRP(*CALLER)
      * Checks '0', '1', *ALL'1' and arrays into indicator arrays.
      * Jariko issue 1137; expected lines verified on IBM i.
      * Run by: evaluation/Ibmi1137Test
      * Each case shows the elements of the target, separated by |.
      * No case D: EVAL AI = *ALL'10' does not compile on IBM i (RNF7531).
     D M               S             52
     D AI              S              1N   DIM(3)
     D BI              S              1N   DIM(3)
     D SH              S              1N   DIM(2)
     D CA              S              1    DIM(3)
     D SDS             DS
     D  SA                             N   DIM(2)
      * A
      * Expected: A 1|1|1
     C                   EVAL      AI = *OFF
     C                   EVAL      AI = '1'
     C                   EVAL      M = 'A '+AI(1)+'|'+
     C                             AI(2)+'|'+
     C                             AI(3)
     C     M             DSPLY
      * B
      * Expected: B 0|0|0
     C                   EVAL      AI = *ON
     C                   EVAL      AI = '0'
     C                   EVAL      M = 'B '+AI(1)+'|'+
     C                             AI(2)+'|'+
     C                             AI(3)
     C     M             DSPLY
      * C
      * Expected: C 1|1|1
     C                   EVAL      AI = *OFF
     C                   EVAL      AI = *ALL'1'
     C                   EVAL      M = 'C '+AI(1)+'|'+
     C                             AI(2)+'|'+
     C                             AI(3)
     C     M             DSPLY
      * E
      * Expected: E 1|1|1
     C                   EVAL      AI = *OFF
     C                   MOVE      '1'           AI
     C                   EVAL      M = 'E '+AI(1)+'|'+
     C                             AI(2)+'|'+
     C                             AI(3)
     C     M             DSPLY
      * F
      * Expected: F 0|0|0
     C                   EVAL      AI = *ON
     C                   MOVE      '0'           AI
     C                   EVAL      M = 'F '+AI(1)+'|'+
     C                             AI(2)+'|'+
     C                             AI(3)
     C     M             DSPLY
      * G
      * Expected: G 1|1|1
     C                   EVAL      AI = *OFF
     C                   MOVEL     '1'           AI
     C                   EVAL      M = 'G '+AI(1)+'|'+
     C                             AI(2)+'|'+
     C                             AI(3)
     C     M             DSPLY
      * H
      * Expected: H 0|0|0
     C                   EVAL      AI = *ON
     C                   MOVEL     '0'           AI
     C                   EVAL      M = 'H '+AI(1)+'|'+
     C                             AI(2)+'|'+
     C                             AI(3)
     C     M             DSPLY
      * I
      * Expected: I 1|1|1
     C                   EVAL      AI = *OFF
     C                   MOVE      *ALL'1'       AI
     C                   EVAL      M = 'I '+AI(1)+'|'+
     C                             AI(2)+'|'+
     C                             AI(3)
     C     M             DSPLY
      * J
      * Expected: J 1|1|1
     C                   EVAL      AI = *OFF
     C                   MOVEL     *ALL'1'       AI
     C                   EVAL      M = 'J '+AI(1)+'|'+
     C                             AI(2)+'|'+
     C                             AI(3)
     C     M             DSPLY
      * K
      * Expected: K 1|1|1
     C                   EVAL      AI = *OFF
     C                   MOVEL     *ALL'10'      AI
     C                   EVAL      M = 'K '+AI(1)+'|'+
     C                             AI(2)+'|'+
     C                             AI(3)
     C     M             DSPLY
      * L
      * Expected: L 1|1
     C                   EVAL      SA = *OFF
     C                   MOVE      '1'           SA
     C                   EVAL      M = 'L '+SA(1)+'|'+
     C                             SA(2)
     C     M             DSPLY
      * M
      * Expected: M 0|0
     C                   EVAL      SA = *ON
     C                   MOVEL     '0'           SA
     C                   EVAL      M = 'M '+SA(1)+'|'+
     C                             SA(2)
     C     M             DSPLY
      * N
      * Expected: N 1|1
     C                   EVAL      SA = *OFF
     C                   MOVEL     *ALL'1'       SA
     C                   EVAL      M = 'N '+SA(1)+'|'+
     C                             SA(2)
     C     M             DSPLY
      * O
      * Expected: O 1|1
     C                   EVAL      SA = *OFF
     C                   EVAL      SA = '1'
     C                   EVAL      M = 'O '+SA(1)+'|'+
     C                             SA(2)
     C     M             DSPLY
      * P
      * Expected: P 1|1|1
     C                   EVAL      *IN = *OFF
     C                   EVAL      *IN = '1'
     C                   EVAL      M = 'P '+*IN(1)+'|'+
     C                             *IN(2)+'|'+
     C                             *IN(99)
     C     M             DSPLY
      * Q
      * Expected: Q 1|1|1
     C                   EVAL      *IN = *OFF
     C                   MOVE      '1'           *IN
     C                   EVAL      M = 'Q '+*IN(1)+'|'+
     C                             *IN(2)+'|'+
     C                             *IN(99)
     C     M             DSPLY
      * R
      * Expected: R 1|1|1
     C                   EVAL      *IN = *OFF
     C                   MOVEL     *ALL'1'       *IN
     C                   EVAL      M = 'R '+*IN(1)+'|'+
     C                             *IN(2)+'|'+
     C                             *IN(99)
     C     M             DSPLY
      * S
      * Expected: S 1|0|1
     C                   EVAL      AI = *OFF
     C                   EVAL      AI(1) = *ON
     C                   EVAL      AI(3) = *ON
     C                   EVAL      BI = *OFF
     C                   EVAL      BI(2) = *ON
     C                   MOVEL(P)  AI            BI
     C                   EVAL      M = 'S '+BI(1)+'|'+
     C                             BI(2)+'|'+
     C                             BI(3)
     C     M             DSPLY
      * T
      * Expected: T 1|0|1
     C                   EVAL      AI = *OFF
     C                   EVAL      AI(1) = *ON
     C                   EVAL      AI(3) = *ON
     C                   EVAL      BI = *OFF
     C                   EVAL      BI(2) = *ON
     C                   MOVE      AI            BI
     C                   EVAL      M = 'T '+BI(1)+'|'+
     C                             BI(2)+'|'+
     C                             BI(3)
     C     M             DSPLY
      * U
      * Expected: U 1|0|1
     C                   EVAL      AI = *OFF
     C                   EVAL      AI(1) = *ON
     C                   EVAL      AI(3) = *ON
     C                   EVAL      BI = *OFF
     C                   EVAL      BI(2) = *ON
     C                   EVAL      BI = AI
     C                   EVAL      M = 'U '+BI(1)+'|'+
     C                             BI(2)+'|'+
     C                             BI(3)
     C     M             DSPLY
      * V
      * Expected: V 0|1|0
     C                   EVAL      CA(1) = '0'
     C                   EVAL      CA(2) = '1'
     C                   EVAL      CA(3) = '0'
     C                   EVAL      BI = *ON
     C                   MOVEL     CA            BI
     C                   EVAL      M = 'V '+BI(1)+'|'+
     C                             BI(2)+'|'+
     C                             BI(3)
     C     M             DSPLY
      * W
      * Expected: W 0|1|1
     C                   EVAL      SH = *OFF
     C                   EVAL      SH(2) = *ON
     C                   EVAL      BI = *ON
     C                   MOVEL     SH            BI
     C                   EVAL      M = 'W '+BI(1)+'|'+
     C                             BI(2)+'|'+
     C                             BI(3)
     C     M             DSPLY
      * X
      * Expected: X 0|1|1
     C                   EVAL      SH = *OFF
     C                   EVAL      SH(2) = *ON
     C                   EVAL      BI = *ON
     C                   MOVEL(P)  SH            BI
     C                   EVAL      M = 'X '+BI(1)+'|'+
     C                             BI(2)+'|'+
     C                             BI(3)
     C     M             DSPLY
     C                   SETON                                        LR
