      * Operations on an integer array subfield: arithmetic, SORTA, LOOKUP, MOVE
      * of the whole array, CLEAR, RESET, *ZEROS, overlay (jariko #1008).
      * Run by Ibmi1008Test. Each output line starts with the tag of its case;
      * the expected lines are the IBM i ones.
      * Fixed format: D = declarations, C = code, DSPLY = the output the test
      * asserts on, SETON LR = end of program. QUALIFIED: subfields are written
      * as DS.NAME. DIM = array, INZ = initialised.
      * Left out, not supported by jariko: B03 (XFOOT of a qualified array),
      * B29-B32 (overflow: jariko stops instead of status 00103).
     D MSG             S             52    VARYING
     D N               S             10I 0
     D K               S             10I 0
     D X               S             10I 0 DIM(3)
     D LA              DS                  QUALIFIED INZ
     D  A                            10I 0 DIM(3)
     D  TL                            2    INZ('ZZ')
     D LB              DS                  QUALIFIED INZ
     D  A                            10I 0 DIM(3)
     D  TL                            2    INZ('ZZ')
     D                 DS
     D SS                            12
     D IA                            10I 0 DIM(3) OVERLAY(SS)
     D I1                            10I 0 OVERLAY(SS:1)
     D I2                            10I 0 OVERLAY(SS:5)
     D                 DS
     D UA                            10I 0 DIM(3) INZ
     D UT                             2    INZ('ZZ')
     D IZ              DS                  QUALIFIED INZ
     D  A                            10I 0 DIM(3)
     D  U                             5U 0 DIM(2)
     D  TL                            2    INZ('ZZ')
     D SM              DS                  QUALIFIED INZ
     D  B                             3I 0 DIM(2)
     D  U                             3U 0 DIM(2)
     C                   EVAL      LA.A(1) = 30
     C                   EVAL      LA.A(2) = -10
     C                   EVAL      LA.A(3) = 20
     C                   EVAL      MSG = 'B01'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(LA.A(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(LA.A(2))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(LA.A(3))
     C                   EVAL      MSG = MSG + ' ' + LA.TL
     C     MSG           DSPLY
     C                   EVAL      N = LA.A(1) + LA.A(2)
     C                   EVAL      MSG = 'B02 ' + %CHAR(N)
     C     MSG           DSPLY
     C                   XFOOT     LA.A          N
     C                   EVAL      MSG = 'B04 ' + %CHAR(N)
     C     MSG           DSPLY
     C                   EVAL      N = %LOOKUP(-10: LA.A)
     C                   EVAL      MSG = 'B05 ' + %CHAR(N)
     C     MSG           DSPLY
     C                   Z-ADD     1             N
     C                   EVAL      K = 20
     C     K             LOOKUP    LA.A(N)                                50
     C                   EVAL      MSG = 'B06 ' + %CHAR(N)
     C     MSG           DSPLY
     C                   SORTA     LA.A
     C                   EVAL      MSG = 'B07'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(LA.A(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(LA.A(2))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(LA.A(3))
     C                   EVAL      MSG = MSG + ' ' + LA.TL
     C     MSG           DSPLY
     C                   EVAL      LA.A(1) = 30
     C                   EVAL      LA.A(2) = -10
     C                   EVAL      LA.A(3) = 20
     C                   EVAL      X = LA.A
     C                   EVAL      MSG = 'B08'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(X(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(X(2))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(X(3))
     C     MSG           DSPLY
     C                   EVAL      X(1) = 1
     C                   EVAL      X(2) = 2
     C                   EVAL      X(3) = -3
     C                   EVAL      LA.A = X
     C                   EVAL      MSG = 'B09'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(LA.A(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(LA.A(2))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(LA.A(3))
     C                   EVAL      MSG = MSG + ' ' + LA.TL
     C     MSG           DSPLY
     C                   EVAL      LA.A = 5
     C                   EVAL      MSG = 'B10'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(LA.A(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(LA.A(2))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(LA.A(3))
     C                   EVAL      MSG = MSG + ' ' + LA.TL
     C     MSG           DSPLY
     C                   EVAL      LA.A += 1
     C                   EVAL      MSG = 'B11'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(LA.A(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(LA.A(2))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(LA.A(3))
     C                   EVAL      MSG = MSG + ' ' + LA.TL
     C     MSG           DSPLY
     C                   EVAL      LA.A = LA.A * 2
     C                   EVAL      MSG = 'B12'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(LA.A(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(LA.A(2))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(LA.A(3))
     C                   EVAL      MSG = MSG + ' ' + LA.TL
     C     MSG           DSPLY
     C                   EVAL      UA(1) = 30
     C                   EVAL      UA(2) = -10
     C                   EVAL      UA(3) = 20
     C                   Z-ADD     9             UA(1)
     C                   ADD       1             UA(2)
     C                   SUB       1             UA(3)
     C                   EVAL      MSG = 'B13'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(UA(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(UA(2))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(UA(3))
     C                   EVAL      MSG = MSG + ' ' + UT
     C     MSG           DSPLY
     C                   Z-ADD     4             UA
     C                   EVAL      MSG = 'B14'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(UA(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(UA(2))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(UA(3))
     C                   EVAL      MSG = MSG + ' ' + UT
     C     MSG           DSPLY
     C                   ADD       1             UA
     C                   EVAL      MSG = 'B15'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(UA(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(UA(2))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(UA(3))
     C                   EVAL      MSG = MSG + ' ' + UT
     C     MSG           DSPLY
     C                   EVAL      MSG = 'B16'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(IZ.A(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(IZ.A(2))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(IZ.A(3))
     C                   EVAL      MSG = MSG + ' ' + IZ.TL
     C     MSG           DSPLY
     C                   EVAL      MSG = 'B17 ' + %CHAR(IZ.U(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(IZ.U(2))
     C     MSG           DSPLY
     C                   EVAL      LA.A(1) = 30
     C                   EVAL      LA.A(2) = -10
     C                   EVAL      LA.A(3) = 20
     C                   CLEAR                   LA.A
     C                   EVAL      MSG = 'B18'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(LA.A(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(LA.A(2))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(LA.A(3))
     C                   EVAL      MSG = MSG + ' ' + LA.TL
     C     MSG           DSPLY
     C                   EVAL      LA.A(1) = 30
     C                   EVAL      LA.A(2) = -10
     C                   EVAL      LA.A(3) = 20
     C                   CLEAR                   LA
     C                   EVAL      MSG = 'B19'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(LA.A(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(LA.A(2))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(LA.A(3))
     C                   EVAL      MSG = MSG + ' ' + LA.TL
     C     MSG           DSPLY
     C                   EVAL      LA.A(1) = 30
     C                   EVAL      LA.A(2) = -10
     C                   EVAL      LA.A(3) = 20
     C                   RESET                   LA
     C                   EVAL      MSG = 'B20'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(LA.A(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(LA.A(2))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(LA.A(3))
     C                   EVAL      MSG = MSG + ' ' + LA.TL
     C     MSG           DSPLY
     C                   EVAL      LA.A(1) = 30
     C                   EVAL      LA.A(2) = -10
     C                   EVAL      LA.A(3) = 20
     C                   EVAL      LB = LA
     C                   EVAL      MSG = 'B21'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(LB.A(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(LB.A(2))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(LB.A(3))
     C                   EVAL      MSG = MSG + ' ' + LB.TL
     C     MSG           DSPLY
     C                   EVAL      LA.A(1) = 7.9
     C                   EVAL      LA.A(2) = -7.9
     C                   EVAL(H)   LA.A(3) = 7.5
     C                   EVAL      MSG = 'B22'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(LA.A(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(LA.A(2))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(LA.A(3))
     C                   EVAL      MSG = MSG + ' ' + LA.TL
     C     MSG           DSPLY
     C                   EVAL      LA.A(1) = *ZEROS
     C                   EVAL      LA.A(2) = *HIVAL
     C                   EVAL      LA.A(3) = *LOVAL
     C                   EVAL      MSG = 'B23'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(LA.A(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(LA.A(2))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(LA.A(3))
     C                   EVAL      MSG = MSG + ' ' + LA.TL
     C     MSG           DSPLY
     C                   EVAL      LA.A(1) = 30
     C                   EVAL      LA.A(2) = -10
     C                   EVAL      LA.A(3) = 20
     C                   EVAL      LA.A = *ZEROS
     C                   EVAL      MSG = 'B24'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(LA.A(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(LA.A(2))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(LA.A(3))
     C                   EVAL      MSG = MSG + ' ' + LA.TL
     C     MSG           DSPLY
     C                   EVAL      IA(1) = 11
     C                   EVAL      IA(2) = -12
     C                   EVAL      IA(3) = 13
     C                   EVAL      MSG = 'B25'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(IA(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(IA(2))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(IA(3))
     C     MSG           DSPLY
     C                   EVAL      MSG = 'B26 ' + %CHAR(I1) + ' ' + %CHAR(I2)
     C     MSG           DSPLY
     C                   EVAL      I2 = 99
     C                   EVAL      MSG = 'B27 ' + %CHAR(IA(2))
     C     MSG           DSPLY
     C                   EVAL      SM.B(1) = -1
     C                   EVAL      SM.B(2) = 100
     C                   EVAL      SM.U(1) = 200
     C                   EVAL      SM.U(2) = 1
     C                   EVAL      MSG = 'B28'
     C                   EVAL      MSG = MSG + ' ' + %CHAR(SM.B(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(SM.B(2))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(SM.U(1))
     C                   EVAL      MSG = MSG + ' ' + %CHAR(SM.U(2))
     C     MSG           DSPLY
     C                   SETON                                        LR
