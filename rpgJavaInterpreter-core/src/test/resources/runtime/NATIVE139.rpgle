      * NATIVE139: %LEN of an element of a string array, natively, as the
      * old runtime gives it. Run by NativeRuntimeTest.elementLengths,
      * which expects the same output on both runtimes (expected values in
      * the comments) and checks that no statement goes to the old
      * runtime.
      *
      * RPG notes: fixed format; D = declarations (S = standalone variable,
      * DS = data structure, whose fields follow it; 3 0 = number of 3
      * digits with 0 decimals, 5 = 5 characters; DIM(n) = array of n
      * elements; VARYING = string of varying length); C = code. %LEN(X) =
      * the length of X: for a fixed-length string its declared length,
      * for a varying one its current length. DO n K ... ENDDO = loop with
      * K from 1 to n, %CHAR = a number as text, DSPLY = displayed output
      * (what the test checks), SETON LR = end of program.
     DFIX              S              7    DIM(3)
     DVAR              S              5    DIM(4) VARYING
     DDS               DS
     DFLD                             4    DIM(2)
     DK                S              3  0
     DN                S              5  0
     DR                S             30    VARYING
      * VAR is 'ABCDE', 'A', '' (empty), 'AB'
     C                   EVAL      VAR(1) = 'ABCDE'
     C                   EVAL      VAR(2) = 'A'
     C                   EVAL      VAR(3) = ''
     C                   EVAL      VAR(4) = 'AB'
      * an element of a fixed-length array: its declared length, 7
     C                   EVAL      K = 2
     C                   EVAL      N = %LEN(FIX(K))
     C     N             DSPLY
      * an array field of a data structure: 4
     C                   EVAL      N = %LEN(FLD(1))
     C     N             DSPLY
      * each element of the varying array, in a loop: 5 1 0 2
     C                   EVAL      R = ''
     C                   DO        4             K
     C                   EVAL      R = R + %CHAR(%LEN(VAR(K))) + '-'
     C                   ENDDO
     C     R             DSPLY
      * in an expression, after the loop (K is 5): %LEN of VAR(1),
      * 'ABCDE', plus %LEN of VAR(2), lengthened to 'ABC': 5 + 3 = 8
     C                   EVAL      VAR(2) = 'ABC'
     C                   EVAL      N = %LEN(VAR(K - 4)) + %LEN(VAR(2))
     C     N             DSPLY
     C                   SETON                                        LR
