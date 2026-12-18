      * %LOOKUP and %LOOKUPxx, natively: the searched value, start and
      * length are computed natively, the search is the old runtime's
      * own. %LOOKUPLT, LE, GE and GT give the element closest to the
      * value (less than, less or equal, greater or equal, greater) in an
      * array in order (ASCEND or DESCEND), 0 when there is none; %LOOKUP
      * gives the first equal element. %LOOKUP of an ASCEND array is left
      * out (the old runtime missed elements there before issue #894 was
      * fixed). Run by
      * NativeRuntimeTest, with the native runtime off and on: the output
      * must be the same. RPG notes: fixed format, D = declarations (A:
      * array of 5 numbers in ascending order; D: in descending order; N:
      * 4 numbers with decimals; S: 3 strings of 4 characters; DIM =
      * number of elements; K, V: numbers; R: varying string), C = code.
      * %LOOKUPxx(value:array:start:count) = index of the element found,
      * searching count elements from start; %CHAR = a value as text; +
      * of strings joins them; EVAL = assignment; DO = counted loop; DSPLY
      * = displayed output (what the test checks); SETON LR = end of
      * program.
     DA                S              3  0 DIM(5) ASCEND
     DD                S              3  0 DIM(5) DESCEND
     DN                S              5  2 DIM(4)
     DS                S              4    DIM(3)
     DK                S              3  0
     DV                S              5  2
     DR                S             80    VARYING
      * The arrays: A = 10 20 30 40 50, D = 50 40 30 20 10
     C     1             DO        5             K
     C                   EVAL      A(K) = K * 10
     C                   EVAL      D(K) = 60 - K * 10
     C                   ENDDO
     C                   EVAL      N(2) = 1.5
     C                   EVAL      N(3) = 2.25
     C                   EVAL      S(2) = 'ab'
     C                   EVAL      S(3) = 'cd'
      * Twice: V = 15 then 29
     C     1             DO        2             K
     C                   EVAL      V = 10 + K * K * 5 - K + 1
     C                   EVAL      R = %CHAR(%LOOKUPLT(V:A)) + ' ' +
     C                             %CHAR(%LOOKUPLE(V:A)) + ' ' +
     C                             %CHAR(%LOOKUPGE(V:A)) + ' ' +
     C                             %CHAR(%LOOKUPGT(V:A)) + ' / ' +
     C                             %CHAR(%LOOKUPLT(V:D)) + ' ' +
     C                             %CHAR(%LOOKUPLE(V:D)) + ' ' +
     C                             %CHAR(%LOOKUPGE(V:D)) + ' ' +
     C                             %CHAR(%LOOKUPGT(V:D))
     C     R             DSPLY
     C                   EVAL      R = %CHAR(%LOOKUPGT(V + 100:A)) + ' ' +
     C                             %CHAR(%LOOKUPLT(V:A:K + 1)) + ' ' +
     C                             %CHAR(%LOOKUPGE(V:D:1:K)) + ' ' +
     C                             %CHAR(%LOOKUP(V * 2:D)) + ' ' +
     C                             %CHAR(%LOOKUP(1.5 * K:N)) + ' ' +
     C                             %CHAR(%LOOKUP(0:N:K + 1)) + ' ' +
     C                             %CHAR(%LOOKUP(S(K + 1):S))
     C     R             DSPLY
     C                   ENDDO
     C                   SETON                                        LR
