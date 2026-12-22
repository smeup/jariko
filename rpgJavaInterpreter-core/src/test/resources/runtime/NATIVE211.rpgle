      * NATIVE211: DIV and MVR inside procedures, natively, of results that
      * the native runtime cannot know in advance to fit (a variable divisor,
      * a rounded (H) quotient, an MVR): into numbers of the program the
      * native runtime holds (A, Q, R, H), into a number of the program the
      * old runtime holds (O, named by the statement with %SQRT in the loop
      * of the main program, which NativeRuntimeTest.divAndMvrInProcedures
      * keeps on the old runtime) and into locals. The main program calls P1,
      * which declares locals Q, R, O and H and calls P2 in an expression: P2
      * must write the program's numbers, not the locals of P1 (the old
      * runtime resolves some names in the caller first: issue #923). It then
      * calls P3, which does the same through CALLP: P3 is native; the test
      * also keeps CALLP inside procedures on the old runtime (its test
      * hook), where P3 runs on the old runtime, which compiles it alone,
      * with P2 inside. The divisor is positive at the first pass and
      * negative at the second; the test checks the same output on both
      * runtimes and the statements handed to the old runtime (values in the
      * test).
      *
      * RPG notes: see NATIVE143 (procedures) and NATIVE209 (fixed
      * format arithmetic). In a C line factor 1 comes before the
      * operation code, factor 2 after it and the result last: DIV
      * divides factor 1 by factor 2 into the result, truncated to its
      * decimals ((H) rounds half up instead); the MVR right after it
      * stores the remainder, factor 1 less the truncated quotient times
      * factor 2. %CHAR(x) is the text of a number.
     DA                S              7  2
     DQ                S              5  2
     DR                S              5  2
     DH                S              5  1
     DO                S              7  3
     DI                S              5  0
     DK                S              9  0
     DS                S            100    VARYING
     DP1               PR
     DpK                              9  0 VALUE
     DP2               PR           100    VARYING
     DpK                              9  0 VALUE
     DP3               PR
     DpK                              9  0 VALUE
     C     1             DO        2             K
     C                   CALLP     P1(K)
     C                   EXSR      SHOW
     C                   CALLP     P3(K)
     C                   EXSR      SHOW
      * Left to the old runtime by the test: it names O
     C                   EVAL      I = %SQRT(I*I) + O*0
     C                   ENDDO
     C                   SETON                                        LR
      * SHOW: A, Q, R, H and O of the program
     C     SHOW          BEGSR
     C                   EVAL      S = %CHAR(A) + ' ' + %CHAR(Q) + ' '
     C                             + %CHAR(R) + ' ' + %CHAR(H) + ' ' + %CHAR(O)
     C     S             DSPLY
     C                   ENDSR
      * P1: locals Q, R, O and H, set, then P2 called in an expression;
      * shows what P2 returned and its locals afterwards, unchanged
      * (1.11 2.22 3.333 4.4)
     PP1               B
     DP1               PI
     DpK                              9  0 VALUE
     DQ                S              5  2 INZ(1.11)
     DR                S              5  2 INZ(2.22)
     DO                S              7  3 INZ(3.333)
     DH                S              5  1 INZ(4.4)
     DL                S            100    VARYING
     C                   EVAL      L = P2(pK)
     C                   EVAL      L = L + ' | ' + %CHAR(Q) + ' '
     C                             + %CHAR(R) + ' ' + %CHAR(O) + ' ' + %CHAR(H)
     C     L             DSPLY
     PP1               E
      * P3: as P1, but P2 called by CALLP (locals: -5.55 -6.66 -7.777
      * -8.8)
     PP3               B
     DP3               PI
     DpK                              9  0 VALUE
     DQ                S              5  2 INZ(-5.55)
     DR                S              5  2 INZ(-6.66)
     DO                S              7  3 INZ(-7.777)
     DH                S              5  1 INZ(-8.8)
     DL                S            100    VARYING
     C                   CALLP     P2(pK)
     C                   EVAL      L = %CHAR(Q) + ' ' + %CHAR(R) + ' '
     C                             + %CHAR(O) + ' ' + %CHAR(H)
     C     L             DSPLY
     PP3               E
      * P2(k): divisions of the program's A by a local divisor DV (4 at
      * the first pass, -3 at the second); returns its local results
     PP2               B
     DP2               PI           100    VARYING
     DpK                              9  0 VALUE
     DDV               S              5  0
     DLQ               S              3  0
     DLR               S              5  2
     DL                S            100    VARYING
      * A: -12.34 at the first pass, 25.70 at the second
     C                   Z-ADD     -12.34        A
     C     pK            IFEQ      2
     C                   Z-ADD     25.7          A
     C                   ENDIF
     C                   EVAL      DV = 11 - 7 * pK
      * Q and R, program numbers: quotient (-3.08, then -8.56) and
      * remainder (-.02, then .02)
     C     A             DIV       DV            Q
     C                   MVR                     R
      * H: the quotient rounded half up to 1 decimal (-3.1, then -8.6)
     C     A             DIV(H)    DV            H
      * LQ, a local: the integer quotient (-3, then -8); O, a program
      * number the old runtime holds: the remainder (-.340, then 1.700)
     C     A             DIV       DV            LQ
     C                   MVR                     O
      * LR, a local: the remainder of A divided by 2.5 (-2.34, then .70)
     C     A             DIV       2.5           DV
     C                   MVR                     LR
     C                   EVAL      L = %CHAR(LQ) + ' ' + %CHAR(LR) + ' '
     C                             + %CHAR(DV)
     C                   RETURN    L
     PP2               E
