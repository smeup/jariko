      * NATIVE455: whole data structures copied from and into one with
      * occurrences, a data structure into an element of an array of
      * data structures, and %LOOKUPGT in an array field named by
      * DS.FIELD. Run by NativeRuntimeTest.occurrenceCopies, which
      * expects the same output on both runtimes and no statement left
      * to the old one.
      *
      * RPG notes: fixed format; D = declarations (DS = data structure,
      * its fields on the lines that follow; OCCURS(3) = 3 copies of it,
      * "n OCCUR DS" makes copy n the current one; QUALIFIED = its fields
      * named DS.FIELD; DIM(n) = array of n elements, of structures for
      * a DS; ASCEND = an array in ascending order; S = standalone
      * variable; a length alone = a string; 5 2 = a number of 5
      * digits, 2 of them decimal; INZ = the initial value); C = code.
      * EVAL = assignment (of a whole structure: a copy of its
      * characters, cut or completed with blanks); %LOOKUPGT(V:A) = the
      * index of the first element of A greater than V; %CHAR = a value
      * as text; DSPLY = the output the test asserts on; SETON LR = end
      * of program.
     DOCS              DS                  OCCURS(3)
     D OA                             3
     DPLN              DS
     D PA                             3
     DA                DS
     D AF                             3    INZ('aaa')
     DB                DS
     D BF                             3    INZ('bbb')
     DARR              DS                  QUALIFIED DIM(2)
     D RF                             3
     DDSQ              DS                  QUALIFIED
     D QQ                             5  2 DIM(4) ASCEND
     DX                S              3
     DR                S             40    VARYING
      * The current occurrence (2) copied into PLN, then PLN into
      * occurrence 2; occurrence 1 does not change.
      * Expected: [o2 |o2 |o1 ]
     C     1             OCCUR     OCS
     C                   EVAL      OA = 'o1 '
     C     2             OCCUR     OCS
     C                   EVAL      OA = 'o2 '
     C                   EVAL      PLN = OCS
     C                   EVAL      OA = 'n2 '
     C                   EVAL      R = '[' + PA
     C                   EVAL      OCS = PLN
     C                   EVAL      R = R + '|' + OA
     C     1             OCCUR     OCS
     C                   EVAL      R = R + '|' + OA + ']'
     C     R             DSPLY
      * A into ARR(1), then B into A: ARR(1) keeps what it got.
      * Expected: [aaa|bbb]
     C                   EVAL      ARR(1) = A
     C                   EVAL      A = B
     C                   MOVEL     ARR(1)        X
     C                   EVAL      R = '[' + X + '|' + AF + ']'
     C     R             DSPLY
      * QQ is 1, 2, 3, 4: the first element greater than 2 is the 3rd.
      * Expected: 3
     C                   EVAL      DSQ.QQ(1) = 1
     C                   EVAL      DSQ.QQ(2) = 2
     C                   EVAL      DSQ.QQ(3) = 3
     C                   EVAL      DSQ.QQ(4) = 4
     C                   EVAL      R = %CHAR(%LOOKUPGT(2:DSQ.QQ))
     C     R             DSPLY
     C                   SETON                                        LR
