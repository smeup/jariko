      * NATIVE442: elements of array fields of a data structure with
      * occurrences read into strings: %LEN of a varying element, the
      * element joined, %CHAR of packed, zoned and integer elements, each
      * of the current occurrence. Run by
      * NativeRuntimeTest.elementsOfArrayFieldsOfOccurrencesReadIntoStrings,
      * which expects the same output on both runtimes and only the EVAL
      * into the whole array OCA left to the old one.
      *
      * RPG notes: fixed format; D = declarations (DS = data structure,
      * OCCURS(n) = n copies of its fields, INZ = initial values: blanks
      * and zeros, or the value given; its fields below it: length, P =
      * packed, S = zoned, I = integer, decimals; DIM(n) = an array of n
      * elements, A(I) its element I; S = standalone variable); C = code.
      * n OCCUR DS selects the copy n; Z-ADD n A puts n in every element
      * of A; EVAL = assignment; %CHAR = a value as text; %LEN = the
      * length of a value; + joins strings; DSPLY = the output the test
      * asserts on; SETON LR = end of program.
     DDSO              DS                  INZ OCCURS(2)
     D OA                             5    VARYING DIM(2) INZ('ab')
     D OCA                            2    DIM(2) INZ('xy')
     D OPA                            3P 0 DIM(2)
     D OSA                            3S 0 DIM(2)
     D OIA                           10I 0 DIM(2)
     DR                S             60    VARYING
     DI                S              2  0
     C                   EVAL      I = 2
      * The first copy gets 7, 8 and 3, the second 70, 80 and 30
     C     1             OCCUR     DSO
     C                   Z-ADD     7             OPA
     C                   Z-ADD     8             OSA
     C                   Z-ADD     3             OIA
     C     2             OCCUR     DSO
     C                   Z-ADD     70            OPA
     C                   Z-ADD     80            OSA
     C                   Z-ADD     30            OIA
      * Every element of OCA of the second copy gets zw (an EVAL left to
      * the old runtime)
     C                   EVAL      OCA = 'zw'
      * Of the first copy: 2[ab]xy 7,8,3
     C     1             OCCUR     DSO
     C                   EVAL      R = %CHAR(%LEN(OA(1))) + '[' + OA(1) + ']'
     C                             + OCA(I) + ' ' + %CHAR(OPA(1)) + ','
     C                             + %CHAR(OSA(I)) + ',' + %CHAR(OIA(2))
     C     R             DSPLY
      * Of the second copy: 2[ab]zw 70,80,30
     C     2             OCCUR     DSO
     C                   EVAL      R = %CHAR(%LEN(OA(1))) + '[' + OA(1) + ']'
     C                             + OCA(I) + ' ' + %CHAR(OPA(1)) + ','
     C                             + %CHAR(OSA(I)) + ',' + %CHAR(OIA(2))
     C     R             DSPLY
     C                   SETON                                        LR
