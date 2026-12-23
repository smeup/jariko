      * LOOKUP and %LOOKUP of figurative constants on an empty element
      * (jariko issue 1001). Test: Ibmi1001Test. Lines: the index found, 0 =
      * none.
      *
      * RPG notes: fixed format; D = declarations; C = code; VARYING = a string
      * with a current length; IF..ENDIF = condition; DSPLY = the output the
      * test
      * asserts on; SETON LR = end of program. The output was verified on IBM i.
     D MSG             S             80    VARYING
     D V               S              6    VARYING
     D F               S              2
     D A               S              6    VARYING DIM(3)
     D N               S              5  0
     C                   SETOFF                                       50
      * next case: A(1) = 'b'
     C                   EVAL      A(1) = 'b'
     C                   EVAL      A(2) = ''
     C                   EVAL      A(3) = 'a'
     C                   EVAL      N = %LOOKUP(*LOVAL: A)
     C                   EVAL      MSG = 'N11 ' + %CHAR(N)
     C     MSG           DSPLY
     C                   Z-ADD     1             N
     C     *LOVAL        LOOKUP    A(N)                                   50
     C                   EVAL      MSG = 'N12 ' + %CHAR(N)
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' found'
     C                   ENDIF
     C     MSG           DSPLY
      * next case: A(1) = 'b'
     C                   EVAL      A(1) = 'b'
     C                   EVAL      A(2) = ''
     C                   EVAL      A(3) = 'a'
     C                   EVAL      N = %LOOKUP(*HIVAL: A)
     C                   EVAL      MSG = 'N21 ' + %CHAR(N)
     C     MSG           DSPLY
     C                   Z-ADD     1             N
     C     *HIVAL        LOOKUP    A(N)                                   50
     C                   EVAL      MSG = 'N22 ' + %CHAR(N)
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' found'
     C                   ENDIF
     C     MSG           DSPLY
      * next case: A(1) = 'b'
     C                   EVAL      A(1) = 'b'
     C                   EVAL      A(2) = ''
     C                   EVAL      A(3) = 'a'
     C                   EVAL      N = %LOOKUP(*BLANKS: A)
     C                   EVAL      MSG = 'N31 ' + %CHAR(N)
     C     MSG           DSPLY
     C                   Z-ADD     1             N
     C     *BLANKS       LOOKUP    A(N)                                   50
     C                   EVAL      MSG = 'N32 ' + %CHAR(N)
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' found'
     C                   ENDIF
     C     MSG           DSPLY
      * next case: A(1) = 'b'
     C                   EVAL      A(1) = 'b'
     C                   EVAL      A(2) = ''
     C                   EVAL      A(3) = 'a'
     C                   EVAL      N = %LOOKUP(*ON: A)
     C                   EVAL      MSG = 'N41 ' + %CHAR(N)
     C     MSG           DSPLY
     C                   SETON                                        LR
