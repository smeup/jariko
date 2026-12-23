      * %LOOKUP family and LOOKUP on sorted VARYING arrays with empty elements
      * (jariko issue 1001). Test: Ibmi1001CompareTest. %LOOKUP compares with a
      * constant of the declared element length (6), so an empty element matches
      * only *BLANKS; LOOKUP uses the current length, so it matches any
      * constant.
      * A line: %LOOKUP, LT, LE, GT, GE indexes (0 = none), then op = LOOKUP.
      *
      * RPG notes: fixed format; D = declarations (VARYING = string with a
      * current length; ASCEND/DESCEND = sorted array); C = code; DSPLY = the
      * output the test asserts on; SETON LR = end. The output was verified on
      * IBM i V7R5.
      * V21 and W21 are left out: on duplicate elements LE/GE differ (older).
      *
     D MSG             S             80    VARYING
     D A               S              6    VARYING DIM(5) ASCEND
     D D               S              6    VARYING DIM(5) DESCEND
     D N               S              5  0
     C                   SETOFF                                       50
      * array values: one empty element, or two in the second round
     C                   EVAL      A(1) = ''
     C                   EVAL      D(5) = ''
     C                   EVAL      A(2) = 'a'
     C                   EVAL      D(4) = 'a'
     C                   EVAL      A(3) = 'kk'
     C                   EVAL      D(3) = 'kk'
     C                   EVAL      A(4) = '0'
     C                   EVAL      D(2) = '0'
     C                   EVAL      A(5) = '1'
     C                   EVAL      D(1) = '1'
      * line V11: constant *BLANKS
     C                   EVAL      MSG = 'V11 '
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
     C                   Z-ADD     1             N
     C                   SETOFF                                       50
     C     *BLANKS       LOOKUP    A(N)                                   50
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' op ' + %CHAR(N)
     C                   ENDIF
     C     MSG           DSPLY
      * line V12: constant *ZEROS
     C                   EVAL      MSG = 'V12 '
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
     C                   Z-ADD     1             N
     C                   SETOFF                                       50
     C     *ZEROS        LOOKUP    A(N)                                   50
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' op ' + %CHAR(N)
     C                   ENDIF
     C     MSG           DSPLY
      * line V13: constant *ALL'k'
     C                   EVAL      MSG = 'V13 '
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
     C                   Z-ADD     1             N
     C                   SETOFF                                       50
     C     *ALL'k'       LOOKUP    A(N)                                   50
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' op ' + %CHAR(N)
     C                   ENDIF
     C     MSG           DSPLY
      * line V14: constant *ON
     C                   EVAL      MSG = 'V14 '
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
     C                   Z-ADD     1             N
     C                   SETOFF                                       50
     C     *ON           LOOKUP    A(N)                                   50
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' op ' + %CHAR(N)
     C                   ENDIF
     C     MSG           DSPLY
      * line V15: constant *OFF
     C                   EVAL      MSG = 'V15 '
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
     C                   Z-ADD     1             N
     C                   SETOFF                                       50
     C     *OFF          LOOKUP    A(N)                                   50
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' op ' + %CHAR(N)
     C                   ENDIF
     C     MSG           DSPLY
      * line V16: constant *HIVAL
     C                   EVAL      MSG = 'V16 '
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
     C                   Z-ADD     1             N
     C                   SETOFF                                       50
     C     *HIVAL        LOOKUP    A(N)                                   50
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' op ' + %CHAR(N)
     C                   ENDIF
     C     MSG           DSPLY
      * line V17: constant *LOVAL
     C                   EVAL      MSG = 'V17 '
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
     C                   Z-ADD     1             N
     C                   SETOFF                                       50
     C     *LOVAL        LOOKUP    A(N)                                   50
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' op ' + %CHAR(N)
     C                   ENDIF
     C     MSG           DSPLY
      * line W11: constant *BLANKS
     C                   EVAL      MSG = 'W11 '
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
     C                   Z-ADD     1             N
     C                   SETOFF                                       50
     C     *BLANKS       LOOKUP    D(N)                                   50
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' op ' + %CHAR(N)
     C                   ENDIF
     C     MSG           DSPLY
      * line W12: constant *ZEROS
     C                   EVAL      MSG = 'W12 '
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
     C                   Z-ADD     1             N
     C                   SETOFF                                       50
     C     *ZEROS        LOOKUP    D(N)                                   50
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' op ' + %CHAR(N)
     C                   ENDIF
     C     MSG           DSPLY
      * line W13: constant *ALL'k'
     C                   EVAL      MSG = 'W13 '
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
     C                   Z-ADD     1             N
     C                   SETOFF                                       50
     C     *ALL'k'       LOOKUP    D(N)                                   50
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' op ' + %CHAR(N)
     C                   ENDIF
     C     MSG           DSPLY
      * line W14: constant *ON
     C                   EVAL      MSG = 'W14 '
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
     C                   Z-ADD     1             N
     C                   SETOFF                                       50
     C     *ON           LOOKUP    D(N)                                   50
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' op ' + %CHAR(N)
     C                   ENDIF
     C     MSG           DSPLY
      * line W15: constant *OFF
     C                   EVAL      MSG = 'W15 '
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
     C                   Z-ADD     1             N
     C                   SETOFF                                       50
     C     *OFF          LOOKUP    D(N)                                   50
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' op ' + %CHAR(N)
     C                   ENDIF
     C     MSG           DSPLY
      * line W16: constant *HIVAL
     C                   EVAL      MSG = 'W16 '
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
     C                   Z-ADD     1             N
     C                   SETOFF                                       50
     C     *HIVAL        LOOKUP    D(N)                                   50
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' op ' + %CHAR(N)
     C                   ENDIF
     C     MSG           DSPLY
      * line W17: constant *LOVAL
     C                   EVAL      MSG = 'W17 '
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
     C                   Z-ADD     1             N
     C                   SETOFF                                       50
     C     *LOVAL        LOOKUP    D(N)                                   50
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' op ' + %CHAR(N)
     C                   ENDIF
     C     MSG           DSPLY
      * array values: one empty element, or two in the second round
     C                   EVAL      A(1) = ''
     C                   EVAL      D(5) = ''
     C                   EVAL      A(2) = ''
     C                   EVAL      D(4) = ''
     C                   EVAL      A(3) = 'kk'
     C                   EVAL      D(3) = 'kk'
     C                   EVAL      A(4) = '00'
     C                   EVAL      D(2) = '00'
     C                   EVAL      A(5) = '11'
     C                   EVAL      D(1) = '11'
      * line V22: constant *ZEROS
     C                   EVAL      MSG = 'V22 '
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
     C                   Z-ADD     1             N
     C                   SETOFF                                       50
     C     *ZEROS        LOOKUP    A(N)                                   50
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' op ' + %CHAR(N)
     C                   ENDIF
     C     MSG           DSPLY
      * line V23: constant *ALL'k'
     C                   EVAL      MSG = 'V23 '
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
     C                   Z-ADD     1             N
     C                   SETOFF                                       50
     C     *ALL'k'       LOOKUP    A(N)                                   50
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' op ' + %CHAR(N)
     C                   ENDIF
     C     MSG           DSPLY
      * line V24: constant *ON
     C                   EVAL      MSG = 'V24 '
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
     C                   Z-ADD     1             N
     C                   SETOFF                                       50
     C     *ON           LOOKUP    A(N)                                   50
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' op ' + %CHAR(N)
     C                   ENDIF
     C     MSG           DSPLY
      * line V25: constant *OFF
     C                   EVAL      MSG = 'V25 '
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
     C                   Z-ADD     1             N
     C                   SETOFF                                       50
     C     *OFF          LOOKUP    A(N)                                   50
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' op ' + %CHAR(N)
     C                   ENDIF
     C     MSG           DSPLY
      * line V26: constant *HIVAL
     C                   EVAL      MSG = 'V26 '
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
     C                   Z-ADD     1             N
     C                   SETOFF                                       50
     C     *HIVAL        LOOKUP    A(N)                                   50
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' op ' + %CHAR(N)
     C                   ENDIF
     C     MSG           DSPLY
      * line V27: constant *LOVAL
     C                   EVAL      MSG = 'V27 '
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
     C                   Z-ADD     1             N
     C                   SETOFF                                       50
     C     *LOVAL        LOOKUP    A(N)                                   50
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' op ' + %CHAR(N)
     C                   ENDIF
     C     MSG           DSPLY
      * line W22: constant *ZEROS
     C                   EVAL      MSG = 'W22 '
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
     C                   Z-ADD     1             N
     C                   SETOFF                                       50
     C     *ZEROS        LOOKUP    D(N)                                   50
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' op ' + %CHAR(N)
     C                   ENDIF
     C     MSG           DSPLY
      * line W23: constant *ALL'k'
     C                   EVAL      MSG = 'W23 '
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
     C                   Z-ADD     1             N
     C                   SETOFF                                       50
     C     *ALL'k'       LOOKUP    D(N)                                   50
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' op ' + %CHAR(N)
     C                   ENDIF
     C     MSG           DSPLY
      * line W24: constant *ON
     C                   EVAL      MSG = 'W24 '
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
     C                   Z-ADD     1             N
     C                   SETOFF                                       50
     C     *ON           LOOKUP    D(N)                                   50
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' op ' + %CHAR(N)
     C                   ENDIF
     C     MSG           DSPLY
      * line W25: constant *OFF
     C                   EVAL      MSG = 'W25 '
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
     C                   Z-ADD     1             N
     C                   SETOFF                                       50
     C     *OFF          LOOKUP    D(N)                                   50
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' op ' + %CHAR(N)
     C                   ENDIF
     C     MSG           DSPLY
      * line W26: constant *HIVAL
     C                   EVAL      MSG = 'W26 '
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
     C                   Z-ADD     1             N
     C                   SETOFF                                       50
     C     *HIVAL        LOOKUP    D(N)                                   50
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' op ' + %CHAR(N)
     C                   ENDIF
     C     MSG           DSPLY
      * line W27: constant *LOVAL
     C                   EVAL      MSG = 'W27 '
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
     C                   Z-ADD     1             N
     C                   SETOFF                                       50
     C     *LOVAL        LOOKUP    D(N)                                   50
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' op ' + %CHAR(N)
     C                   ENDIF
     C     MSG           DSPLY
     C                   SETON                                        LR
