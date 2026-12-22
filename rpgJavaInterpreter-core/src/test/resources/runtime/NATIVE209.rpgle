      * NATIVE209: DO, ADD, SUB, Z-ADD, Z-SUB, MULT and DIV inside procedures
      * into numbers of the program that the old runtime holds, natively. N, I,
      * M, Q and W are named by a statement left to the old runtime in the loop
      * of the main program (the one with %SQRT, which NativeRuntimeTest.
      * fixedArithmeticInProceduresOfNumbersTheOldRuntimeHolds keeps there), so
      * the native runtime keeps no copy of them.
      * The main program calls P1, which declares locals of the same names and
      * calls P2: P2 must write the program's numbers, not the locals of P1 (the
      * old runtime resolves some names in the caller first: issue #923).
      * It then calls P3, which does the same through CALLP: P3 is native; the
      * test also keeps CALLP inside procedures on the old runtime (its test
      * hook), where P3 runs on the old runtime, which compiles it alone, with
      * P2 inside; there too P2 must not write the locals of P3.
      * Values are negative with decimals at the first pass,
      * positive at the second; the test checks the same output on
      * both runtimes and that no statement is handed to the old
      * runtime but the one with %SQRT (and the CALLP of P3 with the
      * hook).
      *
      * RPG notes: see NATIVE143 (procedures) and NATIVE207. In the
      * fixed format C lines, factor 1 comes before the operation code,
      * factor 2 after it and the result last: ADD and SUB compute
      * factor 1 + or - factor 2 (the result itself when factor 1 is
      * blank), Z-ADD and Z-SUB assign factor 2 or its negation, MULT and
      * DIV multiply and divide; (H) rounds half up instead of
      * truncating. A result with more integer digits than the variable
      * loses the high ones. DO n I runs its body with I from factor 1
      * to n.
     DN                S              7  2 INZ(-12.34)
     DI                S              5  0
     DM                S              9  3
     DQ                S              7  2
     DW                S              9  3
     DK                S              9  0
     DR                S            100    VARYING
     DP1               PR
     DpK                              9  0 VALUE
     DP2               PR             5  0
     DpK                              9  0 VALUE
     DP3               PR
     DpK                              9  0 VALUE
     C     1             DO        2             K
     C                   CALLP     P1(K)
     C                   EXSR      SHOW
     C                   CALLP     P3(K)
     C                   EXSR      SHOW
      * Left to the old runtime by the test: it names N, I, M, Q, W
     C                   EVAL      I = %SQRT(I*I) + N*0 + M*0 + Q*0 + W*0
     C                   ENDDO
     C                   SETON                                        LR
      * SHOW: N, I, M, Q and W of the program
     C     SHOW          BEGSR
     C                   EVAL      R = %CHAR(N) + ' ' + %CHAR(I) + ' '
     C                             + %CHAR(M) + ' ' + %CHAR(Q) + ' ' + %CHAR(W)
     C     R             DSPLY
     C                   ENDSR
      * P1: locals N, I, M and Q, set, then P2 called in an expression;
      * shows its locals afterwards, unchanged (5.55 7 1.500 2.25), and
      * the value of P2 (the index I after its DO: 4)
     PP1               B
     DP1               PI
     DpK                              9  0 VALUE
     DN                S              7  2 INZ(5.55)
     DI                S              5  0 INZ(7)
     DM                S              9  3 INZ(1.5)
     DQ                S              7  2 INZ(2.25)
     DJ                S              5  0
     DL                S            100    VARYING
     C                   EVAL      J = P2(pK)
     C                   EVAL      L = %CHAR(J) + ' ' + %CHAR(N) + ' '
     C                             + %CHAR(I) + ' ' + %CHAR(M) + ' ' + %CHAR(Q)
     C     L             DSPLY
     PP1               E
      * P3: as P1, but P2 called by CALLP, and with a local W too
      * (locals: -6.66 -8 -2.500 -1.25 -.500)
     PP3               B
     DP3               PI
     DpK                              9  0 VALUE
     DN                S              7  2 INZ(-6.66)
     DI                S              5  0 INZ(-8)
     DM                S              9  3 INZ(-2.5)
     DQ                S              7  2 INZ(-1.25)
     DW                S              9  3 INZ(-0.5)
     DL                S            100    VARYING
     C                   CALLP     P2(pK)
     C                   EVAL      L = %CHAR(N) + ' ' + %CHAR(I) + ' '
     C                             + %CHAR(M) + ' ' + %CHAR(Q) + ' ' + %CHAR(W)
     C     L             DSPLY
     PP3               E
      * P2(k): arithmetic on the program's numbers, then I returned. At
      * the first pass (k = 1) N starts at -3.75, at the second at 4.25
     PP2               B
     DP2               PI             5  0
     DpK                              9  0 VALUE
     DJ                S              5  0
     C                   Z-ADD     -3.75         N
     C     pK            IFEQ      2
     C                   Z-SUB     -4.25         N
     C                   ENDIF
      * DO with the program's I as index, from k to 3: N grows by I and
      * M is N less 0.5 at each pass
     C     pK            DO        3             I
     C                   ADD       I             N
     C     N             SUB       0.5           M
     C                   ENDDO
      * ADD of a value too large for N (5 integer digits): the high
      * digits are lost
     C                   ADD       99999.99      N
      * M: N times 1.255, truncated, then times -0.7 rounded (H), to 3
      * decimals
     C     N             MULT      1.255         M
     C     M             MULT(H)   -0.7          M
      * Q: N divided by 7; W: M divided by 3, then less Q (a DIV in a
      * procedure is native only when its quotient always fits: no (H),
      * a literal divisor, a dividend with no more integer digits)
     C     N             DIV       7             Q
     C     M             DIV       3             W
     C                   SUB       Q             W
      * I returned through a local J (RETURN does not read I natively)
     C                   Z-ADD     I             J
     C                   RETURN    J
     PP2               E
