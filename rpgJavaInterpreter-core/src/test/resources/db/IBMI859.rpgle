     H DFTACTGRP(*NO)
      * %FOUND, NR (71-72), EQ (75-76) after SETLL, SETGT (jariko #859)
      * Each line: step-%FOUND(file)-%FOUND[-*IN51*IN53]
      * P17L2 (KA, KC DESC): 100/20 100/10 200/30 200/10 200/10 300/20 300/10
      * P17L1 (KA DESC, KC): 300/10 300/20 200/10 200/10 200/30 100/10 100/20
      * P17L0 (KA, KC): 100/10 100/20 200/10 200/10 200/30 300/10 300/20
     FP17L1     IF   E           K DISK
     FP17L2     IF   E           K DISK
     F                                     RENAME(P17REC:P17REC2)
     FP17L0     IF   E           K DISK
     F                                     RENAME(P17REC:P17REC3)
     FP17FILE   IF   E             DISK
     F                                     RENAME(P17REC:P17REC0)
     DR                S             40    VARYING
     DXA               S              5S 0
     DXC               S              3S 0
     C     KF            KLIST
     C                   KFLD                    XA
     C                   KFLD                    XC
     C                   EVAL      XA = 300
     C                   EVAL      XC = 5
     C     KF            SETLL     P17L2
     C                   EVAL      R = 'F01-' + %CHAR(%FOUND(P17L2))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   EVAL      XA = 300
     C                   EVAL      XC = 15
     C     KF            SETLL     P17L2
     C                   EVAL      R = 'F02-' + %CHAR(%FOUND(P17L2))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   EVAL      XA = 300
     C                   EVAL      XC = 10
     C     KF            SETGT     P17L2
     C                   EVAL      R = 'F03-' + %CHAR(%FOUND(P17L2))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   EVAL      XA = 300
     C                   EVAL      XC = 20
     C     KF            SETGT     P17L2
     C                   EVAL      R = 'F04-' + %CHAR(%FOUND(P17L2))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   EVAL      XA = 100
     C                   EVAL      XC = 25
     C     KF            SETLL     P17L1
     C                   EVAL      R = 'F05-' + %CHAR(%FOUND(P17L1))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   EVAL      XA = 100
     C                   EVAL      XC = 15
     C     KF            SETLL     P17L1
     C                   EVAL      R = 'F06-' + %CHAR(%FOUND(P17L1))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   EVAL      XA = 100
     C                   EVAL      XC = 20
     C     KF            SETGT     P17L1
     C                   EVAL      R = 'F07-' + %CHAR(%FOUND(P17L1))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   EVAL      XA = 300
     C                   EVAL      XC = 20
     C     KF            SETGT     P17L1
     C                   EVAL      R = 'F08-' + %CHAR(%FOUND(P17L1))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   EVAL      XA = 300
     C     XA            SETLL     P17L2
     C                   EVAL      R = 'F09-' + %CHAR(%FOUND(P17L2))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   EVAL      XA = 300
     C     XA            SETGT     P17L2
     C                   EVAL      R = 'F10-' + %CHAR(%FOUND(P17L2))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   EVAL      XA = 200
     C     XA            SETGT     P17L2
     C                   EVAL      R = 'F11-' + %CHAR(%FOUND(P17L2))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   EVAL      XA = 100
     C     XA            SETLL     P17L1
     C                   EVAL      R = 'F12-' + %CHAR(%FOUND(P17L1))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   EVAL      XA = 100
     C     XA            SETGT     P17L1
     C                   EVAL      R = 'F13-' + %CHAR(%FOUND(P17L1))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   EVAL      XA = 200
     C     XA            SETGT     P17L1
     C                   EVAL      R = 'F14-' + %CHAR(%FOUND(P17L1))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   EVAL      XA = 50
     C     XA            SETLL     P17L2
     C                   EVAL      R = 'F15-' + %CHAR(%FOUND(P17L2))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   EVAL      XA = 999
     C     XA            SETLL     P17L1
     C                   EVAL      R = 'F16-' + %CHAR(%FOUND(P17L1))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C     *LOVAL        SETLL     P17L2
     C                   EVAL      R = 'F17-' + %CHAR(%FOUND(P17L2))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C     *HIVAL        SETLL     P17L2
     C                   EVAL      R = 'F18-' + %CHAR(%FOUND(P17L2))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C     *HIVAL        SETGT     P17L2
     C                   EVAL      R = 'F19-' + %CHAR(%FOUND(P17L2))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C     *LOVAL        SETGT     P17L2
     C                   EVAL      R = 'F20-' + %CHAR(%FOUND(P17L2))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   SETOFF                                       5153
     C                   EVAL      XA = 999
     C     XA            SETLL     P17L2                              51  53
     C                   EVAL      R = 'I01-' + %CHAR(%FOUND(P17L2))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C                   EVAL      R = R + '-' + %CHAR(*IN51) + %CHAR(*IN53)
     C     R             DSPLY
     C                   SETOFF                                       5153
     C                   EVAL      XA = 200
     C     XA            SETLL     P17L2                              51  53
     C                   EVAL      R = 'I02-' + %CHAR(%FOUND(P17L2))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C                   EVAL      R = R + '-' + %CHAR(*IN51) + %CHAR(*IN53)
     C     R             DSPLY
     C                   SETOFF                                       5153
     C                   EVAL      XA = 250
     C     XA            SETLL     P17L2                              51  53
     C                   EVAL      R = 'I03-' + %CHAR(%FOUND(P17L2))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C                   EVAL      R = R + '-' + %CHAR(*IN51) + %CHAR(*IN53)
     C     R             DSPLY
     C                   SETOFF                                       5153
     C                   EVAL      XA = 300
     C     XA            SETGT     P17L2                              51
     C                   EVAL      R = 'I04-' + %CHAR(%FOUND(P17L2))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C                   EVAL      R = R + '-' + %CHAR(*IN51) + %CHAR(*IN53)
     C     R             DSPLY
     C                   SETOFF                                       5153
     C                   EVAL      XA = 200
     C     XA            SETGT     P17L2                              51
     C                   EVAL      R = 'I05-' + %CHAR(%FOUND(P17L2))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C                   EVAL      R = R + '-' + %CHAR(*IN51) + %CHAR(*IN53)
     C     R             DSPLY
     C                   EVAL      XA = 999
     C     XA            SETLL     P17L2
     C                   READ      P17L2
     C                   EVAL      R = 'R01-' + %CHAR(%FOUND(P17L2))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   EVAL      XA = 250
     C     XA            SETLL     P17L2
     C                   READ      P17L2
     C                   EVAL      R = 'R02-' + %CHAR(%FOUND(P17L2))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   EVAL      XA = 300
     C     XA            SETGT     P17L2
     C                   READP     P17L2
     C                   EVAL      R = 'R03-' + %CHAR(%FOUND(P17L2))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   EVAL      XA = 300
     C                   EVAL      XC = 25
     C     KF            SETLL     P17L0
     C                   EVAL      R = 'A01-' + %CHAR(%FOUND(P17L0))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   EVAL      XA = 300
     C                   EVAL      XC = 15
     C     KF            SETLL     P17L0
     C                   EVAL      R = 'A02-' + %CHAR(%FOUND(P17L0))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   EVAL      XA = 300
     C                   EVAL      XC = 20
     C     KF            SETGT     P17L0
     C                   EVAL      R = 'A03-' + %CHAR(%FOUND(P17L0))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   EVAL      XA = 300
     C                   EVAL      XC = 10
     C     KF            SETGT     P17L0
     C                   EVAL      R = 'A04-' + %CHAR(%FOUND(P17L0))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   EVAL      XA = 300
     C     XA            SETLL     P17L0
     C                   EVAL      R = 'A05-' + %CHAR(%FOUND(P17L0))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   EVAL      XA = 300
     C     XA            SETGT     P17L0
     C                   EVAL      R = 'A06-' + %CHAR(%FOUND(P17L0))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   EVAL      XA = 200
     C     XA            SETGT     P17L0
     C                   EVAL      R = 'A07-' + %CHAR(%FOUND(P17L0))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   EVAL      XA = 999
     C     XA            SETLL     P17L0
     C                   EVAL      R = 'A08-' + %CHAR(%FOUND(P17L0))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   EVAL      XA = 50
     C     XA            SETLL     P17L0
     C                   EVAL      R = 'A09-' + %CHAR(%FOUND(P17L0))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   EVAL      XA = 200
     C                   EVAL      XC = 10
     C     KF            SETGT     P17L0
     C                   EVAL      R = 'A10-' + %CHAR(%FOUND(P17L0))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   EVAL      XA = 200
     C                   EVAL      XC = 35
     C     KF            SETLL     P17L0
     C                   EVAL      R = 'A11-' + %CHAR(%FOUND(P17L0))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   EVAL      XA = 7
     C     XA            SETLL     P17FILE
     C                   EVAL      R = 'U01-' + %CHAR(%FOUND(P17FILE))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   EVAL      XA = 8
     C     XA            SETLL     P17FILE
     C                   EVAL      R = 'U02-' + %CHAR(%FOUND(P17FILE))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   EVAL      XA = 7
     C     XA            SETGT     P17FILE
     C                   EVAL      R = 'U03-' + %CHAR(%FOUND(P17FILE))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   EVAL      XA = 6
     C     XA            SETGT     P17FILE
     C                   EVAL      R = 'U04-' + %CHAR(%FOUND(P17FILE))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   EVAL      XA = 1
     C     XA            SETLL     P17FILE
     C                   EVAL      R = 'U05-' + %CHAR(%FOUND(P17FILE))
     C                   EVAL      R = R + '-' + %CHAR(%FOUND)
     C     R             DSPLY
     C                   SETON                                        LR
