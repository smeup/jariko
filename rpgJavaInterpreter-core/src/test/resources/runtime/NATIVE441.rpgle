      * NATIVE441: SCAN into a whole array (the positions of all the
      * occurrences), CHECK with an indicator and no result field, CHECK
      * and CHECKR into elements of arrays. Run by
      * NativeRuntimeTest.scanAndCheckIntoArraysAndIndicators, which
      * expects the same output on both runtimes and no statement left to
      * the old one.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable: length, decimals; C = named constant; DIM(n) = an array
      * of n elements, P(I) its element I; INZ = initial value); C = code.
      * F1 SCAN F2:S R 40: the positions of F1 in F2 from S into R, an
      * array gets each occurrence and zeros after them, indicator 40 on
      * when found. F1 CHECK F2 R: the position of the first character of
      * F2 that is not in F1 (CHECKR: the last one), 0 when none; with no
      * R, indicator 40 gets it (on when there is one). SETOFF = indicator
      * off; EVAL = assignment; %CHAR = a value as text; *IN40 = the
      * indicator 40, '1' or '0'; + joins strings; DSPLY = the output the
      * test asserts on; SETON LR = end of program.
     DS                S             10    INZ('abcabcabca')
     DW                S              6    INZ('aaaabb')
     DDG               C                   '0123456789'
     DT                S              4
     DP                S              2  0 DIM(5)
     DQ                S              2  0 DIM(2)
     DO                S              2  0 DIM(3)
     DE                S              2  0 DIM(3)
     DK                S              2  0
     DR                S             60    VARYING
      * 'a' in S at 1, 4, 7 and 10: 1,4,7,10,0 and 40 on
     C                   SETOFF                                           40
     C     'a'           SCAN      S             P                        40
     C                   EXSR      SHOWP
      * 'b' in S from 4: 5,8,0,0,0
     C     'b'           SCAN      S:4           P                        40
     C                   EXSR      SHOWP
      * 'z' is not in S: all the elements 0, and 40 off
     C     'z'           SCAN      S             P                        40
     C                   EXSR      SHOWP
      * 'a' in S, Q keeps the first two: 1,4; 'aa' in W at 1, 2 and 3
      * (they overlap): 1,2,3. Shows 1,4 1,2,3
     C     'a'           SCAN      S             Q
     C     'aa'          SCAN      W             O
     C                   EVAL      R = %CHAR(Q(1)) + ',' + %CHAR(Q(2)) + ' '
     C                             + %CHAR(O(1)) + ',' + %CHAR(O(2)) + ','
     C                             + %CHAR(O(3))
     C     R             DSPLY
      * CHECK of digits: '2019' has none other, 40 off; '201A' has one, on
     C                   EVAL      T = '2019'
     C     DG            CHECK     T                                      40
     C                   EVAL      R = *IN40
     C                   EVAL      T = '201A'
     C     DG            CHECK     T                                      40
     C                   EVAL      R = R + *IN40
      * The first one into E(2): 4; the last one ('A019') into E(K): 1;
      * none ('2019') into E(1): 0. Shows 01 0,4,1
     C                   EVAL      K = 3
     C     DG            CHECK     T             E(2)
     C                   EVAL      T = 'A019'
     C     DG            CHECKR    T             E(K)
     C                   EVAL      E(1) = 9
     C                   EVAL      T = '2019'
     C     DG            CHECK     T             E(1)
     C                   EVAL      R = R + ' ' + %CHAR(E(1)) + ',' + %CHAR(E(2))
     C                             + ',' + %CHAR(E(3))
     C     R             DSPLY
     C                   SETON                                        LR
      * SHOWP: shows the elements of P and the indicator 40
     C     SHOWP         BEGSR
     C                   EVAL      R = %CHAR(P(1)) + ',' + %CHAR(P(2)) + ','
     C                             + %CHAR(P(3)) + ',' + %CHAR(P(4)) + ','
     C                             + %CHAR(P(5)) + ' ' + *IN40
     C     R             DSPLY
     C                   ENDSR
