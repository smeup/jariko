      * NATIVE268: EVALR, XLATE and SUBST into string fields of QUALIFIED data
      * structures (DS.FIELD), run by NativeRuntimeTest.
      * fixedStringOpcodesIntoQualifiedFields, which expects the same output on
      * both runtimes and checks that no statement of the main program runs on
      * the old runtime (but CALLP RP, when the test keeps CALLP inside
      * procedures there).
      *
      * RPG notes: fixed format, D = declarations (S = standalone variable;
      * 6 = a string of 6 characters, 7 2 = a number of 7 digits, 2 of them
      * decimals; DS = data structure, the lines under it its fields;
      * QUALIFIED = its fields are named DS.FIELD; LIKEDS(QD) = a second
      * structure with the fields of QD and its own storage), C = code.
      * EVALR = assignment aligned to the right (blanks on the left). XLATE
      * from:to = factor 2 with each character of "from" replaced by the one
      * of "to" (from the position after the colon in factor 2, if any) into
      * the result. SUBST = the first characters of factor 2 (as many as
      * factor 1 says, or all of it; from the position after the colon)
      * written over the start of the result; (P) = blanks first. EVAL =
      * assignment; + of strings joins them; %CHAR = number as text; DO =
      * counted loop; DSPLY = displayed output (what the test checks); SETON
      * LR = end. P ... B and P ... E = start and end of a procedure (PR =
      * its prototype, PI = its interface; CALLP = call; RETURN = the value
      * of the procedure).
     DQD               DS                  QUALIFIED
     D  N                             7  2
     D  S                             6
     D  T                             4
     DQL               DS                  LIKEDS(QD)
     DR                S             80    VARYING
     DW                S              8
     DK                S              3  0
     DJ                S              5  0
     DPA               PR
     DPF               PR             5  0
     DNC               PR             5  0
     DRP               PR
     DNOP              PR
      * In a loop (the second pass gives the same results): QD.S gets
      * 'ab' on the right ('    ab'), QL.S 'abcdefgh' cut to its last 6
      * characters ('cdefgh'); QD.T gets QD.S with a -> x from position
      * 5 ('    xb' cut to 4: '    '), so then 'ab12' with 1 -> z
      * from position 3: 'abz2'; QL.T gets 'xy' over the start of
      * 'abz2' ('xyz2'), then QL.S 'ijk' from position 2 of W (K = 2),
      * 2 characters ('jk') over 'cdefgh': 'jkefgh'. QD.N stays 1.25
      * (EVALR and XLATE write nothing else).
      * Expected: |    ab|jkefgh|abz2|xyz2|1.25|
     C                   EVAL      QD.N = 1.25
     C                   EVAL      W = 'ijklmnop'
     C                   EVAL      K = 2
     C                   DO        2
     C                   EVALR     QD.S = 'ab'
     C                   EVALR     QL.S = 'abcdefgh'
     C     'a':'x'       XLATE     QD.S:5        QD.T
     C     '1':'z'       XLATE     'ab12':3      QD.T
     C                   EVAL      QL.T = QD.T
     C                   SUBST     'xy'          QL.T
     C     2             SUBST     W:K           QL.S
     C                   EVAL      R = '|' + QD.S + '|' + QL.S + '|' + QD.T
     C                             + '|' + QL.T + '|'
     C                   ENDDO
     C                   EVAL      R = R + %CHAR(QD.N) + '|'
     C     R             DSPLY
      * SUBST(P): blanks first, then 'mn' (from W position 5): 'mn    '
      * Expected: mn    |
     C     2             SUBST(P)  W:5           QD.S
     C                   EVAL      R = QD.S + '|'
     C     R             DSPLY
      * PA, called from the main program, right-adjusts 'pa' into QD.S
      * ('    pa'), writes 'pqqr' with p -> x and q -> y into QD.T
      * ('xyyr') and writes 'zz' over the start of QL.S ('jkefgh'):
      * Expected: |    pa|xyyr|zzefgh|
     C                   EVAL      QL.S = 'jkefgh'
     C                   CALLP     PA()
     C                   EVAL      R = '|' + QD.S + '|' + QD.T + '|' + QL.S
     C                             + '|'
     C     R             DSPLY
      * RP, which has its own QD, calls PA: PA still writes the QD of
      * the program (QD.S cleared first to show it); R gets RP's own
      * QD (loc): loc     pa
     C                   EVAL      QD.S = ' '
     C                   CALLP     RP()
     C                   EVAL      R = R + ' ' + QD.S
     C     R             DSPLY
      * NC, which has its own QD too, calls PF (in an expression): PF
      * writes 'pf' over QD.S and right-adjusts 'f' into QD.T, then
      * returns 7; NC returns 7 (NC's QD is 'nc ', 3 characters):
      * nc  7 7 pf  pa|   f
     C                   EVAL      J = NC()
     C                   EVAL      R = R + ' ' + %CHAR(J) + ' ' + QD.S
     C                             + '|' + QD.T
     C     R             DSPLY
     C                   SETON                                        LR
      * PA: writes QD.S, QD.T and QL.S of the program (QD.T gets
      * 'pqqr' with p -> x and q -> y: 'xyyr'). In a procedure, a
      * DS.FIELD of the program in factor 1 or 2 fails in the old
      * runtime (it is looked for in the procedure only), so the
      * factors are literals
     PPA               B
     DPA               PI
     C                   EVALR     QD.S = 'pa'
     C     'pq':'xy'     XLATE     'pqqr'        QD.T
     C                   SUBST     'zz'          QL.S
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
      * PF: writes 'pf' over the start of QD.S and right-adjusts 'f'
      * into QD.T of the program, then returns 7. In a procedure, a
      * DS.FIELD of the program in factor 1 or 2 fails in the old
      * runtime (it is looked for in the procedure only), so the
      * factors are literals
     PPF               B
     DPF               PI             5  0
     C                   SUBST     'pf'          QD.S
     C                   EVALR     QD.T = 'f'
     C                   RETURN    7
     PPF               E
     PNOP              B
     DNOP              PI
     PNOP              E
