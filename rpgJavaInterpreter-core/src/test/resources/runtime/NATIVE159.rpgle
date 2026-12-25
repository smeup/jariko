      * NATIVE159: EVAL with += of whole arrays on the native runtime: an
      * array, %SUBARR of one or an array field of a data structure, with
      * an array or %SUBARR of one added, element by element, in loops.
      * Run by NativeRuntimeTest.arrayPlusAssign, which expects the same
      * output on both runtimes (see the expected values below) and checks
      * that no statement goes to the old runtime.
      *
      * RPG notes: see NATIVE117 (DIM(n) = array of n elements, DS = data
      * structure, %SUBARR(A:s:n) = the n elements of A from element s, to
      * the last without n; VARYING = variable-length string). EVAL A +=
      * B = each element of A plus the element of B at its position (the
      * elements of A beyond the end of B are kept); for strings the
      * element of B is appended (a fixed-length element of A is full, so
      * what is appended is cut away). EXSR X = call subroutine X
      * (BEGSR ... ENDSR); DO n I ... ENDDO = loop with I from 1 to n;
      * %CHAR = number as text; DSPLY = the output the test asserts on;
      * SETON LR = end of program.
     DNA               S              5  0 DIM(5)
     DNB               S              3  0 DIM(3)
     DVA               S             10    DIM(3) VARYING
     DVB               S              2    DIM(3)
     DFA               S              3    DIM(2)
     DDS1              DS
     D QTY                            5  2 DIM(3)
     DI                S              3  0
     DR                S             60    VARYING
     C                   DO        5             I
     C                   EVAL      NA(I) = I
     C                   ENDDO
     C                   DO        3             I
     C                   EVAL      NB(I) = I * 10
     C                   EVAL      QTY(I) = 0.25
     C                   ENDDO
      * 1. Three times NA += NB, which has only 3 elements: NA(4) and
      * NA(5) are kept. Expected: 31,62,93,4,5
     C                   DO        3             I
     C                   EVAL      NA += NB
     C                   ENDDO
     C                   EXSR      SHOWNA
      * 2. Elements 4 and 5 of NA plus the first 2 of NB.
      * Expected: 31,62,93,14,25
     C                   EVAL      %SUBARR(NA:4:2) += NB
     C                   EXSR      SHOWNA
      * 3. NA plus the elements of NB from the 2nd: NA(1) + 20, NA(2) +
      * 30. Expected: 51,92,93,14,25
     C                   EVAL      NA += %SUBARR(NB:2)
     C                   EXSR      SHOWNA
      * 4. Strings: each element of VB appended twice to VA (varying);
      * the fixed-length FA is already full and stays as it is.
      * Expected: [Ax x ][By y ][Cz z ] [ab ][cd ]
     C                   EVAL      VA(1) = 'A'
     C                   EVAL      VA(2) = 'B'
     C                   EVAL      VA(3) = 'C'
     C                   EVAL      VB(1) = 'x'
     C                   EVAL      VB(2) = 'y'
     C                   EVAL      VB(3) = 'z'
     C                   EVAL      FA(1) = 'ab'
     C                   EVAL      FA(2) = 'cd'
     C                   DO        2             I
     C                   EVAL      VA += VB
     C                   EVAL      FA += VB
     C                   ENDDO
     C                   EVAL      R = '[' + VA(1) + '][' + VA(2) + '][' +
     C                             VA(3) + '] [' + FA(1) + '][' + FA(2) + ']'
     C     R             DSPLY
      * 5. The array field QTY of DS1 plus NB, twice, keeping its 2
      * decimals. Expected: 20.25,40.25,60.25
     C                   DO        2             I
     C                   EVAL      QTY += NB
     C                   ENDDO
     C                   EVAL      R = %CHAR(QTY(1)) + ',' + %CHAR(QTY(2)) +
     C                             ',' + %CHAR(QTY(3))
     C     R             DSPLY
     C                   SETON                                        LR
      * SHOWNA: the elements of NA, separated by commas
     C     SHOWNA        BEGSR
     C                   EVAL      R = %CHAR(NA(1))
     C                   DO        4             I
     C                   EVAL      R = R + ',' + %CHAR(NA(I + 1))
     C                   ENDDO
     C     R             DSPLY
     C                   ENDSR
