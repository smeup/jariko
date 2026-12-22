      * NATIVE299: elements of array fields of data structures, read
      * and written by the native runtime straight from the characters
      * of the structure: array fields of a QUALIFIED structure
      * (QD.COD(J)), of a LIKEDS copy and of a QUALIFIED structure with
      * OCCURS, and arrays overlaying an array of records (ACOD(J)).
      * Run by NativeRuntimeTest.qualifiedArrayFields, which expects
      * the same output on both runtimes and checks which statements
      * of the main program run on the old runtime.
      *
      * RPG notes: see NATIVE294 for the declarations (DIM(5) = an
      * array of 5 elements, X(J) its element J, from 1; an index with
      * decimals counts by its integer part) and NATIVE295 for the
      * procedures. X += v adds v to X (-= and *= alike). *BLANKS =
      * all blanks.
     DQD               DS                  QUALIFIED
     D  COD                           7  0 DIM(5)
     D  DES                          10    DIM(5)
     D  PK                            7P 2 DIM(5)
     D  ZD                            5  2 DIM(5)
     DQL               DS                  LIKEDS(QD)
     DQO               DS                  QUALIFIED OCCURS(3)
     D  V                             3  0 DIM(4)
      * Three records of 12 characters, with a code, a description and
      * a quantity over each of them
     DART              DS
     D  ARTREC                       12    DIM(3)
     D  ACOD                          5  0 OVERLAY(ARTREC:1)
     D  ADES                          4    OVERLAY(ARTREC:*NEXT)
     D  AQTA                          3  1 OVERLAY(ARTREC:*NEXT)
     DW                DS
     D  WX                            9  4
     DR                S             80    VARYING
     DJ                S              5  0
     DK                S              5  0
     DH                S              5  2
     DS                S             15  2
     DPQ               PR             7  0
     D  I                             5  0 VALUE
     DOLD              PR
     DNOP              PR
      * Fill the elements: codes -189 -78 33 144 255, descriptions D1
      * to D5, packed J * 1.25 - 3, zoned J / 4
      * Expected: -189 -78 33 144 255 D3 -1.75 .75 1.25 165.00
     C     1             DO        5             J
     C                   EVAL      QD.COD(J) = J * 111 - 300
     C                   EVAL      QD.DES(J) = 'D' + %CHAR(J)
     C                   EVAL      QD.PK(J) = J * 1.25 - 3
     C                   EVAL      QD.ZD(J) = J / 4
     C                   EVAL      S = S + QD.COD(J)
     C                   ENDDO
     C                   EVAL      R = %CHAR(QD.COD(1)) + ' '
     C                             + %CHAR(QD.COD(2)) + ' '
     C                             + %CHAR(QD.COD(3)) + ' '
     C                             + %CHAR(QD.COD(4)) + ' '
     C                             + %CHAR(QD.COD(5)) + ' ' + QD.DES(3)
     C                             + ' ' + %CHAR(QD.PK(1)) + ' '
     C                             + %CHAR(QD.ZD(3)) + ' '
     C                             + %CHAR(QD.ZD(5)) + ' ' + %CHAR(S)
     C     R             DSPLY
      * Elements with decimals into a field with more decimals: .50
      * + -1.75
      * Expected: -1.2500
     C                   EVAL      WX = QD.ZD(2) + QD.PK(1)
     C                   EVAL      R = %CHAR(WX)
     C     R             DSPLY
      * Indexes as expressions (K = 2): QD.COD(3) = QD.COD(4) +
      * QD.COD(4); with decimals (H = 2.7): QD.ZD(2) = QD.ZD(3) * 2;
      * then += -= *= on elements, and += on a string element (which
      * keeps its trailing blanks: no change)
      * Expected: 288 1.50 -1.00 .75 D2 255
     C                   EVAL      K = 2
     C                   EVAL      QD.COD(K + 1) = QD.COD(K * 2)
     C                             + QD.COD(6 - K)
     C                   EVAL      H = 2.7
     C                   EVAL      QD.ZD(H) = QD.ZD(H + 1) * 2
     C                   EVAL      QD.PK(K) -= 0.5
     C                   EVAL      QD.ZD(1) *= 3
     C                   EVAL      QD.DES(K) += 'X'
     C                   EVAL      QD.COD(K + 3) += QD.COD(1) - QD.COD(1)
     C                   EVAL      R = %CHAR(QD.COD(3)) + ' '
     C                             + %CHAR(QD.ZD(2)) + ' '
     C                             + %CHAR(QD.PK(2)) + ' '
     C                             + %CHAR(QD.ZD(1)) + ' ' + QD.DES(2)
     C                             + ' ' + %CHAR(QD.COD(5))
     C     R             DSPLY
      * Figurative constants into elements, and %LEN of an element
      * Expected: ZZZZZZZZZZ 0 99999.99 10
     C                   EVAL      QD.DES(K + 2) = *ALL'Z'
     C                   EVAL      QD.COD(K + 2) = *ZEROS
     C                   EVAL      QD.PK(K + 2) = *HIVAL
     C                   EVAL      R = QD.DES(4) + ' ' + %CHAR(QD.COD(4))
     C                             + ' ' + %CHAR(QD.PK(4)) + ' '
     C                             + %CHAR(%LEN(QD.DES(4)))
     C     R             DSPLY
      * A string compared with an element; the LIKEDS copy has its own
      * storage: QL.COD(J) = QD.COD(J) * 2 leaves QD as it is
      * Expected: EQ -378 -189 0
     C                   IF        QD.DES(3) = 'D3'
     C                   EVAL      R = 'EQ'
     C                   ELSE
     C                   EVAL      R = 'NE'
     C                   ENDIF
     C     1             DO        5             J
     C                   EVAL      QL.COD(J) = QD.COD(J) * 2
     C                   ENDDO
     C                   EVAL      R = R + ' ' + %CHAR(QL.COD(1)) + ' '
     C                             + %CHAR(QD.COD(1)) + ' '
     C                             + %CHAR(QL.PK(1))
     C     R             DSPLY
      * OCCURS: element 2 of each occurrence set apart
      * Expected: 7 8 0 15
     C     1             OCCUR     QO
     C                   EVAL      QO.V(2) = 7
     C     2             OCCUR     QO
     C                   EVAL      QO.V(2) = 8
     C                   EVAL      J = QO.V(2)
     C     1             OCCUR     QO
     C                   EVAL      R = %CHAR(QO.V(2)) + ' ' + %CHAR(J)
     C                             + ' ' + %CHAR(QO.V(3)) + ' '
     C                             + %CHAR(QO.V(2) + J)
     C     R             DSPLY
      * The overlay arrays: each one written, the records show it;
      * record 3 blanked: its code reads as 0
      * Expected: 00005A2  030|00015A3  045|0 1.00
     C     1             DO        3             J
     C                   EVAL      ACOD(J) = J * 10 - 15
     C                   EVAL      ADES(J) = 'A' + %CHAR(J)
     C                   EVAL      AQTA(J) = J * 1.5
     C                   ENDDO
     C                   EVAL      R = ARTREC(2) + '|' + ARTREC(3)
     C                   EVAL      ARTREC(3) = *BLANKS
     C                   EVAL      S = ACOD(3) + 1
     C                   EVAL      R = R + '|' + %CHAR(ACOD(3)) + ' '
     C                             + %CHAR(S)
     C     R             DSPLY
      * A native procedure writing and reading an element of QD; OLD (on the old
      * runtime with the test hook) reads the elements written natively and
      * writes QD.COD(5)
      * Expected: -154 -77 -154 999
     C                   EVAL      J = PQ(2)
     C                   CALLP     OLD()
     C                   EVAL      R = %CHAR(J) + ' ' + R + ' '
     C                             + %CHAR(QD.COD(5))
     C     R             DSPLY
      * Calls that write the element the statement reads before them
      * (the old runtime reads QD.COD(1) first): left to the old
      * runtime. QD.COD(1) is -189, PQ(1) makes it -188 and gives
      * -376; then QD.COD(1) is -188 + -374 (PQ makes it -187 first)
      * Expected: -565.00 -562
     C                   EVAL      S = QD.COD(1) + PQ(1)
     C                   EVAL      QD.COD(1) += PQ(1)
     C                   EVAL      R = %CHAR(S) + ' ' + %CHAR(QD.COD(1))
     C     R             DSPLY
     C                   SETON                                        LR
      * PQ: adds 1 to QD.COD(I) and returns it times 2
     PPQ               B
     DPQ               PI             7  0
     D  I                             5  0 VALUE
     C                   EVAL      QD.COD(I) = QD.COD(I) + 1
     C                   RETURN    QD.COD(I) * 2
     PPQ               E
      * OLD: R gets QD.COD(2) and QD.COD(2) read through PQ's write; QD.COD(5) =
      * 999. NOP (by CALLP) does nothing; the test hook keeping CALLP inside
      * procedures on the old runtime runs OLD there
     POLD              B
     DOLD              PI
     C                   EVAL      R = %CHAR(QD.COD(2)) + ' '
     C                             + %CHAR(QD.COD(2) * 2)
     C                   EVAL      QD.COD(5) = 999
     C                   CALLP     NOP()
     POLD              E
     PNOP              B
     DNOP              PI
     PNOP              E
