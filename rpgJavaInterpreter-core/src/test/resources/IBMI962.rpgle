      * jariko #962: MOVEA of a figurative constant into an array element
      * Checks MOVEA of a figurative constant into an array element: the
      * array is filled from that element on. Run by Ibmi962Test; the
      * expected lines are the output of this program on IBM i.
      * RPG notes: D lines declare fields and arrays (DIM = number of
      * elements; A = text, S = zoned number, I = integer, U = unsigned,
      * B = binary). Subfields after a DS line share the bytes of the data
      * structure. MOVEA moves a value into an array starting at the element
      * named in the last column. *ALL'xy' repeats xy to fill the space.
      * EVAL assigns, DSPLY prints; each printed line starts with its case.
      * *ALL'9' into a numeric array does not compile (RNF7108): removed
      * MOVEA on a varying array (RNF7561) or on an array overlaying
      * another one with gaps (RNF7552) does not compile: removed
     D AR              S              2    DIM(4)
     D NZ              S              3S 0 DIM(4)
     D NP              S              5P 2 DIM(4)
     D I               S              2  0
     D DS1             DS
     D  SA                            2    DIM(4)
     D R               S             60    VARYING
      * B, Z, A, W, F: text array of 4 elements of 2, all 'ab'
     C                   EVAL      AR = 'ab'
     C                   EVAL      NZ = 7
     C                   EVAL      NP = 1.50
     C                   MOVEA     *BLANKS       AR(3)
     C                   EVAL      R = 'B1 [' + AR(1) + AR(2)
     C                             + AR(3) + AR(4) + ']'
     C     R             DSPLY
     C                   EVAL      AR = 'ab'
     C                   EVAL      NZ = 7
     C                   EVAL      NP = 1.50
     C                   MOVEA     *BLANKS       AR(1)
     C                   EVAL      R = 'B2 [' + AR(1) + AR(2)
     C                             + AR(3) + AR(4) + ']'
     C     R             DSPLY
     C                   EVAL      AR = 'ab'
     C                   EVAL      NZ = 7
     C                   EVAL      NP = 1.50
     C                   MOVEA     *BLANKS       AR(4)
     C                   EVAL      R = 'B3 [' + AR(1) + AR(2)
     C                             + AR(3) + AR(4) + ']'
     C     R             DSPLY
     C                   EVAL      AR = 'ab'
     C                   EVAL      NZ = 7
     C                   EVAL      NP = 1.50
     C                   MOVEA     *ZEROS        AR(3)
     C                   EVAL      R = 'Z1 [' + AR(1) + AR(2)
     C                             + AR(3) + AR(4) + ']'
     C     R             DSPLY
     C                   EVAL      AR = 'ab'
     C                   EVAL      NZ = 7
     C                   EVAL      NP = 1.50
     C                   MOVEA     *ALL'x'       AR(3)
     C                   EVAL      R = 'A1 [' + AR(1) + AR(2)
     C                             + AR(3) + AR(4) + ']'
     C     R             DSPLY
     C                   EVAL      AR = 'ab'
     C                   EVAL      NZ = 7
     C                   EVAL      NP = 1.50
     C                   MOVEA     *ALL'xyz'     AR(2)
     C                   EVAL      R = 'A2 [' + AR(1) + AR(2)
     C                             + AR(3) + AR(4) + ']'
     C     R             DSPLY
     C                   EVAL      AR = 'ab'
     C                   EVAL      NZ = 7
     C                   EVAL      NP = 1.50
     C                   MOVEA     *ALL'xyz'     AR
     C                   EVAL      R = 'A3 [' + AR(1) + AR(2)
     C                             + AR(3) + AR(4) + ']'
     C     R             DSPLY
     C                   EVAL      AR = 'ab'
     C                   EVAL      NZ = 7
     C                   EVAL      NP = 1.50
     C                   MOVEA     *BLANKS       AR
     C                   EVAL      R = 'W1 [' + AR(1) + AR(2)
     C                             + AR(3) + AR(4) + ']'
     C     R             DSPLY
     C                   EVAL      AR = 'ab'
     C                   EVAL      NZ = 7
     C                   EVAL      NP = 1.50
     C                   MOVEA     *ON           AR(3)
     C                   EVAL      R = 'F1 [' + AR(1) + AR(2)
     C                             + AR(3) + AR(4) + ']'
     C     R             DSPLY
     C                   EVAL      AR = 'ab'
     C                   EVAL      NZ = 7
     C                   EVAL      NP = 1.50
     C                   MOVEA     *OFF          AR(2)
     C                   EVAL      R = 'F2 [' + AR(1) + AR(2)
     C                             + AR(3) + AR(4) + ']'
     C     R             DSPLY
      * P, I: operation extender (P), and a variable index
     C                   EVAL      AR = 'ab'
     C                   EVAL      NZ = 7
     C                   EVAL      NP = 1.50
     C                   MOVEA(P)  *BLANKS       AR(3)
     C                   EVAL      R = 'P1 [' + AR(1) + AR(2)
     C                             + AR(3) + AR(4) + ']'
     C     R             DSPLY
     C                   EVAL      AR = 'ab'
     C                   EVAL      NZ = 7
     C                   EVAL      NP = 1.50
     C                   EVAL      I = 2
     C                   MOVEA     *ZEROS        AR(I)
     C                   EVAL      R = 'I1 [' + AR(1) + AR(2)
     C                             + AR(3) + AR(4) + ']'
     C     R             DSPLY
      * H, L: highest and lowest value, checked by comparison
     C                   EVAL      AR = 'ab'
     C                   EVAL      NZ = 7
     C                   EVAL      NP = 1.50
     C                   MOVEA     *HIVAL        AR(3)
     C                   EVAL      R = 'H1 ' + AR(1) + AR(2)
     C                   IF        AR(3) = *HIVAL
     C                   EVAL      R = R + ' 3'
     C                   ENDIF
     C                   IF        AR(4) = *HIVAL
     C                   EVAL      R = R + ' 4'
     C                   ENDIF
     C     R             DSPLY
     C                   EVAL      AR = 'ab'
     C                   EVAL      NZ = 7
     C                   EVAL      NP = 1.50
     C                   MOVEA     *LOVAL        AR(3)
     C                   EVAL      R = 'L1 ' + AR(1) + AR(2)
     C                   IF        AR(3) = *LOVAL
     C                   EVAL      R = R + ' 3'
     C                   ENDIF
     C                   IF        AR(4) = *LOVAL
     C                   EVAL      R = R + ' 4'
     C                   ENDIF
     C     R             DSPLY
      * N: zoned and packed arrays
     C                   EVAL      AR = 'ab'
     C                   EVAL      NZ = 7
     C                   EVAL      NP = 1.50
     C                   MOVEA     *ZEROS        NZ(3)
     C                   EVAL      R = 'N1 ' + %CHAR(NZ(1)) + ' '
     C                             + %CHAR(NZ(2)) + ' '
     C                             + %CHAR(NZ(3)) + ' ' + %CHAR(NZ(4))
     C     R             DSPLY
     C                   EVAL      AR = 'ab'
     C                   EVAL      NZ = 7
     C                   EVAL      NP = 1.50
     C                   MOVEA     *ZEROS        NP(2)
     C                   EVAL      R = 'N2 ' + %CHAR(NP(1)) + ' '
     C                             + %CHAR(NP(2)) + ' '
     C                             + %CHAR(NP(3)) + ' ' + %CHAR(NP(4))
     C     R             DSPLY
     C                   EVAL      AR = 'ab'
     C                   EVAL      NZ = 7
     C                   EVAL      NP = 1.50
     C                   MOVEA     *HIVAL        NZ(3)
     C                   EVAL      R = 'N3 ' + %CHAR(NZ(1)) + ' '
     C                             + %CHAR(NZ(2)) + ' '
     C                             + %CHAR(NZ(3)) + ' ' + %CHAR(NZ(4))
     C     R             DSPLY
     C                   EVAL      AR = 'ab'
     C                   EVAL      NZ = 7
     C                   EVAL      NP = 1.50
     C                   MOVEA     *LOVAL        NZ(3)
     C                   EVAL      R = 'N4 ' + %CHAR(NZ(1)) + ' '
     C                             + %CHAR(NZ(2)) + ' '
     C                             + %CHAR(NZ(3)) + ' ' + %CHAR(NZ(4))
     C     R             DSPLY
     C                   EVAL      AR = 'ab'
     C                   EVAL      NZ = 7
     C                   EVAL      NP = 1.50
     C                   MOVEA     *HIVAL        NP(3)
     C                   EVAL      R = 'N5 ' + %CHAR(NP(1)) + ' '
     C                             + %CHAR(NP(2)) + ' '
     C                             + %CHAR(NP(3)) + ' ' + %CHAR(NP(4))
     C     R             DSPLY
     C                   EVAL      AR = 'ab'
     C                   EVAL      NZ = 7
     C                   EVAL      NP = 1.50
     C                   MOVEA     *LOVAL        NP(3)
     C                   EVAL      R = 'N6 ' + %CHAR(NP(1)) + ' '
     C                             + %CHAR(NP(2)) + ' '
     C                             + %CHAR(NP(3)) + ' ' + %CHAR(NP(4))
     C     R             DSPLY
      * S: array inside a data structure
     C                   EVAL      SA = 'ab'
     C                   MOVEA     *BLANKS       SA(3)
     C                   EVAL      R = 'S1 [' + DS1 + ']'
     C     R             DSPLY
     C                   EVAL      SA = 'ab'
     C                   MOVEA     *ALL'xyz'     SA(3)
     C                   EVAL      R = 'S2 [' + DS1 + ']'
     C     R             DSPLY
     C                   EVAL      SA = 'ab'
     C                   MOVEA     *ZEROS        SA(3)
     C                   EVAL      R = 'S3 [' + DS1 + ']'
     C     R             DSPLY
     C                   SETON                                        LR
