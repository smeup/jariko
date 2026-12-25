      * NATIVE270: EVAL of the figurative constants *BLANKS, *ZEROS, *HIVAL and
      * *LOVAL into fields of QUALIFIED data structures (DS.FIELD), run by
      * NativeRuntimeTest.figurativeConstantsIntoQualifiedFields, which expects
      * the same output on both runtimes and checks that no statement of the
      * main program runs on the old runtime (but CALLP RP, when the test keeps
      * CALLP inside procedures there). *BLANKS = all blanks (a number gets 0);
      * *ZEROS = all zeros (a string gets 0 characters); *HIVAL / *LOVAL = the
      * highest / lowest value of the field (999 / -999 for 3 digits; for a
      * string the highest / lowest character). The old runtime writes them into
      * the data structure as any value.
      *
      * RPG notes: fixed format, D = declarations (S = standalone
      * variable; 6 = a string of 6 characters, 7 2 = a number of 7
      * digits, 2 of them decimals; VARYING = a string whose length
      * changes; DS = data structure, the lines under it its
      * fields; QUALIFIED = its fields are named DS.FIELD;
      * LIKEDS(QD) = a second structure with the fields of QD and
      * its own storage), C = code. EVAL = assignment; + of strings
      * joins them; %CHAR = number as text; DO = counted loop; IF
      * ... ENDIF = condition; DSPLY = displayed output (what the
      * test checks); SETON LR = end. P ... B and P ... E = start
      * and end of a procedure (PR = its prototype, PI = its
      * interface; CALLP = call; RETURN = the value of the
      * procedure).
     DQD               DS                  QUALIFIED
     D  N                             7  2
     D  I                             3  0
     D  S                             6
     D  V                             8    VARYING
     DQL               DS                  LIKEDS(QD)
     DR                S             80    VARYING
     DK                S              5  0
     DFG               PR             5  0
     DRP               PR
     DNC               PR             5  0
     DNOP              PR
      * In a loop, each field changed first, then given a figurative
      * constant: QD.N *ZEROS (.00), QD.S *BLANKS, QD.V *BLANKS (all
      * its 8 characters, its length kept: issue #971), QD.I *HIVAL
      * (999), QL.N *HIVAL (99999.99), QL.I *LOVAL (-999), QL.V *ZEROS
      * (8 zeros), QL.S *HIVAL (the highest character, compared: hi):
      * [.00][      ][        ][999][99999.99][-999][00000000] hi
     C                   DO        2
     C                   EVAL      QD.N = 12.5
     C                   EVAL      QD.S = 'abc'
     C                   EVAL      QD.V = 'xy'
     C                   EVAL      QD.I = 7
     C                   EVAL      QL.S = 'abc'
     C                   EVAL      QD.N = *ZEROS
     C                   EVAL      QD.S = *BLANKS
     C                   EVAL      QD.V = *BLANKS
     C                   EVAL      QD.I = *HIVAL
     C                   EVAL      QL.N = *HIVAL
     C                   EVAL      QL.S = *HIVAL
     C                   EVAL      QL.I = *LOVAL
     C                   EVAL      QL.V = *ZEROS
     C                   ENDDO
     C                   EVAL      R = '[' + %CHAR(QD.N) + '][' + QD.S + ']['
     C                             + QD.V + '][' + %CHAR(QD.I) + ']['
     C                             + %CHAR(QL.N) + '][' + %CHAR(QL.I) + ']['
     C                             + QL.V + ']'
     C                   IF        QL.S = *HIVAL
     C                   EVAL      R = R + ' hi'
     C                   ENDIF
     C     R             DSPLY
      * *ZEROS into a string field, *BLANKS into a number, *LOVAL into
      * a string, which gets x'00' in every position (issue #959, as on
      * IBM i): [000000][.00][ followed by 6 x'00' and ]
     C                   EVAL      QD.S = *ZEROS
     C                   EVAL      QD.N = *BLANKS
     C                   EVAL      QL.S = *LOVAL
     C                   EVAL      R = '[' + QD.S + '][' + %CHAR(QD.N) + ']['
     C                             + QL.S + ']'
     C     R             DSPLY
      * FG, called from the main program, sets QD.I to *HIVAL, QD.S to
      * *ZEROS and QD.N to *BLANKS (they were changed first) and
      * returns QD.I: 999 999 000000 .00
     C                   EVAL      QD.I = 1
     C                   EVAL      QD.S = 'q'
     C                   EVAL      QD.N = 3
     C                   EVAL      K = FG()
     C                   EVAL      R = %CHAR(K) + ' ' + %CHAR(QD.I) + ' ' +
     C                             QD.S + ' ' + %CHAR(QD.N)
     C     R             DSPLY
      * RP, which has its own QD, calls FG: FG still writes the QD of
      * the program; R gets RP's own QD (loc): loc 999 000000
     C                   EVAL      QD.I = 1
     C                   EVAL      QD.S = 'q'
     C                   CALLP     RP()
     C                   EVAL      R = R + ' ' + %CHAR(QD.I) + ' ' + QD.S
     C     R             DSPLY
      * NC, which has its own QD too, calls FG (in an expression); NC
      * returns what FG returns (NC's QD is 'nc ', 3 characters):
      * nc  999 999 999 000000
     C                   EVAL      QD.I = 1
     C                   EVAL      QD.S = 'q'
     C                   EVAL      K = NC()
     C                   EVAL      R = R + ' ' + %CHAR(K) + ' ' +
     C                             %CHAR(QD.I) + ' ' + QD.S
     C     R             DSPLY
     C                   SETON                                        LR
      * FG: writes QD.I, QD.S and QD.N of the program, returns QD.I
     PFG               B
     DFG               PI             5  0
     C                   EVAL      QD.I = *HIVAL
     C                   EVAL      QD.S = *ZEROS
     C                   EVAL      QD.N = *BLANKS
     C                   RETURN    QD.I
     PFG               E
      * RP: its own QD, then FG; R gets RP's QD. NOP (by CALLP) does nothing; RP
      * runs on the old runtime only with the test hook
     PRP               B
     DRP               PI
     DQD               S              3    INZ('loc')
     C                   CALLP     FG()
     C                   EVAL      R = QD
     C                   CALLP     NOP()
     PRP               E
      * NC: its own QD, then FG in an expression; R gets NC's QD
     PNC               B
     DNC               PI             5  0
     DQD               S              3    INZ('nc')
     DX                S              5  0
     C                   EVAL      X = FG()
     C                   EVAL      R = QD + ' ' + %CHAR(X)
     C                   RETURN    X
     PNC               E
     PNOP              B
     DNOP              PI
     PNOP              E
