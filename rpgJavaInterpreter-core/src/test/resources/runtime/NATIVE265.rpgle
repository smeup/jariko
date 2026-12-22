      * NATIVE265: MULT, DIV and MVR into fields of QUALIFIED data structures
      * (DS.FIELD), run by NativeRuntimeTest. fixedMultDivIntoQualifiedFields,
      * which expects the same output on both runtimes and checks that no
      * statement of the main program runs on the old runtime (but CALLP RP,
      * when the test keeps CALLP inside procedures there).
      *
      * RPG notes: fixed format, D = declarations (S = standalone
      * variable; 6 = a string of 6 characters, 7 2 = a number of 7
      * digits, 2 of them decimals; DS = data structure, the lines under
      * it its fields; QUALIFIED = its fields are named DS.FIELD;
      * LIKEDS(QD) = a second structure with the fields of QD and its own
      * storage), C = code. MULT = factor 1 (or the result when factor 1
      * is empty) times factor 2 into the result; DIV = factor 1 (or the
      * result) divided by factor 2 into the result; MVR right after DIV =
      * the remainder of that division into its result. The result is
      * truncated to the decimals of its field, or rounded with (H); a
      * product with more integer digits than the field loses the
      * high-order ones. Z-ADD = factor 2 into the result. EVAL =
      * assignment; + of strings joins them; %CHAR = number as text; DO =
      * counted loop; DSPLY = displayed output (what the test checks);
      * SETON LR = end. P ... B and P ... E = start and end of a procedure
      * (PR = its prototype, PI = its interface; CALLP = call; RETURN =
      * the value of the procedure).
     DQD               DS                  QUALIFIED
     D  N                             7  2
     D  I                             3  0
     D  M                             5  3
     DQL               DS                  LIKEDS(QD)
     DK                S              5  2
     DJ                S              5  0
     DR                S             80    VARYING
     DPA               PR
     DPF               PR             5  0
     DNC               PR             5  0
     DRP               PR
     DNOP              PR
      * MULT, in a loop (the second pass gives the same results):
      * QD.N = 3.25 * 2.5 = 8.125, truncated: 8.12; QL.N = 3.25 * 2.5
      * with (H): 8.13; QD.M = 8.12 * -0.123 = -0.99876: -0.998, with
      * (H) into QL.M: -0.999; QD.I = 995 * 7 = 6965, cut to 3 digits:
      * 965; QL.I = -12 * K (-1.5) = 18.
      * Expected: 8.12 8.13 -.998 -.999 965 18
     C                   EVAL      K = -1.5
     C                   DO        2
     C                   Z-ADD     3.25          QD.N
     C                   MULT      2.5           QD.N
     C     3.25          MULT(H)   2.5           QL.N
     C     QD.N          MULT      -0.123        QD.M
     C     QD.N          MULT(H)   -0.123        QL.M
     C                   Z-ADD     995           QD.I
     C                   MULT      7             QD.I
     C     -12           MULT      K             QL.I
     C                   ENDDO
     C                   EVAL      R = %CHAR(QD.N) + ' ' + %CHAR(QL.N) + ' '
     C                             + %CHAR(QD.M) + ' ' + %CHAR(QL.M) + ' '
     C                             + %CHAR(QD.I) + ' ' + %CHAR(QL.I)
     C     R             DSPLY
      * DIV without MVR, in a loop: QD.N = 10 / 3 = 3.33; QL.N = 2 / 3
      * with (H): .67; QD.M = -10 / 3: -3.333; QL.M = -2 / 3 with
      * (H): -.667; QD.I = 965 / 2 = 482 (truncated); QL.I = 18 / K
      * (-1.5) = -12.
      * Expected: 3.33 .67 -3.333 -.667 482 -12
     C                   DO        2
     C                   Z-ADD     10            QD.N
     C                   DIV       3             QD.N
     C     2             DIV(H)    3             QL.N
     C     -10           DIV       3             QD.M
     C     -2            DIV(H)    3             QL.M
     C                   Z-ADD     965           QD.I
     C                   DIV       2             QD.I
     C                   Z-ADD     18            QL.I
     C                   DIV       K             QL.I
     C                   ENDDO
     C                   EVAL      R = %CHAR(QD.N) + ' ' + %CHAR(QL.N) + ' '
     C                             + %CHAR(QD.M) + ' ' + %CHAR(QL.M) + ' '
     C                             + %CHAR(QD.I) + ' ' + %CHAR(QL.I)
     C     R             DSPLY
      * DIV with MVR, in a loop: 17 / 5 into QD.I = 3, remainder 2
      * into QL.I; -17 / 5 into QD.N = -3.40, remainder (-17 - -3.40 *
      * 5) 0 into QL.N; 7.5 / 2 into QL.I = 3, remainder 1.5 into
      * QD.M; -7.5 / 2 into J (a standalone) = -3, remainder -1.5 into
      * QL.M; 7 / 2 into QD.I with (H) = 4 (rounded), the remainder
      * comes from the truncated quotient 3: 1 into QL.N.
      * Expected: 4 3 -3.40 1.00 1.500 -1.500 -3
     C                   DO        2
     C     17            DIV       5             QD.I
     C                   MVR                     QL.I
     C     -17           DIV       5             QD.N
     C                   MVR                     QL.N
     C     7.5           DIV       2             QL.I
     C                   MVR                     QD.M
     C     -7.5          DIV       2             J
     C                   MVR                     QL.M
     C     7             DIV(H)    2             QD.I
     C                   MVR                     QL.N
     C                   ENDDO
     C                   EVAL      R = %CHAR(QD.I) + ' ' + %CHAR(QL.I) + ' '
     C                             + %CHAR(QD.N) + ' ' + %CHAR(QL.N) + ' '
     C                             + %CHAR(QD.M) + ' ' + %CHAR(QL.M) + ' '
     C                             + %CHAR(J)
     C     R             DSPLY
      * PA, called from the main program, sets QD.I to 4 * 3 = 12,
      * QD.N to -3.4 / 4 = -0.85 and QD.M to 0.5 * 0.25 = 0.125:
      * 12 -.85 .125
     C                   CALLP     PA()
     C                   EVAL      R = %CHAR(QD.I) + ' ' + %CHAR(QD.N) + ' '
     C                             + %CHAR(QD.M)
     C     R             DSPLY
      * RP, which has its own QD, calls PA: PA still writes the QD of
      * the program (QD.I = 12 again, after setting it to 0); R gets
      * RP's own QD (loc): loc 12
     C                   EVAL      QD.I = 0
     C                   CALLP     RP()
     C                   EVAL      R = R + ' ' + %CHAR(QD.I)
     C     R             DSPLY
      * NC, which has its own QD too, calls PF (in an expression): PF
      * sets QD.I to 12 / 5 = 2 and QD.N to -0.85 * -2 = 1.70 (QD.M
      * stays .125); NC returns 2 (NC's QD is 'nc ', 3 characters):
      * nc  2 2 2 .125 1.70
     C                   EVAL      J = NC()
     C                   EVAL      R = R + ' ' + %CHAR(J) + ' ' +
     C                             %CHAR(QD.I) + ' ' + %CHAR(QD.M) + ' '
     C                             + %CHAR(QD.N)
     C     R             DSPLY
     C                   SETON                                        LR
      * PA: writes QD.I, QD.N and QD.M of the program. In a procedure,
      * a DS.FIELD of the program in factor 1 or 2 fails in the old
      * runtime (it is looked for in the procedure only), and so does
      * MULT or DIV without factor 1 (it reads the result there) and
      * MVR into DS.FIELD: the procedures give factor 1, without MVR
     PPA               B
     DPA               PI
     C     4             MULT      3             QD.I
     C     -3.4          DIV       4             QD.N
     C     0.5           MULT      0.25          QD.M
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
      * PF: QD.I = 12 / 5, QD.N = -0.85
      * times -2, then returns QD.I (factor 1 given: see PA)
     PPF               B
     DPF               PI             5  0
     C     12            DIV       5             QD.I
     C     -0.85         MULT      -2            QD.N
     C                   RETURN    QD.I
     PPF               E
     PNOP              B
     DNOP              PI
     PNOP              E
