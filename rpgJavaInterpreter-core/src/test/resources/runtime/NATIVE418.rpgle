      * NATIVE418: DSPLY of data only the old runtime holds. Run by
      * NativeRuntimeTest.displayOfFieldsAndDefinedData, which expects
      * the same output on both runtimes and no statement left to the
      * old one. Natively each operand is read as the old runtime reads
      * it: an unlimited string field of a data structure (named with
      * or without the structure), a whole array field (named with or
      * without the structure, of a structure with occurrences too:
      * the old runtime shows it as a list, [1, 2, 3]), an indicator
      * and a string that a statement defines, and a concatenation
      * whose type the parser does not know (a %CHAR of a product).
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable; DS = data structure, its fields below it; QUALIFIED
      * = its fields are named DS.FIELD; a 0 in column 40 = an unlimited
      * string, a jariko extension; DIM = array; OCCURS = a structure
      * with several occurrences; INZ = initial value); C = code.
      * *LIKE DEFINE declares XIN like the indicator IND; a length in
      * the last columns of a MOVEL declares its target there (A6 of 6
      * characters). EVAL = assignment; MOVEL = copy from the left;
      * DSPLY = the output the test asserts on (factor 1, then the
      * response field after DSPLY, joined); /FREE = free-format code;
      * SETON LR = end of program.
     DQD               DS                  QUALIFIED
     D  AF                            3  0 DIM(3)
     D  UF                             0   INZ('unl')
     DUD               DS
     D  UA                            2    DIM(2)
     D  UN                             0   INZ('und')
     DOD               DS                  OCCURS(2)
     D  OA                            5  2 DIM(2) INZ(1.5)
     DN1               S              3  0 INZ(4)
     DN2               S              3  0 INZ(5)
     DIND              S               N
      * Fields. Expected: unl, [1, 2, 3], und, r:unl, [ab, cd],
      * [1.50, 1.50]
     C                   EVAL      QD.AF(1) = 1
     C                   EVAL      QD.AF(2) = 2
     C                   EVAL      QD.AF(3) = 3
     C                   EVAL      UA(1) = 'ab'
     C                   EVAL      UA(2) = 'cd'
     C                   DSPLY                   QD.UF
     C                   DSPLY                   QD.AF
     C     UN            DSPLY
     C     'r:'          DSPLY                   QD.UF
     C     UA            DSPLY
     C     OA            DSPLY
      * Data statements define. Expected: 1, 0, xy
     C                   EVAL      XIN = *ON
     C     XIN           DSPLY
     C                   EVAL      XIN = *OFF
     C     XIN           DSPLY
     C                   MOVEL     'xy'          A6                6
     C     A6            DSPLY
      * A concatenation with %CHAR of a product. Expected: n=20
      /FREE
        dsply 'n=' + %char(N1 * N2);
      /END-FREE
     C     *LIKE         DEFINE    IND           XIN
     C                   SETON                                        LR
