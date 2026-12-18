      * NATIVE200: MOVE and MOVEL, inside a procedure that runs
      * natively, into numbers and strings of the program (not locals of
      * the procedure), of sources the native runtime used to leave to
      * the old runtime there: a number with decimals (negative too),
      * digits in a string, a string literal into a number, a number
      * into a string, with and without (P). Run by NativeRuntimeTest.
      * moveIntoProgramVariablesInNativeProcedures, which expects the
      * same output on both runtimes (values in the test) and no
      * statement of the main program left to the old runtime (the call
      * of MV would be, were MV not native).
      *
      * RPG notes: see NATIVE143 (procedures) and NATIVE194 (MOVE). MOVE:
      * the digits or characters of factor 2 written over the right end
      * of the result; MOVEL: over its left end; (P): the result cleared
      * first (blanks or zeros). VARYING: a string whose length changes.
     DG                S              7  2 INZ(-12.34)
     DD                S              7  2 INZ(5.67)
     DI                S              5  0 INZ(98765)
     DJ                S              4  1 INZ(-1.5)
     DS                S             10    INZ('ABCDEFGHIJ')
     DC                S              8    INZ('12345678')
     DX                S              6    INZ('000009')
     DV                S              9  2 INZ(7777777.77)
     DN                S              7  3 INZ(1111.111)
     DR                S            200    VARYING
     DMV               PR           200    VARYING
     DpN                             10I 0 VALUE
     C                   EVAL      R = MV(2)
     C     R             DSPLY
      * The variables of the program after the calls, shown by the
      * main program
     C                   EVAL      R = %CHAR(I) + ' ' + %CHAR(J) + ' ' + S
     C                             + ' ' + %CHAR(V) + ' ' + C + ' '
     C                             + %CHAR(D) + ' ' + %CHAR(N)
     C     R             DSPLY
     C                   SETON                                        LR
      * MV(n): n passes of MOVE and MOVEL into variables of the program;
      * at each pass D decreases by 100.5 and X gets the next digit, the
      * moved values are written to OUT, separated by blanks, each pass
      * ending by /.
     PMV               B
     DMV               PI           200    VARYING
     DpN                             10I 0 VALUE
     DK                S             10I 0
     DOUT              S            200    VARYING
     C                   DO        pN            K
      * I: the right digits of D (a number with decimals)
     C                   MOVE      D             I
      * J: the right digits of G (negative): J negative
     C                   MOVE      G             J
      * S: the digits of D on its left
     C                   MOVEL     D             S
      * V cleared, then the digits of the string X on its right
     C                   MOVE(P)   X             V
      * C: the digits of J on its right (a number into a string)
     C                   MOVE      J             C
      * D: the digits of the literal '42' on its right
     C                   MOVE      '42'          D
      * N: the digits of J on its left, J negative: N negative
     C                   MOVEL     J             N
     C                   EVAL      OUT = OUT + %CHAR(I) + ' ' + %CHAR(J)
     C                             + ' ' + S + ' ' + %CHAR(V) + ' ' + C
     C                             + ' ' + %CHAR(D) + ' ' + %CHAR(N) + ' /'
     C                   EVAL      D = D - 100.5
     C                   EVAL      X = '00000' + %CHAR(K)
     C                   ENDDO
     C                   RETURN    OUT
     PMV               E
