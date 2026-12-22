      * NATIVE264: ADD, SUB, Z-ADD, Z-SUB, MOVE and MOVEL into fields of
      * QUALIFIED data structures (DS.FIELD), run by NativeRuntimeTest.
      * fixedOpcodesIntoQualifiedFields, which expects the same output on both
      * runtimes and checks that no statement runs on the old runtime (but CALLP
      * RP, when the test keeps CALLP inside procedures there).
      *
      * RPG notes: fixed format, D = declarations (S = standalone
      * variable; 6 = a string of 6 characters, 7 2 = a number of 7
      * digits, 2 of them decimals; DS = data structure, the lines under
      * it its fields; QUALIFIED = its fields are named DS.FIELD;
      * LIKEDS(QD) = a second structure with the fields of QD and its own
      * storage), C = code. ADD/SUB = factor 1 (or the result when factor
      * 1 is empty) plus/minus factor 2 into the result; Z-ADD / Z-SUB =
      * factor 2 (negated) into the result; a result with more integer
      * digits than the field loses the high-order ones. MOVE/MOVEL = the
      * characters (digits) of factor 2 written over the right/left end of
      * the result; (P) = blanks/zeros first. EVAL = assignment; + of
      * strings joins them; %CHAR = number as text; DO = counted loop;
      * DSPLY = displayed output (what the test checks); SETON LR = end. P
      * ... B and P ... E = start and end of a procedure (PR = its
      * prototype, PI = its interface; CALLP = call; RETURN = the value of
      * the procedure).
     DQD               DS                  QUALIFIED
     D  N                             7  2
     D  I                             3  0
     D  S                             6
     DQL               DS                  LIKEDS(QD)
     DK                S              5  2
     DJ                S              5  0
     DR                S             80    VARYING
     DPA               PR
     DPF               PR             5  0
     DNC               PR             5  0
     DRP               PR
     DNOP              PR
      * Numbers, in a loop (the second pass gives the same results):
      * QD.N = -12.34 + 1.5 - 0.25 = -11.09; QD.I = 995 + 10 = 1005,
      * cut to 3 digits: 5; QL.I = -7 (QD.I keeps 5); QL.N = QD.N +
      * QL.I = -18.09; then Z-ADD 123456.78 into QL.N keeps 5 integer
      * digits: 23456.78.
      * Expected: -11.09 5 -7 -18.09 23456.78
     C                   DO        2
     C                   Z-ADD     -12.34        QD.N
     C                   ADD       1.5           QD.N
     C     QD.N          SUB       0.25          QD.N
     C                   Z-ADD     995           QD.I
     C                   ADD       10            QD.I
     C                   Z-SUB     7             QL.I
     C     QD.N          ADD       QL.I          QL.N
     C                   ENDDO
     C                   EVAL      R = %CHAR(QD.N) + ' ' + %CHAR(QD.I) + ' '
     C                             + %CHAR(QL.I) + ' ' + %CHAR(QL.N)
     C                   Z-ADD     123456.78     QL.N
     C                   EVAL      R = R + ' ' + %CHAR(QL.N)
     C     R             DSPLY
      * MOVE and MOVEL, in a loop: QD.S xxxxxx -> xxxxab -> cdxxab;
      * QL.S gets the characters the old runtime gives QD.N (-3.50),
      * 00035I; QD.I gets 345 of 12345, then MOVEL of -98 writes 98
      * over its left digits: 985; QL.N (23456.78) gets the digits
      * 4321 at its right: 23443.21; QL.I gets the digits 250 of K
      * (-2.50), negative: -250.
      * Expected: cdxxab|00035I|985|23443.21|-250
     C                   EVAL      K = -2.5
     C                   DO        2
     C                   EVAL      QD.S = 'xxxxxx'
     C                   EVAL      QL.S = 'yyyyyy'
     C                   Z-ADD     -3.5          QD.N
     C                   MOVE      'ab'          QD.S
     C                   MOVEL     'cd'          QD.S
     C                   MOVE      QD.N          QL.S
     C                   MOVE      12345         QD.I
     C                   MOVEL     -98           QD.I
     C                   MOVE      '4321'        QL.N
     C                   MOVE      K             QL.I
     C                   ENDDO
     C                   EVAL      R = QD.S + '|' + QL.S + '|' + %CHAR(QD.I)
     C                             + '|' + %CHAR(QL.N) + '|' + %CHAR(QL.I)
     C     R             DSPLY
      * MOVE(P) and MOVEL(P): blanks first: '    ab' and 'k     '
     C                   MOVE(P)   'ab'          QD.S
     C                   MOVEL(P)  'k'           QL.S
     C                   EVAL      R = QD.S + '|' + QL.S
     C     R             DSPLY
      * PA, called from the main program, adds 100 to QD.I, moves pa to
      * the right of QD.S and sets QD.N to 1.25: 100 k   pa 1.25
     C                   EVAL      QD.I = 0
     C                   EVAL      QL.S = 'k'
     C                   CALLP     PA()
     C                   EVAL      R = %CHAR(QD.I) + ' ' + QL.S + ' ' + QD.S
     C                             + ' ' + %CHAR(QD.N)
     C     R             DSPLY
      * RP, which has its own QD, calls PA: PA still writes the QD of
      * the program; R gets RP's own QD (loc): loc 200
     C                   CALLP     RP()
     C                   EVAL      R = R + ' ' + %CHAR(QD.I)
     C     R             DSPLY
      * NC, which has its own QD too, calls PF (in an expression): PF
      * subtracts 1 from QD.I (199) and moves pf to the left of QD.S;
      * NC returns 199 (NC's QD is 'nc ', 3 characters):
      * nc  199 199 199 pf  pa
     C                   EVAL      J = NC()
     C                   EVAL      R = R + ' ' + %CHAR(J) + ' ' +
     C                             %CHAR(QD.I) + ' ' + QD.S
     C     R             DSPLY
     C                   SETON                                        LR
      * PA: writes QD.I, QD.S and QD.N of the program
     PPA               B
     DPA               PI
     C                   ADD       100           QD.I
     C                   MOVE      'pa'          QD.S
     C                   Z-ADD     1.25          QD.N
     PPA               E
      * RP: its own QD, then PA; R gets RP's QD. NOP (by CALLP) does nothing; RP
      * runs on the old runtime only with the test hook
     PRP               B
     DRP               PI
     DQD               S              3    INZ('loc')
     C                   CALLP     PA()
     C                   EVAL      R = QD
     C                   CALLP     NOP()
     PRP               E
      * NC: its own QD, then PF in an expression; R gets NC's QD
     PNC               B
     DNC               PI             5  0
     DQD               S              3    INZ('nc')
     DX                S              5  0
     C                   EVAL      X = PF()
     C                   EVAL      R = QD + ' ' + %CHAR(X)
     C                   RETURN    X
     PNC               E
      * PF: subtracts 1 from QD.I and moves pf to the left of QD.S of
      * the program, then returns QD.I. In a procedure, a DS.FIELD
      * of the program in factor 1 or 2 fails in the old runtime (it is
      * looked for in the procedure only), so SUB has no factor 1
     PPF               B
     DPF               PI             5  0
     C                   SUB       1             QD.I
     C                   MOVEL     'pf'          QD.S
     C                   RETURN    QD.I
     PPF               E
     PNOP              B
     DNOP              PI
     PNOP              E
