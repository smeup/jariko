      * LOOKUP and %LOOKUP of figurative constants (jariko issue 1001).
      * Test: Ibmi1001CompareTest.
      * Lines ending in 1 are %LOOKUP, in 2 the LOOKUP opcode; 2 = index found.
      *
      * RPG notes: fixed format; D = declarations; C = code; VARYING = a string
      * with a current length; IF..ENDIF = condition; DSPLY = the output the
      * test
      * asserts on; SETON LR = end of program. A figurative constant (*BLANKS,
      * *ZEROS, *ALL'x', *ON..) has the length of the field it is compared with.
      * The output was verified on IBM i V7R5.
     D MSG             S             80    VARYING
     D A               S              6    VARYING DIM(3)
     D F               S              2    DIM(3)
     D N               S              5  0
     C                   SETOFF                                       50
      * next case: A(1) = 'b'
     C                   EVAL      A(1) = 'b'
     C                   EVAL      A(2) = ''
     C                   EVAL      A(3) = 'a'
     C                   EVAL      N = %LOOKUP(*ZEROS: A)
     C                   EVAL      MSG = 'R11 ' + %CHAR(N)
     C     MSG           DSPLY
     C                   Z-ADD     1             N
     C     *ZEROS        LOOKUP    A(N)                                   50
     C                   EVAL      MSG = 'R12 ' + %CHAR(N)
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' found'
     C                   ENDIF
     C     MSG           DSPLY
      * next case: A(1) = 'b'
     C                   EVAL      A(1) = 'b'
     C                   EVAL      A(2) = ''
     C                   EVAL      A(3) = 'a'
     C                   EVAL      N = %LOOKUP(*ALL'k': A)
     C                   EVAL      MSG = 'R21 ' + %CHAR(N)
     C     MSG           DSPLY
     C                   Z-ADD     1             N
     C     *ALL'k'       LOOKUP    A(N)                                   50
     C                   EVAL      MSG = 'R22 ' + %CHAR(N)
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' found'
     C                   ENDIF
     C     MSG           DSPLY
      * next case: F(1) = 'ab'
     C                   EVAL      F(1) = 'ab'
     C                   EVAL      F(2) = '  '
     C                   EVAL      F(3) = 'cd'
     C                   EVAL      N = %LOOKUP(*BLANKS: F)
     C                   EVAL      MSG = 'S11 ' + %CHAR(N)
     C     MSG           DSPLY
     C                   Z-ADD     1             N
     C     *BLANKS       LOOKUP    F(N)                                   50
     C                   EVAL      MSG = 'S12 ' + %CHAR(N)
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' found'
     C                   ENDIF
     C     MSG           DSPLY
      * next case: F(1) = 'ab'
     C                   EVAL      F(1) = 'ab'
     C                   EVAL      F(2) = '00'
     C                   EVAL      F(3) = 'cd'
     C                   EVAL      N = %LOOKUP(*ZEROS: F)
     C                   EVAL      MSG = 'S21 ' + %CHAR(N)
     C     MSG           DSPLY
     C                   Z-ADD     1             N
     C     *ZEROS        LOOKUP    F(N)                                   50
     C                   EVAL      MSG = 'S22 ' + %CHAR(N)
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' found'
     C                   ENDIF
     C     MSG           DSPLY
      * next case: F(1) = 'ab'
     C                   EVAL      F(1) = 'ab'
     C                   EVAL      F(2) = 'kk'
     C                   EVAL      F(3) = 'cd'
     C                   EVAL      N = %LOOKUP(*ALL'k': F)
     C                   EVAL      MSG = 'S31 ' + %CHAR(N)
     C     MSG           DSPLY
     C                   Z-ADD     1             N
     C     *ALL'k'       LOOKUP    F(N)                                   50
     C                   EVAL      MSG = 'S32 ' + %CHAR(N)
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' found'
     C                   ENDIF
     C     MSG           DSPLY
      * next case: F(1) = 'ab'
     C                   EVAL      F(1) = 'ab'
     C                   EVAL      F(2) = '11'
     C                   EVAL      F(3) = 'cd'
     C                   EVAL      N = %LOOKUP(*ON: F)
     C                   EVAL      MSG = 'S41 ' + %CHAR(N)
     C     MSG           DSPLY
     C                   Z-ADD     1             N
     C     *ON           LOOKUP    F(N)                                   50
     C                   EVAL      MSG = 'S42 ' + %CHAR(N)
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' found'
     C                   ENDIF
     C     MSG           DSPLY
      * next case: F(1) = 'ab'
     C                   EVAL      F(1) = 'ab'
     C                   EVAL      F(2) = '00'
     C                   EVAL      F(3) = 'cd'
     C                   EVAL      N = %LOOKUP(*OFF: F)
     C                   EVAL      MSG = 'S51 ' + %CHAR(N)
     C     MSG           DSPLY
     C                   Z-ADD     1             N
     C     *OFF          LOOKUP    F(N)                                   50
     C                   EVAL      MSG = 'S52 ' + %CHAR(N)
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' found'
     C                   ENDIF
     C     MSG           DSPLY
      * next case: F(1) = 'ab'
     C                   EVAL      F(1) = 'ab'
     C                   EVAL      F(2) = *HIVAL
     C                   EVAL      F(3) = 'cd'
     C                   EVAL      N = %LOOKUP(*HIVAL: F)
     C                   EVAL      MSG = 'S61 ' + %CHAR(N)
     C     MSG           DSPLY
     C                   Z-ADD     1             N
     C     *HIVAL        LOOKUP    F(N)                                   50
     C                   EVAL      MSG = 'S62 ' + %CHAR(N)
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' found'
     C                   ENDIF
     C     MSG           DSPLY
      * next case: F(1) = 'ab'
     C                   EVAL      F(1) = 'ab'
     C                   EVAL      F(2) = *LOVAL
     C                   EVAL      F(3) = 'cd'
     C                   EVAL      N = %LOOKUP(*LOVAL: F)
     C                   EVAL      MSG = 'S71 ' + %CHAR(N)
     C     MSG           DSPLY
     C                   Z-ADD     1             N
     C     *LOVAL        LOOKUP    F(N)                                   50
     C                   EVAL      MSG = 'S72 ' + %CHAR(N)
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' found'
     C                   ENDIF
     C     MSG           DSPLY
     C                   SETON                                        LR
