      * %LOOKUP, %LOOKUPLT, %LOOKUPLE, %LOOKUPGT and %LOOKUPGE of figurative
      * constants on sorted character arrays (jariko issue 1001).
      * Test: Ibmi1001CompareTest.
      *
      * RPG notes: fixed format; D = declarations (ASCEND/DESCEND = sorted
      * array);
      * C = code; DSPLY = the output the test asserts on; SETON LR = end. A
      * figurative constant has the length of the element. A line 'T21 4 3 4 5
      * 4'
      * is constant 2: the index found by each of the five functions, in the
      * order
      * above, 0 = none. T = ascending array, U = descending. Verified on IBM i.
     D MSG             S             80    VARYING
     D A               S              2    DIM(5) ASCEND
     D D               S              2    DIM(5) DESCEND
     D N               S              5  0
      * the elements in EBCDIC order: blank, letters, digits
     C                   EVAL      A(1) = '  '
     C                   EVAL      D(5) = '  '
     C                   EVAL      A(2) = 'ab'
     C                   EVAL      D(4) = 'ab'
     C                   EVAL      A(3) = 'kk'
     C                   EVAL      D(3) = 'kk'
     C                   EVAL      A(4) = '00'
     C                   EVAL      D(2) = '00'
     C                   EVAL      A(5) = '11'
     C                   EVAL      D(1) = '11'
      * the five functions for each constant: index of the element equal to,
      * lower, lower or equal, greater, greater or equal (0 = none)
     C                   EVAL      MSG = 'T11 '
     C                   EVAL      N = %LOOKUP(*BLANKS: A)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(*BLANKS: A)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(*BLANKS: A)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(*BLANKS: A)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(*BLANKS: A)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
     C                   EVAL      MSG = 'T21 '
     C                   EVAL      N = %LOOKUP(*ZEROS: A)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(*ZEROS: A)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(*ZEROS: A)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(*ZEROS: A)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(*ZEROS: A)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
     C                   EVAL      MSG = 'T31 '
     C                   EVAL      N = %LOOKUP(*ALL'k': A)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(*ALL'k': A)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(*ALL'k': A)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(*ALL'k': A)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(*ALL'k': A)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
     C                   EVAL      MSG = 'T41 '
     C                   EVAL      N = %LOOKUP(*ON: A)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(*ON: A)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(*ON: A)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(*ON: A)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(*ON: A)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
     C                   EVAL      MSG = 'T51 '
     C                   EVAL      N = %LOOKUP(*OFF: A)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(*OFF: A)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(*OFF: A)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(*OFF: A)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(*OFF: A)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
     C                   EVAL      MSG = 'T61 '
     C                   EVAL      N = %LOOKUP(*HIVAL: A)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(*HIVAL: A)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(*HIVAL: A)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(*HIVAL: A)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(*HIVAL: A)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
     C                   EVAL      MSG = 'T71 '
     C                   EVAL      N = %LOOKUP(*LOVAL: A)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(*LOVAL: A)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(*LOVAL: A)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(*LOVAL: A)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(*LOVAL: A)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
      * the five functions for each constant: index of the element equal to,
      * lower, lower or equal, greater, greater or equal (0 = none)
     C                   EVAL      MSG = 'U11 '
     C                   EVAL      N = %LOOKUP(*BLANKS: D)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(*BLANKS: D)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(*BLANKS: D)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(*BLANKS: D)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(*BLANKS: D)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
     C                   EVAL      MSG = 'U21 '
     C                   EVAL      N = %LOOKUP(*ZEROS: D)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(*ZEROS: D)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(*ZEROS: D)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(*ZEROS: D)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(*ZEROS: D)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
     C                   EVAL      MSG = 'U31 '
     C                   EVAL      N = %LOOKUP(*ALL'k': D)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(*ALL'k': D)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(*ALL'k': D)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(*ALL'k': D)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(*ALL'k': D)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
     C                   EVAL      MSG = 'U41 '
     C                   EVAL      N = %LOOKUP(*ON: D)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(*ON: D)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(*ON: D)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(*ON: D)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(*ON: D)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
     C                   EVAL      MSG = 'U51 '
     C                   EVAL      N = %LOOKUP(*OFF: D)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(*OFF: D)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(*OFF: D)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(*OFF: D)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(*OFF: D)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
     C                   EVAL      MSG = 'U61 '
     C                   EVAL      N = %LOOKUP(*HIVAL: D)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(*HIVAL: D)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(*HIVAL: D)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(*HIVAL: D)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(*HIVAL: D)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
     C                   EVAL      MSG = 'U71 '
     C                   EVAL      N = %LOOKUP(*LOVAL: D)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLT(*LOVAL: D)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPLE(*LOVAL: D)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGT(*LOVAL: D)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C                   EVAL      N = %LOOKUPGE(*LOVAL: D)
     C                   EVAL      MSG = MSG + ' ' + %CHAR(N)
     C     MSG           DSPLY
     C                   SETON                                        LR
