      * NATIVE495: SORTA and EVAL of a whole array that is a field of a
      * QUALIFIED data structure, written DS.FIELD. Run on both runtimes
      * by runtime/NativeRuntimeTest (wholeArraysOfQualifiedStructures).
      * RPG notes: fixed format, D = declarations (DS = data structure,
      * like a class with only fields, kept as one block of characters;
      * DIM = array; LIKEDS = same fields, storage of its own; OCCURS =
      * an array of structures with a current one, chosen by OCCUR;
      * OVERLAY = a field that is a part of another), C = code. SORTA
      * sorts an array, EVAL without an index assigns all its elements.
      * DSPLY = the output the test asserts on, SETON LR = end of
      * program. Each line shown starts with the tag of its case.
     D VS              S              4    VARYING
     D MSG             S             52    VARYING
     D QA              DS                  QUALIFIED INZ
     D  H                             3    INZ('HHH')
     D  I                            10I 0 DIM(3)
     D  P                             5P 2 DIM(3)
     D  C                             2    DIM(3)
     D  V                             4    DIM(3) VARYING
     D  T                             2    INZ('ZZ')
     D QB              DS                  LIKEDS(QA) INZ(*LIKEDS)
     D QO              DS                  QUALIFIED OCCURS(2) INZ
     D  N                             3S 0 DIM(3)
     D  T                             2    INZ('YY')
     D QG              DS                  QUALIFIED INZ
     D  H                             1    INZ('H')
     D  G                             5    DIM(3)
     D  K                             2    OVERLAY(G)
     D  N                             3S 0 OVERLAY(G:3)
     D  D                             3S 0 DIM(3) DESCEND
     D X               S             10I 0 DIM(3)
     D SH              S             10I 0 DIM(2)
     D LG              S             10I 0 DIM(5)
     D C2              S              2    DIM(3)
     C                   EXSR      SORTS
     C                   EXSR      ASSIGN
     C                   EXSR      ARITH
     C                   EXSR      STRINGS
     C                   EXSR      SLICES
     C                   SETON                                        LR
      * SORTA: only the structure named changes (QA and QB have the same
      * fields), only the current occurrence of QO
     C     SORTS         BEGSR
     C                   EVAL      QA.I(1) = 30
     C                   EVAL      QA.I(2) = -10
     C                   EVAL      QA.I(3) = 20
     C                   EVAL      QB = QA
     C                   SORTA     QB.I
     C                   EVAL      MSG = 'S1'
     C                   EXSR      SHOWI
     C     1             OCCUR     QO
     C                   EVAL      QO.N(1) = 7
     C                   EVAL      QO.N(2) = 5
     C                   EVAL      QO.N(3) = 6
     C     2             OCCUR     QO
     C                   EVAL      QO.N(1) = 3
     C                   EVAL      QO.N(2) = 1
     C                   EVAL      QO.N(3) = 2
     C                   SORTA     QO.N
     C                   EVAL      MSG = 'S2'
     C                   EXSR      SHOWO
      * A part of a group: the whole elements of the group move
     C                   EVAL      QG.G(1) = 'cc003'
     C                   EVAL      QG.G(2) = 'aa001'
     C                   EVAL      QG.G(3) = 'bb002'
     C                   SORTA     QG.K
     C                   EVAL      MSG = 'S3 ' + QG.H + ' ' + QG.G(1)
     C                             + ' ' + QG.G(2) + ' ' + QG.G(3)
     C     MSG           DSPLY
     C                   EVAL      QG.G(1) = 'aa003'
     C                   SORTA     QG.N
     C                   EVAL      MSG = 'S4 ' + QG.H + ' ' + QG.G(1)
     C                             + ' ' + QG.G(2) + ' ' + QG.G(3)
     C     MSG           DSPLY
      * DESCEND: from the largest
     C                   EVAL      QG.D(1) = 5
     C                   EVAL      QG.D(2) = 9
     C                   EVAL      QG.D(3) = 7
     C                   SORTA     QG.D
     C                   EVAL      MSG = 'S5 ' + %CHAR(QG.D(1)) + ' '
     C                             + %CHAR(QG.D(2)) + ' '
     C                             + %CHAR(QG.D(3))
     C     MSG           DSPLY
     C                   ENDSR
      * EVAL = with an array or one value on the right
     C     ASSIGN        BEGSR
      * From a field to a field, to an array, from an array
     C                   EVAL      QA.I = QB.I
     C                   EVAL      MSG = 'A1'
     C                   EXSR      SHOWI
     C                   EVAL      X = QA.I
     C                   EVAL      X(2) = 77
     C                   EVAL      QB.I = X
     C                   EVAL      MSG = 'A2'
     C                   EXSR      SHOWI
      * From an array with fewer elements: jariko puts zero in the last
      * one. From one with more: the first three
     C                   EVAL      SH(1) = 1
     C                   EVAL      SH(2) = 2
     C                   EVAL      QA.I = SH
     C                   EVAL      LG = 4
     C                   EVAL      LG(4) = 99
     C                   EVAL      QB.I = LG
     C                   EVAL      MSG = 'A3'
     C                   EXSR      SHOWI
      * One value in each element, *ZEROS, *HIVAL, *LOVAL
     C                   EVAL      QA.I = 5
     C                   EVAL      QB.I = *ZEROS
     C                   EVAL      MSG = 'A4'
     C                   EXSR      SHOWI
     C                   EVAL      QA.I = *HIVAL
     C                   EVAL      QB.I = *LOVAL
     C                   EVAL      MSG = 'A5'
     C                   EXSR      SHOWI
      * Of the current occurrence: the first keeps 7 5 6
     C                   EVAL      QO.N = 8
     C                   EVAL      MSG = 'A6'
     C                   EXSR      SHOWO
     C     1             OCCUR     QO
     C                   EVAL      X = QO.N
     C                   EVAL      QA.I = QO.N
     C                   EVAL      QB.I = X
     C                   EVAL      MSG = 'A7'
     C                   EXSR      SHOWI
     C                   EVAL      MSG = 'A8'
     C                   EXSR      SHOWO
      * A part of a group: the other parts keep their values
     C                   EVAL      QG.K = 'zz'
     C                   EVAL      QG.N = QO.N
     C                   EVAL      MSG = 'A9 ' + QG.H + ' ' + QG.G(1)
     C                             + ' ' + QG.G(2) + ' ' + QG.G(3)
     C     MSG           DSPLY
     C                   ENDSR
      * Arithmetic, element by element
     C     ARITH         BEGSR
     C                   EVAL      QA.P = 1.5
     C                   EVAL      QA.P(2) = -2.25
     C                   EVAL      QA.P += 1
     C                   EVAL      MSG = 'M1'
     C                   EXSR      SHOWP
     C                   EVAL      QA.P -= 0.5
     C                   EVAL      QA.P *= 3
     C                   EVAL      MSG = 'M2'
     C                   EXSR      SHOWP
     C                   EVAL      QA.P /= 7
     C                   EVAL      MSG = 'M3'
     C                   EXSR      SHOWP
      * The whole value a division: cut, then rounded by (H)
     C                   EVAL      QB.P = 2
     C                   EVAL      QA.P = QB.P / 3
     C                   EVAL      MSG = 'M4'
     C                   EXSR      SHOWP
     C                   EVAL(H)   QA.P = QB.P / 3
     C                   EVAL      MSG = 'M5'
     C                   EXSR      SHOWP
      * Two arrays: the field and an array, in both orders
     C                   EVAL      QA.I = 10
     C                   EVAL      QA.I += X
     C                   EVAL      QB.I = X - QA.I
     C                   EVAL      MSG = 'M6'
     C                   EXSR      SHOWI
     C                   EVAL      QB.I = QA.I * 2 + QB.I
     C                   EVAL      QA.I -= QB.I
     C                   EVAL      MSG = 'M7'
     C                   EXSR      SHOWI
     C                   EVAL      X *= QA.I
     C                   EVAL      QA.I = X
     C                   EVAL      MSG = 'M8'
     C                   EXSR      SHOWI
     C                   EVAL      QA.I += QB.I * 2
     C                   EVAL      QB.I *= QB.I / 10
     C                   EVAL      %SUBARR(QB.I:2:2) = QA.I * 3
     C                   EVAL      MSG = 'M9'
     C                   EXSR      SHOWI
     C                   ENDSR
      * Arrays of strings, fixed-length and varying
     C     STRINGS       BEGSR
     C                   EVAL      QA.C = 'abc'
     C                   EVAL      QA.C(2) = 'z'
     C                   EVAL      MSG = 'C1'
     C                   EXSR      SHOWC
     C                   SORTA     QA.C
     C                   EVAL      C2 = QA.C
     C                   EVAL      C2(1) = 'q'
     C                   EVAL      QA.C = C2
     C                   EVAL      MSG = 'C2'
     C                   EXSR      SHOWC
     C                   EVAL      QA.C = *BLANKS
     C                   EVAL      MSG = 'C3'
     C                   EXSR      SHOWC
     C                   EVAL      QA.C = *ALL'xyz'
     C                   EVAL      MSG = 'C4'
     C                   EXSR      SHOWC
     C                   EVAL      C2 = QA.C
     C                   EVAL      QA.C(1) = 'k'
     C                   EVAL      QA.C = QA.C + C2
     C                   EVAL      MSG = 'C5'
     C                   EXSR      SHOWC
     C                   EVAL      QA.V = 'ab'
     C                   EVAL      QA.V(3) = 'lmnop'
     C                   EVAL      QB.V = QA.V
     C                   EVAL      MSG = 'C6 ' + %CHAR(%LEN(QB.V(1))) + QB.V(1)
     C                             + ' ' + %CHAR(%LEN(QB.V(3))) + QB.V(3)
     C                             + ' ' + QB.T
     C     MSG           DSPLY
      * One varying string in every element keeps its length, 2
     C                   EVAL      VS = 'xy'
     C                   EVAL      QB.V = VS
     C                   EVAL      MSG = 'C7 ' + %CHAR(%LEN(QB.V(1))) + QB.V(1)
     C                             + ' ' + %CHAR(%LEN(QB.V(3))) + QB.V(3)
     C                             + ' ' + QB.T
     C     MSG           DSPLY
     C                   ENDSR
      * %SUBARR(array:start:number) = a part of an array
     C     SLICES        BEGSR
     C                   EVAL      QA.I(1) = 3
     C                   EVAL      QA.I(2) = 2
     C                   EVAL      QA.I(3) = 1
     C                   EVAL      QB.I = QA.I
     C                   SORTA     %SUBARR(QA.I:2:2)
     C                   EVAL      %SUBARR(QB.I:1:2) = 9
     C                   EVAL      MSG = 'P1'
     C                   EXSR      SHOWI
     C                   EVAL      %SUBARR(QA.I:2) = %SUBARR(QB.I:2)
     C                   EVAL      %SUBARR(QB.I:2:1) += 5
     C                   EVAL      MSG = 'P2'
     C                   EXSR      SHOWI
     C                   EVAL      QB.I = %SUBARR(QA.I:2:2)
     C                   EVAL      X = %SUBARR(QA.I:1:3) * 2
     C                   EVAL      %SUBARR(QA.I:1:2) += %SUBARR(X:1:2)
     C                   EVAL      MSG = 'P3'
     C                   EXSR      SHOWI
      * An array into a part of itself: the values read are those before
      * the EVAL, 1 1 2
     C                   EVAL      QA.I(1) = 1
     C                   EVAL      QA.I(2) = 2
     C                   EVAL      QA.I(3) = 3
     C                   EVAL      %SUBARR(QA.I:2) = QA.I
     C                   EVAL      MSG = 'P4'
     C                   EXSR      SHOWI
     C                   ENDSR
      * Shows the integers of QA and QB, and the fields around them
     C     SHOWI         BEGSR
     C                   EVAL      MSG = MSG + ' ' + QA.H + ' '
     C                             + %CHAR(QA.I(1)) + ' '
     C                             + %CHAR(QA.I(2)) + ' '
     C                             + %CHAR(QA.I(3)) + ' ' + QA.T
     C     MSG           DSPLY
     C                   EVAL      MSG = '   ' + QB.H + ' '
     C                             + %CHAR(QB.I(1)) + ' '
     C                             + %CHAR(QB.I(2)) + ' '
     C                             + %CHAR(QB.I(3)) + ' ' + QB.T
     C     MSG           DSPLY
     C                   ENDSR
      * Shows the decimals of QA
     C     SHOWP         BEGSR
     C                   EVAL      MSG = MSG + ' ' + %CHAR(QA.P(1)) + ' '
     C                             + %CHAR(QA.P(2)) + ' '
     C                             + %CHAR(QA.P(3)) + ' ' + QA.T
     C     MSG           DSPLY
     C                   ENDSR
      * Shows the strings of QA
     C     SHOWC         BEGSR
     C                   EVAL      MSG = MSG + ' [' + QA.C(1) + QA.C(2)
     C                             + QA.C(3) + '] ' + QA.T
     C     MSG           DSPLY
     C                   ENDSR
      * Shows the current occurrence of QO
     C     SHOWO         BEGSR
     C                   EVAL      MSG = MSG + ' ' + %CHAR(QO.N(1)) + ' '
     C                             + %CHAR(QO.N(2)) + ' '
     C                             + %CHAR(QO.N(3)) + ' ' + QO.T
     C     MSG           DSPLY
     C                   ENDSR
