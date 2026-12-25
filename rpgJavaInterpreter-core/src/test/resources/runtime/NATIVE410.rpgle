      * NATIVE410: RETURN of expressions in procedures that the old
      * runtime runs. Run by NativeRuntimeTest.returnOfExpressionsIn
      * ProceduresTheOldRuntimeRuns, which keeps the statements with
      * KEPT (the calls) on the old runtime: the procedures then run on
      * the old runtime's procedure interpreter, which hands their
      * statements to the native runtime (compiled alone, as a program,
      * because they have a loop). Their RETURN gives an expression: the
      * caller gets the value as it is, so %CHAR shows its decimals
      * (an integer sum, a product with decimals, literals, %ABS, %SCAN,
      * a string literal and a comparison).
      * The test expects the same output on both runtimes, and no
      * statement of the procedures left to the old runtime.
      *
      * RPG notes: fixed format; D = declarations (PR = prototype of a
      * procedure, PI = its interface; VALUE = parameter passed by
      * value; S = standalone variable; N = indicator, *ON or *OFF;
      * VARYING = string of varying length); C = code; P ... B /
      * P ... E = start and end of a procedure. EVAL = assignment;
      * DO = loop with an index; RETURN = the value of the procedure;
      * %CHAR = value as text; %ABS = absolute value; %SCAN = position
      * of a string in another; DSPLY = the output the test asserts on;
      * SETON LR = end of program.
     DPI               PR             5  0
     D N                              3  0 VALUE
     DPD               PR             7  2
     D K                              5  2 VALUE
     DPL               PR             5  0
     DPA               PR             5  2
     D K                              5  2 VALUE
     DPR               PR             5  2
     DPC               PR             3  0
     DPS               PR            10
     DPB               PR              N
     D N                              3  0 VALUE
     DPV               PR             5  2
     D K                              5  2 VALUE
     DKEPT1            S             10    VARYING
     DKEPT2            S             10    VARYING
     DKEPT3            S             10    VARYING
     DKEPT4            S             10    VARYING
     DKEPT5            S             10    VARYING
     DKEPT6            S             10    VARYING
     DKEPT7            S             10
     DKEPTB            S               N
     DKEPT8            S             40    VARYING
     DR                S             80    VARYING
      * Expected: 9 10.00 7 7.50 1.50 3 [abc       ] 1 .625
      * (1+2+3 + 3; (2.50+2.50) * 2; 7; %ABS(2.50 - 10); 1.50;
      * 'c' at 3 in 'abcd'; 'abc'; 3 > 2; 2.50 / 4 with the digits of
      * the division, not cut to the 2 decimals of PV)
     C                   EVAL      KEPT1 = %CHAR(PI(3))
     C                   EVAL      KEPT2 = %CHAR(PD(2.5))
     C                   EVAL      KEPT3 = %CHAR(PL())
     C                   EVAL      KEPT4 = %CHAR(PA(2.5))
     C                   EVAL      KEPT5 = %CHAR(PR())
     C                   EVAL      KEPT6 = %CHAR(PC())
     C                   EVAL      KEPT7 = PS()
     C                   EVAL      KEPTB = PB(3)
     C                   EVAL      KEPT8 = %CHAR(PV(2.5))
     C                   EVAL      R = KEPT1 + ' ' + KEPT2 + ' ' + KEPT3
     C                   EVAL      R = R + ' ' + KEPT4 + ' ' + KEPT5
     C                   EVAL      R = R + ' ' + KEPT6 + ' [' + KEPT7 + ']'
     C                   EVAL      R = R + ' ' + %CHAR(KEPTB) + ' ' + KEPT8
     C     R             DSPLY
     C                   SETON                                        LR
      * PI: the sum of 1 to N, plus N (integers: an integer)
     PPI               B
     DPI               PI             5  0
     D N                              3  0 VALUE
     DS                S              5  0
     DI                S              3  0
     C     1             DO        N             I
     C                   EVAL      S = S + I
     C                   ENDDO
     C                   RETURN    S + N
     PPI               E
      * PD: K added twice, times 2 (a number with 2 decimals)
     PPD               B
     DPD               PI             7  2
     D K                              5  2 VALUE
     DT                S              7  2
     DI                S              3  0
     C     1             DO        2             I
     C                   EVAL      T = T + K
     C                   ENDDO
     C                   RETURN    T * 2
     PPD               E
      * PL: the integer literal 7
     PPL               B
     DPL               PI             5  0
     DI                S              3  0
     C     1             DO        2             I
     C                   ENDDO
     C                   RETURN    7
     PPL               E
      * PA: %ABS of K - 10
     PPA               B
     DPA               PI             5  2
     D K                              5  2 VALUE
     DI                S              3  0
     C     1             DO        2             I
     C                   ENDDO
     C                   RETURN    %ABS(K - 10)
     PPA               E
      * PR: the decimal literal 1.50
     PPR               B
     DPR               PI             5  2
     DI                S              3  0
     C     1             DO        2             I
     C                   ENDDO
     C                   RETURN    1.50
     PPR               E
      * PC: the position of 'c' in 'abcd' (%SCAN)
     PPC               B
     DPC               PI             3  0
     DI                S              3  0
     DW                S              4    INZ('abcd')
     C     1             DO        2             I
     C                   ENDDO
     C                   RETURN    %SCAN('c' : W)
     PPC               E
      * PS: the string literal 'abc'
     PPS               B
     DPS               PI            10
     DI                S              3  0
     C     1             DO        2             I
     C                   ENDDO
     C                   RETURN    'abc'
     PPS               E
      * PB: whether N is greater than 2 (an indicator)
     PPB               B
     DPB               PI              N
     D N                              3  0 VALUE
     DI                S              3  0
     C     1             DO        2             I
     C                   ENDDO
     C                   RETURN    N > 2
     PPB               E
      * PV: K / 4 (a division)
     PPV               B
     DPV               PI             5  2
     D K                              5  2 VALUE
     DI                S              3  0
     C     1             DO        2             I
     C                   ENDDO
     C                   RETURN    K / 4
     PPV               E
