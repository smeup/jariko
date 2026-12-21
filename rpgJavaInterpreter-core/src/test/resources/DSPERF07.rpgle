      * DSPERF07: performance of a data structure passed to a procedure
      * in a loop. The order line ORD is passed by reference as a string
      * of its length (37); the procedure CALC copies it into a local
      * structure of the same layout, computes the amount and a class,
      * copies it back into the parameter (so into ORD) and returns the
      * amount. A LIKEDS parameter would be the modern form, but jariko
      * does not parse it yet (NullPointerException on the prototype;
      * see the ignored InterpreterTest.executePROCEDURE_N).
      * Run by DSPerformanceTest.executeDSPERF07 (a performance test),
      * which checks the displayed checksum.
      * RPG notes: see DSPERF03; also PR = prototype of a procedure, P
      * ... B / P ... E = its start and end, PI = its parameters, the
      * number on the PR and PI lines its return type; RETURN = the
      * value it returns.
     DORD              DS                  QUALIFIED
     D  QTA                           7  0
     D  PRZ                           9  2
     D  IMP                          11  2
     D  COD                          10
     DCALC             PR            11  2
     D  O                            37
     DI                S              7  0
     DN                S              7  0
     DTOT              S             15  2
     DR                S             80
      * 100000 calls: quantity 1 to 50, price 0.50; TOT adds the
      * returned amounts, N counts the lines CALC classed 'BIG'
      * (amount over 10). Shown: TOT, N and the amount and class of
      * the last line (quantity 1). Expected: 1275000.00 60000 .50 SMALL
     C     1             DO        100000        I
     C                   EVAL      ORD.QTA = %REM(I:50) + 1
     C                   EVAL      ORD.PRZ = 0.5
     C                   EVAL      TOT = TOT + CALC(ORD)
     C                   IF        ORD.COD = 'BIG'
     C                   EVAL      N = N + 1
     C                   ENDIF
     C                   ENDDO
     C                   EVAL      R = %CHAR(TOT) + ' ' + %CHAR(N) + ' '
     C                             + %CHAR(ORD.IMP) + ' ' + ORD.COD
     C     R             DSPLY
     C                   SETON                                        LR
      * CALC: amount = quantity * price, class 'BIG' over 10 else
      * 'SMALL', both written back into the parameter; returns the amount
     PCALC             B
     DCALC             PI            11  2
     D  O                            37
     DLOC              DS                  QUALIFIED
     D  QTA                           7  0
     D  PRZ                           9  2
     D  IMP                          11  2
     D  COD                          10
     C                   EVAL      LOC = O
     C                   EVAL      LOC.IMP = LOC.QTA * LOC.PRZ
     C                   IF        LOC.IMP > 10
     C                   EVAL      LOC.COD = 'BIG'
     C                   ELSE
     C                   EVAL      LOC.COD = 'SMALL'
     C                   ENDIF
     C                   EVAL      O = LOC
     C                   RETURN    LOC.IMP
     PCALC             E
