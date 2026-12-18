      * NATIVE198: MOVE and MOVEL into locals of a procedure that runs
      * natively, of sources the native runtime used to leave to the old
      * runtime there: a number with decimals (negative too), digits in
      * a string, a string literal, a number into a string, a varying
      * string, with and without (P). Run by NativeRuntimeTest.
      * moveIntoLocalsOfNativeProcedures, which expects the same output
      * on both runtimes (values in the test) and no statement of the
      * main program left to the old runtime (the call of MV would be,
      * were MV not native).
      *
      * RPG notes: see NATIVE143 (procedures) and NATIVE194 (MOVE). MOVE:
      * the digits or characters of factor 2 written over the right end
      * of the result; MOVEL: over its left end; (P): the result cleared
      * first (blanks or zeros). VARYING: a string whose length changes.
     DG                S              7  2 INZ(-12.34)
     DR                S            200    VARYING
     DMV               PR           200    VARYING
     DpN                             10I 0 VALUE
     C                   EVAL      R = MV(2)
     C     R             DSPLY
     C                   SETON                                        LR
      * MV(n): n passes of MOVE and MOVEL into its locals; at each pass
      * D decreases by 100.5 and X gets the next digit, the moved values
      * are written to OUT, separated by blanks, each pass ending by /.
     PMV               B
     DMV               PI           200    VARYING
     DpN                             10I 0 VALUE
     DD                S              7  2 INZ(5.67)
     DI                S              5  0 INZ(98765)
     DJ                S              4  1 INZ(-1.5)
     DS                S             10    INZ('ABCDEFGHIJ')
     DC                S              8    INZ('12345678')
     DX                S              6    INZ('000009')
     DV                S              9  2 INZ(7777777.77)
     DY                S              6    VARYING INZ('abcd')
     DN                S              7  3 INZ(1111.111)
     DK                S             10I 0
     DOUT              S            200    VARYING
     C                   DO        pN            K
      * I: the right digits of D (a number with decimals)
     C                   MOVE      D             I
      * J: the right digits of G (of the program, negative): J negative
     C                   MOVE      G             J
      * S: the digits of D on its left
     C                   MOVEL     D             S
      * V cleared, then the digits of the string X on its right
     C                   MOVE(P)   X             V
      * C: the digits of J on its right (a number into a string)
     C                   MOVE      J             C
      * Y (varying): 'XY' on its left
     C                   MOVEL     'XY'          Y
      * D: the digits of the literal '42' on its right
     C                   MOVE      '42'          D
      * N: the digits of J on its left, J negative: N negative
     C                   MOVEL     J             N
     C                   EVAL      OUT = OUT + %CHAR(I) + ' ' + %CHAR(J)
     C                             + ' ' + S + ' ' + %CHAR(V) + ' ' + C
     C                             + ' ' + Y + ' ' + %CHAR(D) + ' '
     C                             + %CHAR(N) + ' /'
     C                   EVAL      D = D - 100.5
     C                   EVAL      X = '00000' + %CHAR(K)
     C                   ENDDO
     C                   RETURN    OUT
     PMV               E
