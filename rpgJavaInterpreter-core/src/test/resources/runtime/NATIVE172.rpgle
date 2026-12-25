      * NATIVE172: %EDITC of numeric expressions other than a variable
      * or an integer, in a loop: an array element, a field of a data
      * structure in a sum, a sum, a difference, a product, a negation
      * and %ABS, with several edit codes, in the main program and in a
      * procedure that runs natively; Y of a variable too. Run by
      * NativeRuntimeTest.editcOfExpressions, which expects the same
      * output on both runtimes (values in the comments) and no
      * statement left to the old runtime.
      *
      * RPG notes: see NATIVE171 (the same program with %EDITW) and
      * NATIVE151 (DS = data structure, its fields follow it; PR/PI and
      * P ... B/E = a procedure, its D lines are its local data, VALUE =
      * parameter passed by value, RETURN = its value).
      * %EDITC(N : code) = N edited with an edit code: Z = digits only,
      * zero suppressed; 1 and J = thousands and decimal separators (J
      * with a trailing minus for a negative); 4 = decimal separator
      * only, zero is blanks; X = digits with leading zeros; Y = a date
      * (digits split by /).
      * D = declarations (7 2 = 7 digits, 2 of them decimals; DIM(3) =
      * array of 3 elements, A(K) = its K-th), C = code; DO n K ...
      * ENDDO = loop with K from 1 to n; EVAL = assignment, + of strings
      * joins them; DSPLY = the output the test asserts on; SETON LR =
      * end of program.
      *
      * The value is edited with the precision IBM i gives the
      * expression: that of the element; for + and - one integer digit
      * more than the larger operand, with its decimals; for * the
      * digits and decimals of the operands added (N * 3 = 3703.68 has
      * 8 digits, 2 decimals: Z gives 370368); a negation those of its
      * operand, %ABS too (2.50 gives 2.50).
      * The decimal format here is the dot.
     DA                S              5  2 DIM(3)
     DN                S              7  2 INZ(1234.56)
     DD                S              6  0 INZ(181226)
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
      * One line per element, each value in brackets: the element (1),
      * the element plus N (J), plus FLD (4), N minus the element (X),
      * N times 3 (Z), minus N (1), %ABS of the element (2) and K - 1 (Z):
      * [  1.25][  1,235.81 ][   11.75][00123331][  370368][ 1,234.56][  1.25]
      * [    ]
      * [  2.50][  1,232.06 ][    8.00][00123706][  370368][ 1,234.56][  2.50]
      * [   1]
      * [   .00][  1,234.56 ][   10.50][00123456][  370368][ 1,234.56][      ]
      * [   2]
      * (X writes every digit of the field, Y by the digits of the field:
      * issue #931)
     C                   DO        3             K
     C                   EVAL      R = '[' + %EDITC(A(K) : '1') +
     C                             '][' + %EDITC(A(K) + N : 'J') +
     C                             '][' + %EDITC(A(K) + FLD : '4') +
     C                             '][' + %EDITC(N - A(K) : 'X') +
     C                             '][' + %EDITC(N * 3 : 'Z') +
     C                             '][' + %EDITC(- N : '1') +
     C                             '][' + %EDITC(%ABS(A(K)) : '2') +
     C                             '][' + %EDITC(K - 1 : 'Z') + ']'
     C     R             DSPLY
     C                   ENDDO
      * Y of a variable: a date, [18/12/26]
     C                   EVAL      R = '[' + %EDITC(D : 'Y') + ']'
     C     R             DSPLY
     C                   EVAL      R = ED(3)
     C     R             DSPLY
     C                   SETON                                        LR
      * ED(n): for L from 1 to n, the local V (2.5 more at each turn)
      * plus the parameter, edited with 1, each in brackets:
      * [             5.50][             8.00][            10.50]
     PED               B
     DED               PI            80    VARYING
     DpN                             10I 0 VALUE
     DL                S             10I 0
     DV                S              5  2
     DOUT              S             80    VARYING
     C                   DO        pN            L
     C                   EVAL      V = V + 2.5
     C                   EVAL      OUT = OUT + '[' + %EDITC(V + pN : '1')
     C                             + ']'
     C                   ENDDO
     C                   RETURN    OUT
     PED               E
