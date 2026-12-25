      * NATIVE315: string fields of structures and string elements of
      * array fields read from the storage of the structure.
      * The native runtime copies the characters of a fixed-length string
      * field (or of an element of a string array field) straight from the
      * storage of its structure, instead of asking the old runtime for a
      * string value. Each block reads such fields in expressions (joins,
      * %TRIM, %SUBST, comparisons) and into other fields of the same
      * structure, overlapping ones included, so that a value read must not
      * change when the storage it came from is written. Run by
      * NativeRuntimeTest.structureStringsRead, which expects the same
      * output on both runtimes (the expected line is in the comment of
      * each block).
      *
      * RPG notes: see NATIVE309 (fixed format, D = declarations, DS,
      * QUALIFIED, procedures, DSPLY, SETON LR) and NATIVE312 (OCCURS and
      * OCCUR). 5 = a string of 5 characters; 5A = the same, as type A;
      * VARYING = a string with a current length; DIM(3) = an array of 3
      * elements; OVERLAY(F:p) = a field over the characters of F from p;
      * LIKEDS(X) = a structure with the fields of X; + joins strings;
      * %TRIM drops the blanks around; %SUBST(S:p:n) = n characters of S
      * from p; DO n J = a loop with J from 1 to n.
     DDS1              DS
     D  A                             5
     D  B                             5A
     D  VR                            5    VARYING
     DOV               DS
     D  F1                     1      6
     D  F2                     3      8
     DQ                DS                  QUALIFIED
     D  S                             5
     D  DES                           4    DIM(3)
     DQL               DS                  LIKEDS(Q)
     DART              DS
     D  REC                           8    DIM(3)
     D  ACOD                          3    OVERLAY(REC:1)
     D  ADES                          5    OVERLAY(REC:*NEXT)
     DOCC              DS                  OCCURS(2)
     D  OS                            3
     DLOCRD            PR            20    VARYING
     DJ                S              7  0
     DR                S             80    VARYING
      * Plain fields: trailing blanks kept, %TRIM, %SUBST, comparison,
      * a field joined to itself (cut to 5) and B = A.
      * Expected: [ab   ][xy   ] ab|b|EQ [ab   ] [ab   ]
     C                   EVAL      A = 'ab'
     C                   EVAL      B = 'xy'
     C                   EVAL      R = '[' + A + '][' + B + '] '
     C                   EVAL      R = R + %TRIM(A) + '|' + %SUBST(A:2:1)
     C                   EVAL      B = A
     C                   IF        A = B
     C                   EVAL      R = R + '|EQ'
     C                   ENDIF
     C                   EVAL      A = A + 'zz'
     C                   EVAL      R = R + ' [' + A + '] [' + B + ']'
     C     R             DSPLY
      * Overlapping fields: F1 is characters 1-6, F2 characters 3-8.
      * F1 = F2 reads F2 whole before writing F1 over part of it; then
      * F2 = F1 reads F1 whole before writing over its end; then a join.
      * Expected: [CDEFGH] [CDEFGH] [CDCDEFGH]
     C                   EVAL      OV = 'ABCDEFGH'
     C                   EVAL      F1 = F2
     C                   EVAL      R = '[' + F1 + '] '
     C                   EVAL      F2 = F1
     C                   EVAL      R = R + '[' + F2 + '] [' + OV + ']'
     C     R             DSPLY
      * VARYING field (the old runtime reads it), qualified field, LIKEDS
      * field. Expected: [v]q    |ql   |q<>ql
     C                   EVAL      VR = 'v'
     C                   EVAL      Q.S = 'q'
     C                   EVAL      QL.S = 'ql'
     C                   EVAL      R = '[' + VR + ']' + Q.S + '|' + QL.S
     C                   IF        Q.S <> QL.S
     C                   EVAL      R = R + '|q<>ql'
     C                   ENDIF
     C     R             DSPLY
      * Elements of a qualified array field and of overlay array fields
      * (ACOD at 1-3 of each 8-character REC, ADES at 4-8), copied into
      * each other in a loop. Expected: [d1  ][d2  ][d3  ] 1d1   2d2   3d3
     C     1             DO        3             J
     C                   EVAL      Q.DES(J) = 'd' + %CHAR(J)
     C                   EVAL      ACOD(J) = %CHAR(J)
     C                   EVAL      ADES(J) = Q.DES(J)
     C                   ENDDO
     C                   EVAL      R = ''
     C     1             DO        3             J
     C                   EVAL      R = R + '[' + Q.DES(J) + ']'
     C                   ENDDO
     C                   EVAL      R = R + ' ' + %TRIM(ACOD(1)) + ADES(1)
     C                   EVAL      R = R + %TRIM(ACOD(2)) + ADES(2)
     C                   EVAL      R = R + %TRIM(ACOD(3)) + ADES(3)
     C     R             DSPLY
      * An element written from another element of the same array, and
      * from its own overlay neighbour. Expected: [d1  ] d3 d1   |d3 |
     C                   EVAL      Q.DES(2) = Q.DES(1)
     C                   EVAL      ACOD(1) = ADES(3)
     C                   EVAL      R = '[' + Q.DES(2) + '] ' + REC(1)
     C                   IF        ADES(3) = 'd3'
     C                   EVAL      R = R + '|' + ACOD(1) + '|'
     C                   ENDIF
     C     R             DSPLY
      * Fields of the current occurrence. Expected: o1 /o2 /o1
     C     1             OCCUR     OCC
     C                   EVAL      OS = 'o1'
     C     2             OCCUR     OCC
     C                   EVAL      OS = 'o2'
     C     1             OCCUR     OCC
     C                   EVAL      R = OS + '/'
     C     2             OCCUR     OCC
     C                   EVAL      R = R + OS + '/'
     C     1             OCCUR     OCC
     C                   EVAL      R = R + OS
     C     R             DSPLY
      * A structure local to a procedure. Expected: [lo   ][lo   ]
     C                   EVAL      R = LOCRD()
     C     R             DSPLY
     C                   SETON                                        LR
      * LOCRD: writes and reads the fields of its own structure LOC.
     PLOCRD            B
     DLOCRD            PI            20    VARYING
     DLOC              DS                  QUALIFIED
     D  T                             5
     D  U                             5
     C                   EVAL      LOC.T = 'lo'
     C                   EVAL      LOC.U = LOC.T
     C                   RETURN    '[' + LOC.T + '][' + LOC.U + ']'
     PLOCRD            E
