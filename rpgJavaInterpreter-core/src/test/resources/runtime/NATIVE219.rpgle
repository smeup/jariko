      * NATIVE219: SCAN of an empty searched value with an error
      * indicator, natively, in the main program and in a procedure, in
      * loops: the error indicator is set on, %FOUND off, the result field
      * and the found indicator are left as they are (status 00100, as on
      * IBM i). Run by NativeRuntimeTest.emptyScans, which expects the same
      * output on both runtimes (expected values in the comments) and checks
      * that no statement goes to the old runtime.
      *
      * RPG notes: see NATIVE125 (SCAN) and NATIVE162 (SCAN in a procedure;
      * PR/PI and P ... B/E = a procedure, its D lines are its local data,
      * VALUE = parameter passed by value, RETURN = its value). A:N SCAN B P
      * = position in P of the first N characters of A in B, 0 if none; its
      * indicators: 73-74 (here 60) = error, 75-76 (here 50) = found. A
      * number in columns 10-11 conditions a line: it runs only when that
      * indicator is on. %FOUND = whether the last SCAN found something.
      * SETON/SETOFF = indicators on/off; VARYING = string of varying length
      * ('' is empty); %SUBST(S:P:N) = N characters of S from P; DO n K ...
      * ENDDO = loop with K from 1 to n; IF/ELSE/ENDIF; EVAL = assignment;
      * %CHAR = number as text; + of strings joins them; EXSR/BEGSR =
      * subroutine call/definition; DSPLY = the output the test asserts on;
      * SETON LR = end of program.
     DS                S             10    INZ('ABCABCABC')
     DV                S             10    VARYING
     DP                S              3  0
     DK                S              3  0
     DW                S              1
     DR                S             80    VARYING
     DLOOK             PR            80    VARYING
     DpN                             10I 0 VALUE
      * For K from 1 to 3, V is the first K characters of ' BC' without
      * blanks ('', 'B', 'BC'): the error indicator 60, the found
      * indicator 50 (set on before), %FOUND and P (set to 9 before),
      * each followed by a comma:
      * 1,1,-,9,0,1,+,2,0,1,+,2,
     C                   EVAL      R = ''
     C                   DO        3             K
     C                   EVAL      V = %TRIM(%SUBST(' BC':1:K))
     C                   EVAL      P = 9
     C                   SETON                                        50
     C                   SETOFF                                       60
     C     V             SCAN      S             P                      6050
     C                   EXSR      SHOW
     C                   ENDDO
     C     R             DSPLY
      * LOOK(3): the same SCANs in a procedure, then one of a literal cut
      * to 0 characters: 1,1,-,9,0,1,+,2,0,1,+,2,1,1,-,9,
     C                   EVAL      R = LOOK(3)
     C     R             DSPLY
     C                   SETON                                        LR
      * Adds to R the error and found indicators, %FOUND and P
     C     SHOW          BEGSR
     C                   EVAL      W = '0'
     C   60              EVAL      W = '1'
     C                   EVAL      R = R + W + ','
     C                   EVAL      W = '0'
     C   50              EVAL      W = '1'
     C                   EVAL      R = R + W + ','
     C                   IF        %FOUND
     C                   EVAL      R = R + '+,'
     C                   ELSE
     C                   EVAL      R = R + '-,'
     C                   ENDIF
     C                   EVAL      R = R + %CHAR(P) + ','
     C                   ENDSR
      * LOOK(n): for J from 1 to n, SCAN of the first J characters of
      * ' BC' without blanks in S, as above; then of 'BC' cut to 0
     PLOOK             B
     DLOOK             PI            80    VARYING
     DpN                             10I 0 VALUE
     DJ                S             10I 0
     DX                S              3  0
     DL                S             10    VARYING
     DOUT              S             80    VARYING
     C                   DO        pN            J
     C                   EVAL      L = %TRIM(%SUBST(' BC':1:J))
     C                   EVAL      X = 9
     C                   SETON                                        50
     C                   SETOFF                                       60
     C     L             SCAN      S             X                      6050
     C                   EVAL      W = '0'
     C   60              EVAL      W = '1'
     C                   EVAL      OUT = OUT + W + ','
     C                   EVAL      W = '0'
     C   50              EVAL      W = '1'
     C                   EVAL      OUT = OUT + W + ','
     C                   IF        %FOUND
     C                   EVAL      OUT = OUT + '+,'
     C                   ELSE
     C                   EVAL      OUT = OUT + '-,'
     C                   ENDIF
     C                   EVAL      OUT = OUT + %CHAR(X) + ','
     C                   ENDDO
     C                   EVAL      X = 9
     C                   SETON                                        50
     C                   SETOFF                                       60
     C     'BC':0        SCAN      S             X                      6050
     C                   EVAL      W = '0'
     C   60              EVAL      W = '1'
     C                   EVAL      OUT = OUT + W + ','
     C                   EVAL      W = '0'
     C   50              EVAL      W = '1'
     C                   EVAL      OUT = OUT + W + ','
     C                   IF        %FOUND
     C                   EVAL      OUT = OUT + '+,'
     C                   ELSE
     C                   EVAL      OUT = OUT + '-,'
     C                   ENDIF
     C                   EVAL      OUT = OUT + %CHAR(X) + ','
     C                   RETURN    OUT
     PLOOK             E
