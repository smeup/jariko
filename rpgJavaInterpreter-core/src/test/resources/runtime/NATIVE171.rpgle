      * NATIVE171: %EDITW of numeric expressions other than a variable,
      * in a loop: an array element, a field of a data structure in a
      * sum, a sum, a difference, a product, a negation and an integer
      * literal, in the main program and in a procedure that runs
      * natively. Run by NativeRuntimeTest.editwOfExpressions, which
      * expects the same output on both runtimes (values in the
      * comments) and no statement left to the old runtime.
      *
      * RPG notes: see NATIVE93 (%EDITW(N : word) = N edited with an
      * edit word: a blank is the place of a digit, a 0 is where zero
      * suppression stops, the other characters are put between the
      * digits) and NATIVE151 (DS = data structure, its fields follow
      * it; PR/PI and P ... B/E = a procedure, its D lines are its local
      * data, VALUE = parameter passed by value, RETURN = its value).
      * D = declarations (7 2 = 7 digits, 2 of them decimals; DIM(3) =
      * array of 3 elements, A(K) = its K-th), C = code; DO n K ...
      * ENDDO = loop with K from 1 to n; EVAL = assignment, + of strings
      * joins them; DSPLY = the output the test asserts on; SETON LR =
      * end of program.
      *
      * The value is edited with the decimals of the precision IBM i
      * gives the expression: that of the element; for + and - those of
      * the larger operand; for * the decimals of the operands added; a
      * negation those of its operand; for a literal, its own digits. An
      * edit word without a decimal point edits all the digits of the
      * value, its decimals too (N * 3 = 3703.68 gives 370368). Zero
      * suppression blanks the position of the 0 of the edit word too (0
      * edited as '   0,  ' gives '    ,00').
     DA                S              5  2 DIM(3)
     DN                S              7  2 INZ(1234.56)
     DADS              DS
     DFLD                             5  1
     DK                S              3  0
     DR                S             80    VARYING
     DED               PR            80    VARYING
     DpN                             10I 0 VALUE
     C                   EVAL      A(1) = 1.25
     C                   EVAL      A(2) = -2.5
     C                   EVAL      A(3) = 0
     C                   EVAL      FLD = 10.5
      * One line per element, each value in brackets: the element, the
      * element plus N, plus FLD, N minus the element, N times 3, minus N,
      * K - 1 and the literal 42:
      * [   1,25][   1.235,81][  11,75][ 1233,31 ][ 370368][ 123456][  0][ 42]
      * [   2,50][   1.232,06][   8,00][ 1237,06 ][ 370368][ 123456][  1][ 42]
      * [    ,00][   1.234,56][  10,50][ 1234,56 ][ 370368][ 123456][  2][ 42]
     C                   DO        3             K
     C                   EVAL      R = '[' + %EDITW(A(K) : '   0,  ') +
     C                             '][' + %EDITW(A(K) + N : '    .  0,  ') +
     C                             '][' + %EDITW(A(K) + FLD : '   0,  ') +
     C                             '][' + %EDITW(N - A(K) : '    0,  -') +
     C                             '][' + %EDITW(N * 3 : '     0 ') +
     C                             '][' + %EDITW(- N : '     0 ') +
     C                             '][' + %EDITW(K - 1 : ' 0 ') +
     C                             '][' + %EDITW(42 : '0  ') + ']'
     C     R             DSPLY
     C                   ENDDO
      * [   5,50][   8,00][  10,50]
     C                   EVAL      R = ED(3)
     C     R             DSPLY
     C                   SETON                                        LR
      * ED(n): for L from 1 to n, the local V (2.5 more at each turn)
      * plus the parameter, edited, each in brackets
     PED               B
     DED               PI            80    VARYING
     DpN                             10I 0 VALUE
     DL                S             10I 0
     DV                S              5  2
     DOUT              S             80    VARYING
     C                   DO        pN            L
     C                   EVAL      V = V + 2.5
     C                   EVAL      OUT = OUT + '[' + %EDITW(V + pN : '   0,  ')
     C                             + ']'
     C                   ENDDO
     C                   RETURN    OUT
     PED               E
