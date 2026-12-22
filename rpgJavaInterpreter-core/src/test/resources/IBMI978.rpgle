      * jariko #978: EVAL of a data structure to another one copies it
      *-------------------------------------------------------------
      * jariko #978: EVAL of a data structure to another one, cases
      *-------------------------------------------------------------
     D SRC             DS
     D  SA                            5    INZ('abcde')
     D LNG             DS
     D  LA                            5    INZ('11111')
     D  LB                            5    INZ('22222')
     D SHT             DS
     D  HA                            3    INZ('333')
     D NUM             DS
     D  NP                            5P 2 INZ(12.34)
     D  NZ                            5S 0 INZ(-7)
     D NUM2            DS                  LIKEDS(NUM)
     D VAR             DS
     D  VA                            5    VARYING INZ('ab')
     D VAR2            DS                  LIKEDS(VAR)
     D OCS             DS                  OCCURS(3)
     D  OA                            3
     D PLN             DS
     D  PA                            3    INZ('zzz')
     D DS1             DS
     D  CF                            3    INZ('abc')
     D DS7             DS                  LIKEDS(DS1)
     D DS8             DS                  LIKEDS(DS1)
     D DS2             DS
     D  CG                            3
     DR                S             60    VARYING
      * L: target longer than the source
     C                   EVAL      LNG = SRC
     C                   EVAL      R = 'L1 [' + LA + LB + ']'
     C     R             DSPLY
     C                   EVAL      SA = 'fghij'
     C                   EVAL      R = 'L2 [' + LA + ']'
     C     R             DSPLY
     C                   EVAL      LA = 'qqqqq'
     C                   EVAL      R = 'L3 [' + SA + ']'
     C     R             DSPLY
      * S: target shorter than the source
     C                   EVAL      SHT = SRC
     C                   EVAL      R = 'S1 [' + HA + ']'
     C     R             DSPLY
     C                   EVAL      SA = 'klmno'
     C                   EVAL      R = 'S2 [' + HA + ']'
     C     R             DSPLY
     C                   EVAL      HA = 'xy'
     C                   EVAL      R = 'S3 [' + SA + ']'
     C     R             DSPLY
      * N: packed and zoned subfields
     C                   EVAL      NUM2 = NUM
     C                   EVAL      NP = 99.99
     C                   EVAL      NZ = 5
     C                   EVAL      R = 'N1 ' + %CHAR(NUM2.NP) + ' '
     C                             + %CHAR(NUM2.NZ)
     C     R             DSPLY
      * V: varying subfield
     C                   EVAL      VAR2 = VAR
     C                   EVAL      VA = 'wxyz'
     C                   EVAL      R = 'V1 [' + VAR2.VA + ']'
     C     R             DSPLY
      * O: multiple occurrence data structure
     C     1             OCCUR     OCS
     C                   EVAL      OA = 'o1 '
     C     2             OCCUR     OCS
     C                   EVAL      OA = 'o2 '
     C                   EVAL      PLN = OCS
     C                   EVAL      OA = 'n2 '
     C                   EVAL      R = 'O1 [' + PA + ']'
     C     R             DSPLY
     C                   EVAL      PA = 'pl '
     C                   EVAL      R = 'O2 [' + OA + ']'
     C     R             DSPLY
     C                   EVAL      OCS = PLN
     C                   EVAL      PA = 'chg'
     C                   EVAL      R = 'O3 [' + OA + ']'
     C     R             DSPLY
     C     1             OCCUR     OCS
     C                   EVAL      R = 'O4 [' + OA + ']'
     C     R             DSPLY
      * E: a data structure assigned to itself
     C                   EVAL      LNG = LNG
     C                   EVAL      R = 'E1 [' + LA + LB + ']'
     C     R             DSPLY
     C                   EVAL      DS7 = DS1
     C                   EVAL      CF = 'xyz'
     C                   EVAL      R = 'Y1 ' + DS7.CF
     C     R             DSPLY
     C                   EVAL      DS8.CF = 'new'
     C                   EVAL      R = 'Y2 ' + DS7.CF + ' ' + CF
     C     R             DSPLY
     C                   EVAL      DS8 = DS7
     C                   EVAL      DS7.CF = 'two'
     C                   EVAL      R = 'Y3 ' + DS8.CF
     C     R             DSPLY
     C                   EVAL      CF = 'abc'
     C                   EVAL      DS2 = DS1
     C                   EVAL      CF = 'xyz'
     C                   EVAL      R = 'P1 ' + CG
     C     R             DSPLY
     C                   SETON                                        LR
