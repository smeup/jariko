      * Checks MOVEA of a figurative constant (*ZEROS, *HIVAL, *ALL'x'..)
      * into arrays of the other element types, and with an index past the
      * end. Run by Ibmi962Test; the expected lines are the IBM i output.
      * RPG notes: D lines declare fields and arrays (DIM = number of
      * elements; A = text, S = zoned number, I = integer, U = unsigned,
      * B = binary). Subfields after a DS line share the bytes of the data
      * structure. MOVEA moves a value into an array starting at the element
      * named in the last column. *ALL'xy' repeats xy to fill the space.
      * EVAL assigns, DSPLY prints; each printed line starts with its case.
     D DS1             DS
     D  SA                            2A   DIM(4)
     D DS2             DS
     D  NUM                           3S 0 DIM(4)
     D RAW2            S             12
     D I5              S              5I 0 DIM(3)
     D U5              S              5U 0 DIM(3)
     D B9              S              9B 0 DIM(3)
     D AR              S              2    DIM(4) INZ('ab')
     D I               S              2  0 INZ(5)
     D R               S             60    VARYING
      * T: text array inside a data structure
     C                   EVAL      DS1 = 'abababab'
     C                   MOVEA     *ALL'x'       SA(3)
     C                   EVAL      R = 'T1 [' + DS1 + ']'
     C     R             DSPLY
     C                   EVAL      DS1 = 'abababab'
     C                   MOVEA     *ALL'xyz'     SA
     C                   EVAL      R = 'T2 [' + DS1 + ']'
     C     R             DSPLY
     C                   EVAL      DS1 = 'abababab'
     C                   MOVEA     *ZEROS        SA(3)
     C                   EVAL      R = 'T3 [' + DS1 + ']'
     C     R             DSPLY
     C                   EVAL      DS1 = 'abababab'
     C                   MOVEA     *BLANKS       SA(2)
     C                   EVAL      R = 'T4 [' + DS1 + ']'
     C     R             DSPLY
      * G: elements before the start keep their bytes, even not numbers
     C                   EVAL      DS2 = 'ABCDEFGHIJKL'
     C                   MOVEA     *ZEROS        NUM(3)
     C                   EVAL      R = 'G1 [' + DS2 + ']'
     C     R             DSPLY
     C                   EVAL      DS2 = 'ABCDEFGHIJKL'
     C                   MOVEA     *HIVAL        NUM(3)
     C                   EVAL      R = 'G2 [' + DS2 + ']'
     C     R             DSPLY
     C                   EVAL      DS2 = 'ABCDEFGHIJKL'
     C                   MOVEA     *ZEROS        NUM
     C                   EVAL      R = 'G3 [' + DS2 + ']'
     C     R             DSPLY
     C                   EVAL      DS2 = 'ABCDEFGHIJKL'
     C                   MOVEA     *HIVAL        NUM
     C                   EVAL      R = 'G4 [' + DS2 + ']'
     C     R             DSPLY
      * G5: the same on a blank data structure
     C                   CLEAR                   DS2
     C                   EVAL      DS2 = *BLANKS
     C                   MOVEA     *ZEROS        NUM(3)
     C                   EVAL      R = 'G5 [' + DS2 + ']'
     C     R             DSPLY
      * I, U, B: integer, unsigned and binary arrays
     C                   EVAL      I5 = 7
     C                   MOVEA     *ZEROS        I5(2)
     C                   EVAL      R = 'I1 ' + %CHAR(I5(1)) + ' '
     C                             + %CHAR(I5(2)) + ' ' + %CHAR(I5(3))
     C     R             DSPLY
     C                   EVAL      I5 = 7
     C                   MOVEA     *HIVAL        I5(2)
     C                   EVAL      R = 'I2 ' + %CHAR(I5(1)) + ' '
     C                             + %CHAR(I5(2)) + ' ' + %CHAR(I5(3))
     C     R             DSPLY
     C                   EVAL      I5 = 7
     C                   MOVEA     *LOVAL        I5(2)
     C                   EVAL      R = 'I3 ' + %CHAR(I5(1)) + ' '
     C                             + %CHAR(I5(2)) + ' ' + %CHAR(I5(3))
     C     R             DSPLY
     C                   EVAL      U5 = 7
     C                   MOVEA     *ZEROS        U5(2)
     C                   EVAL      R = 'U1 ' + %CHAR(U5(1)) + ' '
     C                             + %CHAR(U5(2)) + ' ' + %CHAR(U5(3))
     C     R             DSPLY
     C                   EVAL      U5 = 7
     C                   MOVEA     *HIVAL        U5(2)
     C                   EVAL      R = 'U2 ' + %CHAR(U5(1)) + ' '
     C                             + %CHAR(U5(2)) + ' ' + %CHAR(U5(3))
     C     R             DSPLY
     C                   EVAL      U5 = 7
     C                   MOVEA     *LOVAL        U5(2)
     C                   EVAL      R = 'U3 ' + %CHAR(U5(1)) + ' '
     C                             + %CHAR(U5(2)) + ' ' + %CHAR(U5(3))
     C     R             DSPLY
     C                   EVAL      B9 = 7
     C                   MOVEA     *ZEROS        B9(2)
     C                   EVAL      R = 'B1 ' + %CHAR(B9(1)) + ' '
     C                             + %CHAR(B9(2)) + ' ' + %CHAR(B9(3))
     C     R             DSPLY
     C                   EVAL      B9 = 7
     C                   MOVEA     *HIVAL        B9(2)
     C                   EVAL      R = 'B2 ' + %CHAR(B9(1)) + ' '
     C                             + %CHAR(B9(2)) + ' ' + %CHAR(B9(3))
     C     R             DSPLY
     C                   EVAL      B9 = 7
     C                   MOVEA     *LOVAL        B9(2)
     C                   EVAL      R = 'B3 ' + %CHAR(B9(1)) + ' '
     C                             + %CHAR(B9(2)) + ' ' + %CHAR(B9(3))
     C     R             DSPLY
      * X: index 5 of 4 raises error 00121 and changes nothing
     C                   MONITOR
     C                   MOVEA     *BLANKS       AR(I)
     C                   EVAL      R = 'X1 no error'
     C                   ON-ERROR  00121
     C                   EVAL      R = 'X1 error 121'
     C                   ENDMON
     C     R             DSPLY
     C                   EVAL      R = 'X2 [' + AR(1) + AR(4) + ']'
     C     R             DSPLY
     C                   SETON                                        LR
