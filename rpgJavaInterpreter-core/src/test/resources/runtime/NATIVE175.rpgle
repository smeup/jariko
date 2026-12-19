      * NATIVE175: %CHAR of numeric expressions other than a variable
      * or an integer, in a loop: sums, differences, products and
      * negations of variables with and without decimals, of decimal
      * literals, of a field of a data structure and of %LEN, in the
      * main program and in a procedure that runs natively. Run by
      * NativeRuntimeTest.charOfExpressions, which expects the same
      * output on both runtimes (values in the comments) and no
      * statement left to the old runtime.
      *
      * RPG notes: see NATIVE172 (D = declarations, 5 2 = 5 digits, 2
      * of them decimals; DS = data structure, its fields follow it;
      * DO n K ... ENDDO = loop with K from 1 to n; PR/PI and P ... B/E
      * = a procedure, VALUE = parameter passed by value, RETURN = its
      * value; DSPLY = the output the test asserts on; SETON LR = end of
      * program). %CHAR(N) = the number as text: a minus sign first, no
      * leading zeros (0.375 is written .375) and as many decimals as
      * the value the old runtime computes has: the larger number of
      * decimals of the operands of + and -, their sum for *, those of
      * the operand for a negation (2.50 * -7 gives -17.50).
     DA                S              5  2 INZ(2.5)
     DB                S              3  0 INZ(-7)
     DC                S              7  3 INZ(-0.125)
     DT                S             10    INZ('ABC')
     DADS              DS
     DFLD                             5  1 INZ(10.5)
     DK                S              3  0
     DR                S             80    VARYING
     DCH               PR            80    VARYING
     DpN                             10I 0 VALUE
      * One line per K, each value in brackets: A + B * K, A - C, A * B,
      * minus A, A * C, C + 0.5 * K, K - 1, A - A, FLD + %LEN(T) - K:
      * [-4.50][2.625][-17.50][-2.50][-.31250][.375][0][.00][19.5]
      * [-11.50][2.625][-17.50][-2.50][-.31250][.875][1][.00][18.5]
      * [-18.50][2.625][-17.50][-2.50][-.31250][1.375][2][.00][17.5]
     C                   DO        3             K
     C                   EVAL      R = '[' + %CHAR(A + B * K) +
     C                             '][' + %CHAR(A - C) +
     C                             '][' + %CHAR(A * B) +
     C                             '][' + %CHAR(- A) +
     C                             '][' + %CHAR(A * C) +
     C                             '][' + %CHAR(C + 0.5 * K) +
     C                             '][' + %CHAR(K - 1) +
     C                             '][' + %CHAR(A - A) +
     C                             '][' + %CHAR(FLD + %LEN(T) - K) + ']'
     C     R             DSPLY
     C                   ENDDO
      * Minus a negative integer, an integer times a decimal literal:
      * [7][-10.50]
     C                   EVAL      R = '[' + %CHAR(- B) +
     C                             '][' + %CHAR(B * 1.50) + ']'
     C     R             DSPLY
     C                   EVAL      R = CH(3)
     C     R             DSPLY
     C                   SETON                                        LR
      * CH(n): for L from 1 to n, the local V (1.25 less at each turn)
      * times the parameter, each in brackets:
      * [-3.75][-7.50][-11.25]
     PCH               B
     DCH               PI            80    VARYING
     DpN                             10I 0 VALUE
     DL                S             10I 0
     DV                S              5  2
     DOUT              S             80    VARYING
     C                   DO        pN            L
     C                   EVAL      V = V - 1.25
     C                   EVAL      OUT = OUT + '[' + %CHAR(V * pN) + ']'
     C                   ENDDO
     C                   RETURN    OUT
     PCH               E
