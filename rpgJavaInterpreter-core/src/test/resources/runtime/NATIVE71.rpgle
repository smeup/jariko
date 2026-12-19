      * Conditions on the status of the last operation, natively: %ERROR
      * (whether the last CALL(E) failed), %EOF and %EQUAL (of the last
      * file read; none here, so off) and %FOUND (whether the last SCAN
      * found its string). Run by NativeRuntimeTest, with the native
      * runtime off and on: the output must be the same. RPG notes: fixed
      * format, D = declarations, C = code. CALL(E) 'X' = call program X,
      * an error sets %ERROR instead of ending the program; A SCAN B = the
      * position of A in B; EVAL = assignment; + of strings joins them;
      * FOR = loop; IF/ELSE/ENDIF = condition; DSPLY = displayed output
      * (what the test checks); SETON LR = end of program.
     DK                S              3  0
     DP                S              3  0
     DR                S             10    VARYING
     C                   FOR       K = 1 TO 2
      * %ERROR is off before the first CALL(E), and stays on after a
      * failed one: R starts with - in the first pass, E in the second
     C                   EVAL      R = ''
     C                   EXSR      ERRCHK
      * A program that does not exist: %ERROR on, R gets E
     C                   CALL(E)   'NOTEXIST'
     C                   EXSR      ERRCHK
      * No file was read: %EOF and %EQUAL are off, R gets - -
     C                   IF        %EOF
     C                   EVAL      R = R + 'O'
     C                   ELSE
     C                   EVAL      R = R + '-'
     C                   ENDIF
     C                   IF        NOT %EQUAL
     C                   EVAL      R = R + '-'
     C                   ENDIF
      * SCAN finds 'b' in the first pass only: F, then -
     C                   IF        K = 1
     C     'b'           SCAN      'abc'         P
     C                   ELSE
     C     'z'           SCAN      'abc'         P
     C                   ENDIF
     C                   IF        %FOUND
     C                   EVAL      R = R + 'F'
     C                   ELSE
     C                   EVAL      R = R + '-'
     C                   ENDIF
     C     R             DSPLY
     C                   ENDFOR
     C                   SETON                                        LR
      * Adds E to R when %ERROR is on, else -
     C     ERRCHK        BEGSR
     C                   IF        %ERROR
     C                   EVAL      R = R + 'E'
     C                   ELSE
     C                   EVAL      R = R + '-'
     C                   ENDIF
     C                   ENDSR
