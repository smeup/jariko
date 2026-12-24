      * S: SORTA of an array subfield which is not at the start of its data
      * structure, alone or overlaid on a group array (jariko #1008).
      * Run by Ibmi1008Test. Each output line starts with the tag of its case;
      * the expected lines are the IBM i ones.
      * Fixed format: D = declarations, C = code, DSPLY = the output the test
      * asserts on, SETON LR = end of program. QUALIFIED: subfields are written
      * as DS.NAME. DIM = array, INZ = initialised.
     D MSG             S             52    VARYING
     D A               DS                  QUALIFIED INZ
     D  H                             3    INZ('HHH')
     D  I                            10I 0 DIM(3)
     D  T                             2    INZ('ZZ')
     D B               DS                  QUALIFIED INZ
     D  H                             3    INZ('HHH')
     D  P                             5P 0 DIM(3)
     D  T                             2    INZ('ZZ')
     D C               DS                  QUALIFIED INZ
     D  H                             5I 0 INZ(7)
     D  C                             2    DIM(3)
     D  T                             2    INZ('ZZ')
     D E               DS                  QUALIFIED INZ
     D  H                             1    INZ('H')
     D  Z                             3S 0 DIM(3) DESCEND
     D  T                             2    INZ('ZZ')
     D                 DS
     D GH                             4    INZ('HEAD')
     D GRP                            5    DIM(3)
     D GK                             2    OVERLAY(GRP)
     D GN                             3S 0 OVERLAY(GRP:3)
     D GT                             2    INZ('ZZ')
     D                 DS
     D MH                             3    INZ('HHH')
     D MRP                            6    DIM(3)
     D MK                             2    OVERLAY(MRP)
     D MI                            10I 0 OVERLAY(MRP:3)
     D MT                             2    INZ('ZZ')
     D L               DS                  QUALIFIED
     D                 DS
     C                   EVAL      A.I(1) = 30
     C                   EVAL      A.I(2) = -10
     C                   EVAL      A.I(3) = 20
     C                   SORTA     A.I
     C                   EVAL      MSG = 'S1'
     C                   EVAL      MSG = MSG + ' ' + A.H
     C                   EVAL      MSG = MSG + ' ' + %CHAR(A.I(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(A.I(2))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(A.I(3))
     C                   EVAL      MSG = MSG + ' ' + A.T
     C     MSG           DSPLY
     C                   EVAL      B.P(1) = 30
     C                   EVAL      B.P(2) = -10
     C                   EVAL      B.P(3) = 20
     C                   SORTA     B.P
     C                   EVAL      MSG = 'S2'
     C                   EVAL      MSG = MSG + ' ' + B.H
     C                   EVAL      MSG = MSG + ' ' + %CHAR(B.P(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(B.P(2))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(B.P(3))
     C                   EVAL      MSG = MSG + ' ' + B.T
     C     MSG           DSPLY
     C                   EVAL      E.Z(1) = 30
     C                   EVAL      E.Z(2) = -10
     C                   EVAL      E.Z(3) = 20
     C                   SORTA     E.Z
     C                   EVAL      MSG = 'S4'
     C                   EVAL      MSG = MSG + ' ' + E.H
     C                   EVAL      MSG = MSG + ' ' + %CHAR(E.Z(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(E.Z(2))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(E.Z(3))
     C                   EVAL      MSG = MSG + ' ' + E.T
     C     MSG           DSPLY
     C                   EVAL      C.C(1) = 'cc'
     C                   EVAL      C.C(2) = 'aa'
     C                   EVAL      C.C(3) = 'bb'
     C                   SORTA     C.C
     C                   EVAL      MSG = 'S3'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(C.H)
     C                   EVAL      MSG = MSG + ' ' + C.C(1)
     C                   EVAL      MSG = MSG + ' ' + C.C(2)
     C                   EVAL      MSG = MSG + ' ' + C.C(3)
     C                   EVAL      MSG = MSG + ' ' + C.T
     C     MSG           DSPLY
     C                   EVAL      GK(1) = 'cc'
     C                   EVAL      GN(1) = -5
     C                   EVAL      GK(2) = 'aa'
     C                   EVAL      GN(2) = 30
     C                   EVAL      GK(3) = 'bb'
     C                   EVAL      GN(3) = 10
     C                   SORTA     GK
     C                   EVAL      MSG = 'S5'
     C                   EVAL      MSG = MSG + ' ' + GH
     C                   EVAL      MSG = MSG + ' ' + GK(1)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(GN(1))
     C                   EVAL      MSG = MSG + ' ' + GK(2)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(GN(2))
     C                   EVAL      MSG = MSG + ' ' + GK(3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(GN(3))
     C                   EVAL      MSG = MSG + ' ' + GT
     C     MSG           DSPLY
     C                   SORTA     GN
     C                   EVAL      MSG = 'S6'
     C                   EVAL      MSG = MSG + ' ' + GH
     C                   EVAL      MSG = MSG + ' ' + GK(1)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(GN(1))
     C                   EVAL      MSG = MSG + ' ' + GK(2)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(GN(2))
     C                   EVAL      MSG = MSG + ' ' + GK(3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(GN(3))
     C                   EVAL      MSG = MSG + ' ' + GT
     C     MSG           DSPLY
     C                   EVAL      MK(1) = 'cc'
     C                   EVAL      MI(1) = -5
     C                   EVAL      MK(2) = 'aa'
     C                   EVAL      MI(2) = 300
     C                   EVAL      MK(3) = 'bb'
     C                   EVAL      MI(3) = 10
     C                   SORTA     MK
     C                   EVAL      MSG = 'S7'
     C                   EVAL      MSG = MSG + ' ' + MH
     C                   EVAL      MSG = MSG + ' ' + MK(1)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(MI(1))
     C                   EVAL      MSG = MSG + ' ' + MK(2)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(MI(2))
     C                   EVAL      MSG = MSG + ' ' + MK(3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(MI(3))
     C                   EVAL      MSG = MSG + ' ' + MT
     C     MSG           DSPLY
     C                   SORTA     MI
     C                   EVAL      MSG = 'S8'
     C                   EVAL      MSG = MSG + ' ' + MH
     C                   EVAL      MSG = MSG + ' ' + MK(1)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(MI(1))
     C                   EVAL      MSG = MSG + ' ' + MK(2)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(MI(2))
     C                   EVAL      MSG = MSG + ' ' + MK(3)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(MI(3))
     C                   EVAL      MSG = MSG + ' ' + MT
     C     MSG           DSPLY
     C                   SETON                                        LR
