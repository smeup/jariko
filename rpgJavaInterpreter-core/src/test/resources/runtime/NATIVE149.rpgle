      * NATIVE149: arrays that are fields of a data structure of the
      * program, used in a procedure that runs natively, in a loop:
      * elements assigned, %LOOKUP, LOOKUP and CLEAR. Run by
      * NativeRuntimeTest.dataStructureArraysInProcedures, which expects
      * the same output on both runtimes (values in the comments) and no
      * statement left to the old runtime. The procedure does not read
      * an element as ARR(I) in an expression: the old runtime takes it
      * for a call of a procedure ARR there (and fails); the main
      * program reads them instead.
      *
      * RPG notes: see NATIVE145 (DS = data structure: its fields follow
      * it and share its bytes; DIM(n) = array of n elements; 3 = 3
      * characters, 5 2 = zoned number of 5 digits with 2 decimals; V
      * LOOKUP ARR(I) searches V in ARR from element I and sets I to the
      * element found, 22 = the indicator set when found) and NATIVE143
      * (PR/PI = prototype/interface of a procedure, P ... B and P ... E
      * = its start and end, its D lines are its local data, VALUE =
      * parameter passed by value, RETURN = its value). %LOOKUP(V:ARR) =
      * the index of V in ARR (0 when not there); CLEAR ARR = every
      * element of ARR gets zero (blanks for strings); %SUBST(S:P:N) = N
      * characters of S from P; DO n K ... ENDDO = loop with K from 1 to
      * n; %CHAR = number as text; DSPLY = the output the test asserts
      * on; SETON LR = end of program.
     DADS              DS
     DTXT                             2
     DNAM                             3    DIM(4)
     DQTY                             5  2 DIM(4)
     DEND                             2
     DJ                S              3  0
     DR                S             80    VARYING
     DFIND             PR            80    VARYING
     DpN                             10I 0 VALUE
      * TXT and END, around the arrays, are never changed
     C                   EVAL      TXT = '<<'
     C                   EVAL      END = '>>'
      * Twice, as the procedure clears the arrays. Expected each time:
      * 4/4/1;3/3/2;2/2/3;1/1/4;C111, then <<   |.00>>
     C                   DO        2             J
     C                   EVAL      NAM(1) = 'AA'
     C                   EVAL      NAM(2) = 'BB'
     C                   EVAL      NAM(3) = 'CC'
     C                   EVAL      NAM(4) = 'DD'
     C                   EVAL      R = FIND(4)
     C     R             DSPLY
     C                   EVAL      R = TXT + NAM(2) + '|' + %CHAR(QTY(2))
     C                             + END
     C     R             DSPLY
     C                   ENDDO
     C                   SETON                                        LR
      * FIND(n): for K from 1 to n, the index of KEY = DD, CC, BB, AA in
      * NAM by %LOOKUP and by LOOKUP, then QTY(K) = K + 0.25 and the
      * index of that value in QTY by %LOOKUP. At the end, CLEAR of QTY
      * and NAM, then the index of blanks in NAM and of 0 in QTY: C11, and a
      * LOOKUP from the index 0.
     PFIND             B
     DFIND             PI            80    VARYING
     DpN                             10I 0 VALUE
     DK                S             10I 0
     DP                S              3  0
     DP2               S              3  0
     DI                S              3  0
     DQ                S              5  2
     DKEY              S              3
     DOUT              S             80    VARYING
     C                   DO        pN            K
     C                   EVAL      KEY = %SUBST('DDCCBBAA':K * 2 - 1:2)
     C                   EVAL      P = %LOOKUP(KEY:NAM)
     C                   EVAL      I = 1
     C     KEY           LOOKUP    NAM(I)                                 22
     C                   EVAL      QTY(K) = K + 0.25
     C                   EVAL      Q = K + 0.25
     C                   EVAL      P2 = %LOOKUP(Q:QTY)
     C                   EVAL      OUT = OUT + %CHAR(P) + '/' + %CHAR(I)
     C                             + '/' + %CHAR(P2) + ';'
     C                   ENDDO
     C                   CLEAR                   QTY
     C                   CLEAR                   NAM
     C                   EVAL      KEY = ' '
     C                   EVAL      P = %LOOKUP(KEY:NAM)
     C                   EVAL      Q = 0
     C                   EVAL      P2 = %LOOKUP(Q:QTY)
     C                   EVAL      OUT = OUT + 'C' + %CHAR(P) + %CHAR(P2)
      * LOOKUP with LO (21: an element smaller, searched backwards) from
      * the index 0: the old runtime searches nothing (no error, which
      * IBM i would give) and sets I to 1: C111
     C                   EVAL      I = 0
     C     KEY           LOOKUP    NAM(I)                               21
     C                   EVAL      OUT = OUT + %CHAR(I)
     C                   RETURN    OUT
     PFIND             E
