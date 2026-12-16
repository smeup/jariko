      * NATIVE112: MOVEA on the native runtime. MOVEA copies a value into an
      * array (or an array into a string) across element boundaries, as one
      * run of characters (or of numbers). Run by NativeRuntimeTest.movea,
      * which expects the same output on both runtimes (see the expected
      * values below) and checks that no statement goes to the old runtime.
      *
      * RPG notes: fixed format; D = declarations (S = standalone variable,
      * DIM(n) = array of n elements, 5 = 5 characters, 3 0 = number of 3
      * digits with 0 decimals, VARYING = variable-length string); C = code.
      * MOVEA a b copies a into b from its first element, or from element i
      * with b(i); MOVEA(P) pads with blanks what the value does not cover;
      * without (P) the rest of b is kept. *IN(31) = the indicators from 31
      * on. EVAL = assignment; %CHAR = number as text; %TRIM = without the
      * blanks around; DO n ... ENDDO = loop of n passes; DSPLY = the output
      * the test asserts on; SETON LR = end of program.
     DSTR              S              5    INZ('ABCDE')
     DARR              S              1    DIM(5)
     DOUT              S              5
     DV                S              8    VARYING
     DI                S              3  0
     DNA               S              3  0 DIM(3)
     DNB               S              3  0 DIM(3)
     DR                S             50    VARYING
      * 1. A string changed by a native EVAL, moved into the array.
      * Expected: VXZ (elements 1, 3 and 5).
     C                   EVAL      STR = 'VWXYZ'
     C                   MOVEA     STR           ARR
     C                   EVAL      R = ARR(1) + ARR(3) + ARR(5)
     C     R             DSPLY
      * 2. The array, with element 2 changed, moved into a string, which a
      * native EVAL then reads. Expected: VQXYZ!
     C                   EVAL      ARR(2) = 'Q'
     C                   MOVEA     ARR           OUT
     C                   EVAL      R = %TRIM(OUT) + '!'
     C     R             DSPLY
      * 3. From element I = 3: MN into elements 3 and 4. Expected: VQMNZ.
     C                   EVAL      I = 3
     C                   MOVEA     'MN'          ARR(I)
     C                   MOVEA     ARR           OUT
     C     OUT           DSPLY
      * 4. MOVEA(P) from element 3: AB, then a blank in element 5.
      * Expected: VQAB |
     C                   MOVEA(P)  'AB'          ARR(I)
     C                   MOVEA     ARR           OUT
     C                   EVAL      R = OUT + '|'
     C     R             DSPLY
      * 5. In a loop: element I gets the digit of I, for I = 1 to 3.
      * Expected: 123B |
     C                   EVAL      I = 0
     C                   DO        3
     C                   EVAL      I = I + 1
     C                   EVAL      V = %CHAR(I)
     C                   MOVEA     V             ARR(I)
     C                   ENDDO
     C                   MOVEA     ARR           OUT
     C                   EVAL      R = OUT + '|'
     C     R             DSPLY
      * 6. Numbers: NA (7, 8, 9) moved into NB, then I (3) into its first
      * element. Expected: 389
     C                   EVAL      NA(1) = 7
     C                   EVAL      NA(2) = 8
     C                   EVAL      NA(3) = 9
     C                   MOVEA     NA            NB
     C                   MOVEA     I             NB
     C                   EVAL      R = %CHAR(NB(1)) + %CHAR(NB(2))
     C                   EVAL      R = R + %CHAR(NB(3))
     C     R             DSPLY
      * 7. Indicators 31, 32 and 33 set from '101'. IBM i sets 31 and 33
      * on, 32 off; jariko gives every indicator from 31 on the whole value
      * '101', so all are off (issue #919), on both runtimes. Expected: []
     C                   MOVEA     '101'         *IN(31)
     C                   EVAL      R = '['
     C   31              EVAL      R = R + '31 '
     C   32              EVAL      R = R + '32 '
     C   33              EVAL      R = R + '33'
     C                   EVAL      R = R + ']'
     C     R             DSPLY
     C                   SETON                                        LR
