      * SORTA and assignment of %SUBARR(array:start:count), a part of an
      * array subfield, and *ZEROS into an array (jariko #1008).
      * Run by Ibmi1008Test. Each output line starts with the tag of its case;
      * the expected lines are the IBM i ones.
      * Fixed format: D = declarations, C = code, DSPLY = the output the test
      * asserts on, SETON LR = end of program. DIM = array, OVERLAY = the field
      * is a part of each element of the array GRP.
      * Left out: R14, R24 (XFOOT of SUBARR, not supported by jariko).
     D MSG             S             52    VARYING
     D X               S              5S 0 DIM(5)
     D N               S              5S 0
     D                 DS
     D ARR                            2S 0 DIM(5)
     D                 DS
     D H                              3    INZ('HHH')
     D BR                             2S 0 DIM(5)
     D T                              2    INZ('ZZ')
     D                 DS
     D GH                             4    INZ('HEAD')
     D GRP                            4    DIM(4)
     D GK                             2    OVERLAY(GRP)
     D GN                             2S 0 OVERLAY(GRP:3)
     D GT                             2    INZ('ZZ')
     C                   EVAL      ARR(1) = 50
     C                   EVAL      ARR(2) = 40
     C                   EVAL      ARR(3) = 30
     C                   EVAL      ARR(4) = 20
     C                   EVAL      ARR(5) = 10
     C                   SORTA     %SUBARR(ARR:2:3)
     C                   EVAL      MSG = 'R11'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(ARR(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(ARR(2))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(ARR(3))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(ARR(4))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(ARR(5))
     C     MSG           DSPLY
     C                   EVAL      ARR(1) = 50
     C                   EVAL      ARR(2) = 40
     C                   EVAL      ARR(3) = 30
     C                   EVAL      ARR(4) = 20
     C                   EVAL      ARR(5) = 10
     C                   SORTA     %SUBARR(ARR:3)
     C                   EVAL      MSG = 'R12'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(ARR(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(ARR(2))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(ARR(3))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(ARR(4))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(ARR(5))
     C     MSG           DSPLY
     C                   EVAL      ARR(1) = 50
     C                   EVAL      ARR(2) = 40
     C                   EVAL      ARR(3) = 30
     C                   EVAL      ARR(4) = 20
     C                   EVAL      ARR(5) = 10
     C                   EVAL      X = *ZEROS
     C                   EVAL      X = %SUBARR(ARR:2:2)
     C                   EVAL      MSG = 'R13'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(X(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(X(2))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(X(3))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(X(4))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(X(5))
     C     MSG           DSPLY
     C                   EVAL      BR(1) = 50
     C                   EVAL      BR(2) = 40
     C                   EVAL      BR(3) = 30
     C                   EVAL      BR(4) = 20
     C                   EVAL      BR(5) = 10
     C                   SORTA     %SUBARR(BR:2:3)
     C                   EVAL      MSG = 'R21' + ' ' + H
     C                   EVAL      MSG = MSG + ' ' + %CHAR(BR(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(BR(2))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(BR(3))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(BR(4))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(BR(5))
     C                   EVAL      MSG = MSG + ' ' + T
     C     MSG           DSPLY
     C                   EVAL      BR(1) = 50
     C                   EVAL      BR(2) = 40
     C                   EVAL      BR(3) = 30
     C                   EVAL      BR(4) = 20
     C                   EVAL      BR(5) = 10
     C                   SORTA     %SUBARR(BR:3)
     C                   EVAL      MSG = 'R22' + ' ' + H
     C                   EVAL      MSG = MSG + ' ' + %CHAR(BR(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(BR(2))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(BR(3))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(BR(4))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(BR(5))
     C                   EVAL      MSG = MSG + ' ' + T
     C     MSG           DSPLY
     C                   EVAL      BR(1) = 50
     C                   EVAL      BR(2) = 40
     C                   EVAL      BR(3) = 30
     C                   EVAL      BR(4) = 20
     C                   EVAL      BR(5) = 10
     C                   EVAL      X = *ZEROS
     C                   EVAL      X = %SUBARR(BR:2:2)
     C                   EVAL      MSG = 'R23'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(X(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(X(2))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(X(3))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(X(4))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(X(5))
     C     MSG           DSPLY
     C                   EVAL      GK(1) = 'dd'
     C                   EVAL      GN(1) = 4
     C                   EVAL      GK(2) = 'cc'
     C                   EVAL      GN(2) = 3
     C                   EVAL      GK(3) = 'bb'
     C                   EVAL      GN(3) = 2
     C                   EVAL      GK(4) = 'aa'
     C                   EVAL      GN(4) = 1
     C                   SORTA     %SUBARR(GK:2:2)
     C                   EVAL      MSG = 'R5 ' + GH
     C                   EVAL      MSG = MSG + ' ' + GK(1) + %CHAR(GN(1))
     C                   EVAL      MSG = MSG + ' ' + GK(2) + %CHAR(GN(2))
     C                   EVAL      MSG = MSG + ' ' + GK(3) + %CHAR(GN(3))
     C                   EVAL      MSG = MSG + ' ' + GK(4) + %CHAR(GN(4))
     C                   EVAL      MSG = MSG + ' ' + GT
     C     MSG           DSPLY
     C                   SETON                                        LR
