      * %LOOKUP and LOOKUP on VARYING arrays with short elements (jariko issue
      * 1001). Test: Ibmi1001CompareTest. %LOOKUP uses the declared element
      * length
      * (6): 'kk' is not *ALL'k'. LOOKUP uses the current length: it is. A line:
      * the %LOOKUP index, then op = the LOOKUP one. X = unsorted, Y = sorted.
      *
      * RPG notes: fixed format; D = declarations (VARYING = string with a
      * current length; ASCEND/DESCEND = sorted array); C = code; DSPLY = the
      * output the test asserts on; SETON LR = end. The output was verified on
      * IBM i V7R5.
      *
     D MSG             S             80    VARYING
     D U               S              6    VARYING DIM(4)
     D A               S              6    VARYING DIM(4) ASCEND
     D N               S              5  0
     C                   SETOFF                                       50
      * short elements and one of the declared length
     C                   EVAL      U(1) = 'kk'
     C                   EVAL      U(2) = '00'
     C                   EVAL      U(3) = 'kkkkkk'
     C                   EVAL      U(4) = '11'
     C                   EVAL      A(1) = 'kk'
     C                   EVAL      A(2) = 'kkkkkk'
     C                   EVAL      A(3) = '00'
     C                   EVAL      A(4) = '11'
      * line X1: constant *BLANKS
     C                   EVAL      MSG = 'X11 '
     C                   EVAL      N = %LOOKUP(*BLANKS: U)
     C                   EVAL      MSG = MSG + %CHAR(N)
     C                   Z-ADD     1             N
     C                   SETOFF                                       50
     C     *BLANKS       LOOKUP    U(N)                                   50
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' op ' + %CHAR(N)
     C                   ENDIF
     C     MSG           DSPLY
      * line X2: constant *ZEROS
     C                   EVAL      MSG = 'X21 '
     C                   EVAL      N = %LOOKUP(*ZEROS: U)
     C                   EVAL      MSG = MSG + %CHAR(N)
     C                   Z-ADD     1             N
     C                   SETOFF                                       50
     C     *ZEROS        LOOKUP    U(N)                                   50
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' op ' + %CHAR(N)
     C                   ENDIF
     C     MSG           DSPLY
      * line X3: constant *ALL'k'
     C                   EVAL      MSG = 'X31 '
     C                   EVAL      N = %LOOKUP(*ALL'k': U)
     C                   EVAL      MSG = MSG + %CHAR(N)
     C                   Z-ADD     1             N
     C                   SETOFF                                       50
     C     *ALL'k'       LOOKUP    U(N)                                   50
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' op ' + %CHAR(N)
     C                   ENDIF
     C     MSG           DSPLY
      * line X4: constant *ON
     C                   EVAL      MSG = 'X41 '
     C                   EVAL      N = %LOOKUP(*ON: U)
     C                   EVAL      MSG = MSG + %CHAR(N)
     C                   Z-ADD     1             N
     C                   SETOFF                                       50
     C     *ON           LOOKUP    U(N)                                   50
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' op ' + %CHAR(N)
     C                   ENDIF
     C     MSG           DSPLY
      * line X5: constant *OFF
     C                   EVAL      MSG = 'X51 '
     C                   EVAL      N = %LOOKUP(*OFF: U)
     C                   EVAL      MSG = MSG + %CHAR(N)
     C                   Z-ADD     1             N
     C                   SETOFF                                       50
     C     *OFF          LOOKUP    U(N)                                   50
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' op ' + %CHAR(N)
     C                   ENDIF
     C     MSG           DSPLY
      * line X6: constant *HIVAL
     C                   EVAL      MSG = 'X61 '
     C                   EVAL      N = %LOOKUP(*HIVAL: U)
     C                   EVAL      MSG = MSG + %CHAR(N)
     C                   Z-ADD     1             N
     C                   SETOFF                                       50
     C     *HIVAL        LOOKUP    U(N)                                   50
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' op ' + %CHAR(N)
     C                   ENDIF
     C     MSG           DSPLY
      * line X7: constant *LOVAL
     C                   EVAL      MSG = 'X71 '
     C                   EVAL      N = %LOOKUP(*LOVAL: U)
     C                   EVAL      MSG = MSG + %CHAR(N)
     C                   Z-ADD     1             N
     C                   SETOFF                                       50
     C     *LOVAL        LOOKUP    U(N)                                   50
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' op ' + %CHAR(N)
     C                   ENDIF
     C     MSG           DSPLY
      * line Y1: constant *BLANKS
     C                   EVAL      MSG = 'Y11 '
     C                   EVAL      N = %LOOKUP(*BLANKS: A)
     C                   EVAL      MSG = MSG + %CHAR(N)
     C                   Z-ADD     1             N
     C                   SETOFF                                       50
     C     *BLANKS       LOOKUP    A(N)                                   50
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' op ' + %CHAR(N)
     C                   ENDIF
     C     MSG           DSPLY
      * line Y2: constant *ZEROS
     C                   EVAL      MSG = 'Y21 '
     C                   EVAL      N = %LOOKUP(*ZEROS: A)
     C                   EVAL      MSG = MSG + %CHAR(N)
     C                   Z-ADD     1             N
     C                   SETOFF                                       50
     C     *ZEROS        LOOKUP    A(N)                                   50
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' op ' + %CHAR(N)
     C                   ENDIF
     C     MSG           DSPLY
      * line Y3: constant *ALL'k'
     C                   EVAL      MSG = 'Y31 '
     C                   EVAL      N = %LOOKUP(*ALL'k': A)
     C                   EVAL      MSG = MSG + %CHAR(N)
     C                   Z-ADD     1             N
     C                   SETOFF                                       50
     C     *ALL'k'       LOOKUP    A(N)                                   50
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' op ' + %CHAR(N)
     C                   ENDIF
     C     MSG           DSPLY
      * line Y4: constant *ON
     C                   EVAL      MSG = 'Y41 '
     C                   EVAL      N = %LOOKUP(*ON: A)
     C                   EVAL      MSG = MSG + %CHAR(N)
     C                   Z-ADD     1             N
     C                   SETOFF                                       50
     C     *ON           LOOKUP    A(N)                                   50
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' op ' + %CHAR(N)
     C                   ENDIF
     C     MSG           DSPLY
      * line Y5: constant *OFF
     C                   EVAL      MSG = 'Y51 '
     C                   EVAL      N = %LOOKUP(*OFF: A)
     C                   EVAL      MSG = MSG + %CHAR(N)
     C                   Z-ADD     1             N
     C                   SETOFF                                       50
     C     *OFF          LOOKUP    A(N)                                   50
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' op ' + %CHAR(N)
     C                   ENDIF
     C     MSG           DSPLY
      * line Y6: constant *HIVAL
     C                   EVAL      MSG = 'Y61 '
     C                   EVAL      N = %LOOKUP(*HIVAL: A)
     C                   EVAL      MSG = MSG + %CHAR(N)
     C                   Z-ADD     1             N
     C                   SETOFF                                       50
     C     *HIVAL        LOOKUP    A(N)                                   50
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' op ' + %CHAR(N)
     C                   ENDIF
     C     MSG           DSPLY
      * line Y7: constant *LOVAL
     C                   EVAL      MSG = 'Y71 '
     C                   EVAL      N = %LOOKUP(*LOVAL: A)
     C                   EVAL      MSG = MSG + %CHAR(N)
     C                   Z-ADD     1             N
     C                   SETOFF                                       50
     C     *LOVAL        LOOKUP    A(N)                                   50
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' op ' + %CHAR(N)
     C                   ENDIF
     C     MSG           DSPLY
     C                   SETON                                        LR
