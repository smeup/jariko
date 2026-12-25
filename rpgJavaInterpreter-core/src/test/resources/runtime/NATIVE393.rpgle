      * NATIVE393: named constants that a procedure declares (C lines
      * among its own data), read in its statements: a string, a
      * hexadecimal one, an integer and a decimal number, one with the
      * name of a constant of the program, which it hides. Run by
      * NativeRuntimeTest.procedureConstants, which expects the same
      * output on both runtimes (the old runtime's) and no statement
      * left to the old runtime.
      * In jariko a hexadecimal constant X'0D' holds the text between its
      * quotes ('0D'), on both runtimes (on IBM i it is one byte).
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable, C = named constant with its value in CONST(...); 9 2 =
      * a number of 9 digits, 2 of them decimals; VARYING = string of
      * varying length); C = code. P ... B and P ... E = start and end of
      * a procedure, whose D lines are its own (local) data (PR = its
      * prototype, PI = its interface, a parameter line below them: VALUE
      * = passed by value). EVAL = assignment; 'A' + B = text A followed
      * by B; %CHAR = number as text; %SCAN(A : B) = position of A in B
      * (0 when not found); IF ... ENDIF = condition; DO n ... ENDDO =
      * loop n times; RETURN = the value of the procedure; DSPLY = the
      * output the test asserts on; SETON LR = end of program.
     DR                S             60    VARYING
     DK                C                   CONST(100)
     DCNS              PR            60    VARYING
     DpS                             10    VALUE
      * CNS('x0Dy') twice: the same values at each call.
      * Expected: ab 0D|0|9.75 found 2 eq 9.75 (twice)
     C                   DO        2
     C                   EVAL      R = CNS('x0Dy')
     C     R             DSPLY
     C                   ENDDO
      * K of the program, which CNS hides with its own K.
      * Expected: 100
     C                   EVAL      R = %CHAR(K)
     C     R             DSPLY
     C                   SETON                                        LR
      * CNS(pS): its constants in strings, numbers, a scan of pS and a
      * comparison (trailing blanks do not count in =).
     PCNS              B
     DCNS              PI            60    VARYING
     DpS                             10    VALUE
     DK                C                   CONST(7)
     DDEC              C                   CONST(1.25)
     DTXT              C                   CONST('ab ')
     DHX               C                   CONST(X'0D')
     DC1               S              1
     DN                S              9  2
     DOUT              S             60    VARYING
     C                   EVAL      C1 = HX
     C                   EVAL      N = K * DEC + 1
     C                   EVAL      OUT = TXT + HX + '|' + C1 + '|' + %CHAR(N)
     C                   IF        %SCAN(HX : pS) > 0
     C                   EVAL      OUT = OUT + ' found ' + %CHAR(%SCAN(HX : pS))
     C                   ENDIF
     C                   IF        TXT = 'ab'
     C                   EVAL      OUT = OUT + ' eq'
     C                   ENDIF
     C                   RETURN    OUT + ' ' + %CHAR(N + K - K)
     PCNS              E
