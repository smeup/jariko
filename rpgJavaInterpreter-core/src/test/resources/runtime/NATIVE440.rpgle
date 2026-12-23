      * NATIVE440: MULT and DIV into elements of arrays, with elements as
      * factors too, with (H) rounding, decimals and digits lost. Run by
      * NativeRuntimeTest.multAndDivIntoElements, which expects the same
      * output on both runtimes and no statement left to the old one.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable: length, decimals; DIM(n) = an array of n elements, A(I)
      * its element I); C = code. MULT F2 R: R = R * F2; F1 MULT F2 R:
      * R = F1 * F2; DIV the same with /; the result is cut to the
      * decimals of R, rounded with (H), and loses the integer digits R
      * cannot hold. EVAL = assignment; %CHAR = a number as text; + joins
      * strings; DSPLY = the output the test asserts on; SETON LR = end of
      * program.
     DN                S              3  0 DIM(4)
     DA                S              5  2 DIM(3)
     DI                S              2  0
     DR                S             60    VARYING
     C                   EVAL      I = 2
     C                   EVAL      N(1) = 7
     C                   EVAL      N(2) = 40
     C                   EVAL      N(3) = 9
     C                   EVAL      N(4) = 3
      * N(2) = 40 * 3 = 120; N(4) = N(1) * N(3) = 63
     C                   MULT      3             N(I)
     C     N(1)          MULT      N(3)          N(4)
      * N(2) = 120 * 10 = 1200, which loses its 4th digit: 200
     C                   MULT      10            N(I)
      * N(3) = 9 / 2 = 4 (cut); N(1) = 7 / 2 = 3.5, rounded by (H): 4
     C                   DIV       2             N(3)
     C                   DIV(H)    2             N(1)
     C                   EVAL      R = %CHAR(N(1)) + ',' + %CHAR(N(2)) + ','
     C                             + %CHAR(N(3)) + ',' + %CHAR(N(4))
      * 4,200,4,63
     C     R             DSPLY
      * A(1) = 10 / 3 = 3.33; A(2) = N(4) / N(1) = 63 / 4 = 15.75;
      * A(1) = 3.33 * 1.5 = 4.995, rounded by (H): 5.00;
      * A(3) = A(2) / A(1) = 15.75 / 5 = 3.15
     C                   EVAL      A(1) = 10
     C                   DIV       3             A(1)
     C     N(4)          DIV       N(1)          A(2)
     C                   MULT(H)   1.5           A(1)
     C     A(2)          DIV       A(1)          A(3)
     C                   EVAL      R = %CHAR(A(1)) + ',' + %CHAR(A(2)) + ','
     C                             + %CHAR(A(3))
      * 5.00,15.75,3.15
     C     R             DSPLY
     C                   SETON                                        LR
