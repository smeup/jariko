     H DFTACTGRP(*NO) ACTGRP(*CALLER)
      * Checks MOVEA into R(I), where I has no decimals and was set from a
      * number with decimals (jariko #1201). Expected lines verified on IBM i.
      * Run by: evaluation/Ibmi1201Test
      * R(I): element I of R. MOVEA copies the source over R from there on.
     D M               S             52
     D SRC             S              2    DIM(3)
     D R               S              2    DIM(5)
     D NS              S              3  0 DIM(2)
     D NR              S              3  0 DIM(4)
     D STR             S              4    INZ('wxyz')
     D D2              S              5P 2 INZ(2)
     D D9              S              5P 2 INZ(9)
     D I               S              3  0
     D J               S              3  0
     C                   EVAL      SRC(1) = 'aa'
     C                   EVAL      SRC(2) = 'bb'
     C                   EVAL      SRC(3) = 'cc'
     C                   EVAL      NS(1) = 11
     C                   EVAL      NS(2) = 22
      * A: I set by EVAL from a decimal field. Expected: aa|bb|cc from R(2)
     C                   CLEAR                   R
     C                   CLEAR                   I
     C                   EVAL      I = D2
     C                   MONITOR
     C                   MOVEA     SRC           R(I)
     C                   EVAL      M = 'A EVAL '+R(1)+'|'+R(2)+'|'+
     C                             R(3)+'|'+R(4)+'|'+R(5)
     C                   ON-ERROR
     C                   EVAL      M = 'A EVAL ERR'
     C                   ENDMON
     C     M             DSPLY
      * B: I set by Z-ADD. Expected: aa|bb|cc from R(2)
     C                   CLEAR                   R
     C                   CLEAR                   I
     C                   Z-ADD     D2            I
     C                   MONITOR
     C                   MOVEA     SRC           R(I)
     C                   EVAL      M = 'B ZADD '+R(1)+'|'+R(2)+'|'+
     C                             R(3)+'|'+R(4)+'|'+R(5)
     C                   ON-ERROR
     C                   EVAL      M = 'B ZADD ERR'
     C                   ENDMON
     C     M             DSPLY
      * C: I set by a division, 5/2. Expected: aa|bb|cc from R(2)
     C                   CLEAR                   R
     C                   CLEAR                   I
     C                   EVAL      I = 5/2
     C                   MONITOR
     C                   MOVEA     SRC           R(I)
     C                   EVAL      M = 'C DIVIDE '+R(1)+'|'+R(2)+'|'+
     C                             R(3)+'|'+R(4)+'|'+R(5)
     C                   ON-ERROR
     C                   EVAL      M = 'C DIVIDE ERR'
     C                   ENDMON
     C     M             DSPLY
      * D: I set by ADD. Expected: aa|bb|cc from R(2)
     C                   CLEAR                   R
     C                   CLEAR                   I
     C                   ADD       D2            I
     C                   MONITOR
     C                   MOVEA     SRC           R(I)
     C                   EVAL      M = 'D ADD '+R(1)+'|'+R(2)+'|'+
     C                             R(3)+'|'+R(4)+'|'+R(5)
     C                   ON-ERROR
     C                   EVAL      M = 'D ADD ERR'
     C                   ENDMON
     C     M             DSPLY
      * E: MOVEA(P), blanks the rest. Expected: aa|bb|cc from R(2)
     C                   CLEAR                   R
     C                   CLEAR                   I
     C                   EVAL      I = D2
     C                   MONITOR
     C                   MOVEA(P)  SRC           R(I)
     C                   EVAL      M = 'E PADDED '+R(1)+'|'+R(2)+'|'+
     C                             R(3)+'|'+R(4)+'|'+R(5)
     C                   ON-ERROR
     C                   EVAL      M = 'E PADDED ERR'
     C                   ENDMON
     C     M             DSPLY
      * F: character source. Expected: wx|yz from R(2)
     C                   CLEAR                   R
     C                   CLEAR                   I
     C                   EVAL      I = D2
     C                   MONITOR
     C                   MOVEA     STR           R(I)
     C                   EVAL      M = 'F STRING '+R(1)+'|'+R(2)+'|'+
     C                             R(3)+'|'+R(4)+'|'+R(5)
     C                   ON-ERROR
     C                   EVAL      M = 'F STRING ERR'
     C                   ENDMON
     C     M             DSPLY
      * G: numeric arrays. Expected: 0,11,22,0
     C                   CLEAR                   NR
     C                   CLEAR                   I
     C                   EVAL      I = D2
     C                   MONITOR
     C                   MOVEA     NS            NR(I)
     C                   EVAL      M = 'G NUMERIC '+
     C                             %CHAR(NR(1))+','+
     C                             %CHAR(NR(2))+','+%CHAR(NR(3))+','+
     C                             %CHAR(NR(4))
     C                   ON-ERROR
     C                   EVAL      M = 'G NUMERIC ERR'
     C                   ENDMON
     C     M             DSPLY
      * H: source element, index also from decimals. Expected: bb|cc from R(2)
     C                   CLEAR                   R
     C                   CLEAR                   I
     C                   EVAL      I = D2
     C                   EVAL      J = D2
     C                   MONITOR
     C                   MOVEA     SRC(J)        R(I)
     C                   EVAL      M = 'H ELEMENT '+R(1)+'|'+R(2)+'|'+
     C                             R(3)+'|'+R(4)+'|'+R(5)
     C                   ON-ERROR
     C                   EVAL      M = 'H ELEMENT ERR'
     C                   ENDMON
     C     M             DSPLY
      * I: index past the end. Expected: ERR
     C                   CLEAR                   R
     C                   CLEAR                   I
     C                   EVAL      I = D9
     C                   MONITOR
     C                   MOVEA     SRC           R(I)
     C                   EVAL      M = 'I PASTEND '+R(1)+'|'+R(2)+'|'+
     C                             R(3)+'|'+R(4)+'|'+R(5)
     C                   ON-ERROR
     C                   EVAL      M = 'I PASTEND ERR'
     C                   ENDMON
     C     M             DSPLY
     C                   SETON                                        LR
