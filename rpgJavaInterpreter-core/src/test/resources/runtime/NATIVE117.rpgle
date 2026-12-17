      * NATIVE117: %SUBARR and EVAL of whole arrays on the native runtime.
      * %SUBARR(A:s:n) is the slice of array A of n elements from element s
      * (to the last element without n): read, assigned, sorted. Run by
      * NativeRuntimeTest.subarr, which expects the same output on both
      * runtimes (see the expected values below) and checks that no
      * statement goes to the old runtime.
      *
      * RPG notes: fixed format; D = declarations (S = standalone variable,
      * DS = data structure, the lines under it its fields; DIM(n) = array
      * of n elements; 2 = 2 characters; 3 0 = number of 3 digits with 0
      * decimals; VARYING = variable-length string); C = code. EVAL =
      * assignment: an array on the left takes, from an array, its elements
      * one by one (the others are kept), from a single value, that value in
      * every element. SORTA = sort an array ascending. *ZEROS, *BLANKS =
      * zeros, blanks. %CHAR = number as text. EXSR X = call subroutine X
      * (BEGSR ... ENDSR); DO n I ... ENDDO = loop with I from 1 to n;
      * DSPLY = the output the test asserts on; SETON LR = end of program.
     DNA               S              3  0 DIM(5)
     DNB               S              3  0 DIM(8)
     DNC               S              3  0 DIM(3)
     DSA               S              2    DIM(5)
     DDS1              DS
     D DSA                            2    DIM(4)
     DI                S              3  0
     DN                S              3  0
     DK                S              3  0
     DR                S             60    VARYING
      * 1. Every element of NB set to one value, then elements 2 to 4 of NA
      * into NB, whose other elements are kept. Expected: 5,16,13,7,7,7,7,7,
     C                   EVAL      NA(1) = 9
     C                   EVAL      NA(2) = 5
     C                   EVAL      NA(3) = 16
     C                   EVAL      NA(4) = 13
     C                   EVAL      NA(5) = 3
     C                   EVAL      NB = 7
     C                   EVAL      NB = %SUBARR(NA:2:3)
     C                   EXSR      SHOWNB
      * 2. NA from element 2 to its end (4 elements) into NC, of 3.
      * Expected: 5 16 13
     C                   EVAL      NC = %SUBARR(NA:2)
     C                   EVAL      R = %CHAR(NC(1)) + ' ' + %CHAR(NC(2)) + ' ' +
     C                             %CHAR(NC(3))
     C     R             DSPLY
      * 3. A slice into a slice: NA(3..5) into NB(2..4).
      * Expected: 5,16,13,3,7,7,7,7, (NA is 9 5 16 13 3)
     C                   EVAL      %SUBARR(NB:2:3) = %SUBARR(NA:3:3)
     C                   EXSR      SHOWNB
      * 4. Start and number of elements from variables, a computed value
      * in each element of the slice. Expected: 5,16,13,3,7,60,60,7,
     C                   EVAL      I = 6
     C                   EVAL      N = 2
     C                   EVAL      %SUBARR(NB:I:N) = I * 10
     C                   EXSR      SHOWNB
      * 5. *ZEROS from element 7 to the end. Expected: 5,16,13,3,7,60,0,0,
     C                   EVAL      %SUBARR(NB:7) = *ZEROS
     C                   EXSR      SHOWNB
      * 6. The first 5 elements sorted, the others left where they are.
      * Expected: 3,5,7,13,16,60,0,0,
     C                   SORTA     %SUBARR(NB:1:5)
     C                   EXSR      SHOWNB
      * 7. A whole array into a shorter one: its first 5 elements.
      * Expected: 3,5,7,13,16,
     C                   EVAL      NA = NB
     C                   EVAL      R = ''
     C                   DO        5             I
     C                   EVAL      R = R + %CHAR(NA(I)) + ','
     C                   ENDDO
     C     R             DSPLY
      * 8. Strings: AB in every element, then elements 2 and 3 blanked.
      * Expected: AB|  |  |AB|AB|
     C                   EVAL      SA = 'AB'
     C                   EVAL      %SUBARR(SA:2:2) = *BLANKS
     C                   EXSR      SHOWSA
      * 9. X from element 4 to the end. Expected: AB|  |  |X |X |
     C                   EVAL      %SUBARR(SA:4) = 'X'
     C                   EXSR      SHOWSA
      * 10. Element 2 changed, then the first 3 elements sorted.
      * Expected:   |AB|QQ|X |X |
     C                   EVAL      SA(2) = 'QQ'
     C                   SORTA     %SUBARR(SA:1:3)
     C                   EXSR      SHOWSA
      * 11. In a loop, element K set to K as text through %SUBARR(SA:K:1).
      * Expected: 1 |2 |3 |X |X |
     C                   DO        3             K
     C                   EVAL      %SUBARR(SA:K:1) = %CHAR(K)
     C                   ENDDO
     C                   EXSR      SHOWSA
      * 12. An array field of a data structure: elements 2 and 3 of DSA,
      * which lie in DS1, then its 4 elements and ]. Expected: [  KZKZ]
      * (+ drops the trailing blanks of the VARYING R on its left, as both
      * runtimes do today: issue #896)
     C                   EVAL      %SUBARR(DSA:2:2) = 'KZ'
     C                   EVAL      R = '[' + DSA(1) + DSA(2) + DSA(3) + DSA(4)
     C                   EVAL      R = R + ']'
     C     R             DSPLY
     C                   SETON                                        LR
      * SHOWNB: displays the elements of NB, each followed by a comma.
     C     SHOWNB        BEGSR
     C                   EVAL      R = ''
     C                   DO        8             I
     C                   EVAL      R = R + %CHAR(NB(I)) + ','
     C                   ENDDO
     C     R             DSPLY
     C                   ENDSR
      * SHOWSA: displays the elements of SA, each followed by |.
     C     SHOWSA        BEGSR
     C                   EVAL      R = ''
     C                   DO        5             I
     C                   EVAL      R = R + SA(I) + '|'
     C                   ENDDO
     C     R             DSPLY
     C                   ENDSR
