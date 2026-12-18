     H DFTACTGRP(*NO)
      * %FOUND(file) after CHAIN, READ, SETLL, SETGT on two files (jariko #918)
      * Each line: step-%FOUND(P17L1)%FOUND(P17L2)-%FOUND
      * P17FILE: KA 100, 200, 300 (no 250, no 999); P17L1 KA DESCEND
     FP17L1     IF   E           K DISK
     FP17L2     IF   E           K DISK
     F                                     RENAME(P17REC:P17REC2)
     DR                S             40    VARYING
     DK                S              5S 0
     C                   EVAL      R = 'S00-' + %CHAR(%FOUND(P17L1))
     C                   EVAL      R = R + %CHAR(%FOUND(P17L2))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   EVAL      K = 200
     C     K             CHAIN     P17L1
     C                   EVAL      R = 'S01-' + %CHAR(%FOUND(P17L1))
     C                   EVAL      R = R + %CHAR(%FOUND(P17L2))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   EVAL      K = 250
     C     K             CHAIN     P17L2
     C                   EVAL      R = 'S02-' + %CHAR(%FOUND(P17L1))
     C                   EVAL      R = R + %CHAR(%FOUND(P17L2))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   READ      P17L2
     C                   EVAL      R = 'S03-' + %CHAR(%FOUND(P17L1))
     C                   EVAL      R = R + %CHAR(%FOUND(P17L2))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   EVAL      K = 200
     C     K             CHAIN     P17L2
     C                   EVAL      R = 'S04-' + %CHAR(%FOUND(P17L1))
     C                   EVAL      R = R + %CHAR(%FOUND(P17L2))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   EVAL      K = 250
     C     K             CHAIN     P17L1
     C                   EVAL      R = 'S05-' + %CHAR(%FOUND(P17L1))
     C                   EVAL      R = R + %CHAR(%FOUND(P17L2))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   READ      P17L1
     C                   EVAL      R = 'S06-' + %CHAR(%FOUND(P17L1))
     C                   EVAL      R = R + %CHAR(%FOUND(P17L2))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   EVAL      K = 999
     C     K             SETLL     P17L2
     C                   EVAL      R = 'S07-' + %CHAR(%FOUND(P17L1))
     C                   EVAL      R = R + %CHAR(%FOUND(P17L2))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   EVAL      K = 200
     C     K             SETLL     P17L2
     C                   EVAL      R = 'S08-' + %CHAR(%FOUND(P17L1))
     C                   EVAL      R = R + %CHAR(%FOUND(P17L2))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   EVAL      K = 250
     C     K             SETLL     P17L2
     C                   EVAL      R = 'S09-' + %CHAR(%FOUND(P17L1))
     C                   EVAL      R = R + %CHAR(%FOUND(P17L2))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   EVAL      K = 300
     C     K             SETGT     P17L2
     C                   EVAL      R = 'S10-' + %CHAR(%FOUND(P17L1))
     C                   EVAL      R = R + %CHAR(%FOUND(P17L2))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   EVAL      K = 100
     C     K             SETGT     P17L2
     C                   EVAL      R = 'S11-' + %CHAR(%FOUND(P17L1))
     C                   EVAL      R = R + %CHAR(%FOUND(P17L2))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   EVAL      K = 999
     C     K             SETLL     P17L1
     C                   EVAL      R = 'S12-' + %CHAR(%FOUND(P17L1))
     C                   EVAL      R = R + %CHAR(%FOUND(P17L2))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   EVAL      K = 50
     C     K             SETLL     P17L1
     C                   EVAL      R = 'S13-' + %CHAR(%FOUND(P17L1))
     C                   EVAL      R = R + %CHAR(%FOUND(P17L2))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   SETON                                        LR
