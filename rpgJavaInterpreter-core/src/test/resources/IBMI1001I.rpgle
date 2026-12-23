      * Character fields against figurative constants, and LOOKUP / %LOOKUP
      * (jariko issue 1001). Test: Ibmi1001CompareTest. M lines: YES/NO of one
      * comparison. N lines: the index found, 0 = none.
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
      * next case: F = '00'
     C                   EVAL      F = '00'
     C                   EVAL      MSG = 'M11'
     C                   IF        F = *ZEROS
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'M12'
     C                   IF        F <> *ZEROS
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'M13'
     C                   IF        F > *ZEROS
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'M14'
     C                   IF        F < *ZEROS
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'M15'
     C                   IF        *ZEROS = F
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
      * next case: V = '00'
     C                   EVAL      V = '00'
     C                   EVAL      MSG = 'M21'
     C                   IF        V = *ZEROS
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'M22'
     C                   IF        V <> *ZEROS
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'M23'
     C                   IF        V > *ZEROS
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'M24'
     C                   IF        V < *ZEROS
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'M25'
     C                   IF        *ZEROS = V
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
      * next case: F = 'kk'
     C                   EVAL      F = 'kk'
     C                   EVAL      MSG = 'M31'
     C                   IF        F = *ALL'k'
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'M32'
     C                   IF        F <> *ALL'k'
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'M33'
     C                   IF        F > *ALL'k'
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'M34'
     C                   IF        F < *ALL'k'
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'M35'
     C                   IF        *ALL'k' = F
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
      * next case: V = 'kk'
     C                   EVAL      V = 'kk'
     C                   EVAL      MSG = 'M41'
     C                   IF        V = *ALL'k'
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'M42'
     C                   IF        V <> *ALL'k'
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'M43'
     C                   IF        V > *ALL'k'
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'M44'
     C                   IF        V < *ALL'k'
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'M45'
     C                   IF        *ALL'k' = V
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
      * next case: F = 'ab'
     C                   EVAL      F = 'ab'
     C                   EVAL      MSG = 'M51'
     C                   IF        F = *ZEROS
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'M52'
     C                   IF        F <> *ZEROS
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'M53'
     C                   IF        F > *ZEROS
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'M54'
     C                   IF        F < *ZEROS
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'M55'
     C                   IF        *ZEROS = F
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
      * next case: F = '  '
     C                   EVAL      F = '  '
     C                   EVAL      MSG = 'M61'
     C                   IF        F = *BLANKS
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'M62'
     C                   IF        F <> *BLANKS
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'M63'
     C                   IF        F > *BLANKS
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'M64'
     C                   IF        F < *BLANKS
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
     C                   EVAL      MSG = 'M65'
     C                   IF        *BLANKS = F
     C                   EVAL      MSG = MSG + ' YES'
     C                   ELSE
     C                   EVAL      MSG = MSG + ' NO'
     C                   ENDIF
     C     MSG           DSPLY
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
     C                   Z-ADD     1             N
     C     *ON           LOOKUP    A(N)                                   50
     C                   EVAL      MSG = 'N42 ' + %CHAR(N)
     C                   IF        *IN50
     C                   EVAL      MSG = MSG + ' found'
     C                   ENDIF
     C     MSG           DSPLY
     C                   SETON                                        LR
