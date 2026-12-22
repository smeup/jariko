      * NATIVE272: EVALR, MOVE, MOVEL, XLATE and SUBST into VARYING string
      * fields of QUALIFIED data structures (DS.FIELD), run by
      * NativeRuntimeTest.varyingQualifiedFieldsWritten, which expects the same
      * output on both runtimes and checks that no statement of the main program
      * runs on the old runtime (but CALLP RP, when the test keeps CALLP inside
      * procedures there). Such a field keeps its length in the data structure
      * (issue #971, as on IBM i), so a MOVE, MOVEL or SUBST works over its
      * value, trailing blanks included. EVALR right-adjusts the value to the
      * length of the field plus 2, then cuts it to the length: its last 2
      * characters are lost (issue #960; see NATIVE271 for the reads).
      *
      * RPG notes: fixed format, D = declarations (S = standalone
      * variable; 6 = a string of 6 characters, 5 0 = a number of 5
      * digits, none decimal; VARYING = a string whose length
      * changes; DS = data structure, the lines under it its fields;
      * QUALIFIED = its fields are named DS.FIELD; LIKEDS(QD) = a
      * second structure with the fields of QD and its own storage),
      * C = code. EVAL = assignment; EVALR = assignment aligned to
      * the right; MOVE = factor 2 written over the right of the
      * result, MOVEL over its left; (P) = blanks first. XLATE
      * from:to = factor 2 with each character of "from" replaced by
      * the one of "to" into the result. SUBST = the first characters
      * of factor 2 (as many as factor 1 says, or all of it; from the
      * position after the colon) written over the start of the
      * result. + of strings joins them; %CHAR = number as text; %LEN
      * = length; DO = counted loop; DSPLY = displayed output (what
      * the test checks); SETON LR = end. P ... B and P ... E = start
      * and end of a procedure (PR = its prototype, PI = its
      * interface; CALLP = call; RETURN = the value of the
      * procedure).
     DQD               DS                  QUALIFIED
     D  V                             6    VARYING
     D  W                             8    VARYING
     D  S                             4
     DQL               DS                  LIKEDS(QD)
     DR                S             80    VARYING
     DA                S             10
     DK                S              5  0
     DJ                S              5  0
     DPA               PR
     DPF               PR             5  0
     DNC               PR             5  0
     DRP               PR
     DNOP              PR
      * In a loop (the second pass gives the same results), each field
      * shown between [ ] with its length:
      * EVALR 'abcdefgh' into QD.V: its last 8 characters, cut to 6:
      * 'abcdef'; EVALR 'xy' into QL.V: '      ' (6 blanks);
      * MOVE 'z' over the right of QD.W 'abc': 'abz'; MOVEL 'xy' over
      * the left of QL.W 'abcde': 'xycde'; MOVEL(P) 'q' into QD.S of 4:
      * 'q   '. Expected:
      * [abcdef]6[      ]6[abz]3[xycde]5[q   ]
     C                   DO        2
     C                   EVALR     QD.V = 'abcdefgh'
     C                   EVALR     QL.V = 'xy'
     C                   EVAL      QD.W = 'abc'
     C                   EVAL      QL.W = 'abcde'
     C                   MOVE      'z'           QD.W
     C                   MOVEL     'xy'          QL.W
     C                   MOVEL(P)  'q'           QD.S
     C                   EXSR      SH
     C                   ENDDO
     C     R             DSPLY
      * XLATE 'banana' with a -> x into QD.V: 'bxnxnx'; SUBST 'pq'
      * over QL.W 'xycde': 'pqcde'; QD.W gets 'ab  ' (its trailing
      * blanks kept), SUBST 'x' over it: 'xb  ';
      * SUBST 3 characters of A from position 2 ('lon' of 'along') over
      * QL.V, 6 blanks: 'lon   '; MOVE(P) of 'k' into QD.S:
      * '   k'. Expected:
      * [bxnxnx]6[lon   ]6[xb  ]4[pqcde]5[   k]
     C                   EVAL      A = 'along'
     C                   EVAL      K = 2
     C     'a':'x'       XLATE     'banana'      QD.V
     C                   SUBST     'pq'          QL.W
     C                   EVAL      QD.W = 'ab  '
     C                   SUBST     'x'           QD.W
     C     3             SUBST     A:K           QL.V
     C                   MOVE(P)   'k'           QD.S
     C                   EXSR      SH
     C     R             DSPLY
      * MOVE of a string longer than QD.W ('xb  '): its last 4
      * characters; MOVEL of A ('along     ', 10) into QL.V ('lon   ',
      * 6): its first 6; SUBST(P) 'mn' into QD.V: 'mn'; XLATE of QL.W
      * itself, c -> C from position 3: 'pqCde'. Expected:
      * [mn]2[along ]6[ng12]4[pqCde]5[   k]
     C                   MOVE      'long12'      QD.W
     C                   MOVEL     A             QL.V
     C                   SUBST(P)  'mn'          QD.V
     C     'c':'C'       XLATE     'pqcde':3     QL.W
     C                   EXSR      SH
     C     R             DSPLY
      * PA, called from the main program, writes the fields of the
      * program: EVALR 'pa' into QD.V ('      '), MOVEL 'u' over QD.W
      * ('ng12': 'ug12'), SUBST 'zz' over QL.W ('pqCde': 'zzCde'), XLATE
      * 'pqqr' with p -> x into QL.V ('xqqr'). Expected:
      * [      ]6[xqqr]4[ug12]4[zzCde]5[   k]
     C                   CALLP     PA()
     C                   EXSR      SH
     C     R             DSPLY
      * RP, which has its own QD, calls PA: PA still writes the QD of
      * the program (QD.W set to 'v1' first: MOVEL 'u' gives 'u1'); R
      * gets RP's own QD (loc). Expected: loc u1
     C                   EVAL      QD.W = 'v1'
     C                   CALLP     RP()
     C                   EVAL      R = R + ' ' + QD.W
     C     R             DSPLY
      * NC, which has its own QD too, calls PF (in an expression): PF
      * writes MOVE 'f' over QD.W ('u1': 'uf') and SUBST 'ff' over
      * QD.V ('      ': 'ff    '), then returns 7; NC returns 7 (NC's
      * QD is 'nc ', 3 characters). Expected: nc  7 7 [uf]2[ff    ]6
     C                   EVAL      J = NC()
     C                   EVAL      R = R + ' ' + %CHAR(J) + ' [' + QD.W
     C                             + ']' + %CHAR(%LEN(QD.W)) + '[' + QD.V
     C                             + ']' + %CHAR(%LEN(QD.V))
     C     R             DSPLY
     C                   SETON                                        LR
      * SH: R gets QD.V, QL.V, QD.W, QL.W between [ ], each followed
      * by its length, then QD.S between [ ]
     C     SH            BEGSR
     C                   EVAL      R = '[' + QD.V + ']' + %CHAR(%LEN(QD.V))
     C                             + '[' + QL.V + ']' + %CHAR(%LEN(QL.V))
     C                             + '[' + QD.W + ']' + %CHAR(%LEN(QD.W))
     C                             + '[' + QL.W + ']' + %CHAR(%LEN(QL.W))
     C                             + '[' + QD.S + ']'
     C                   ENDSR
      * PA: writes QD.V, QD.W, QL.W and QL.V of the program. In a
      * procedure, a DS.FIELD of the program in factor 1 or 2 fails in
      * the old runtime (it is looked for in the procedure only), so
      * the factors are literals
     PPA               B
     DPA               PI
     C                   EVALR     QD.V = 'pa'
     C                   MOVEL     'u'           QD.W
     C                   SUBST     'zz'          QL.W
     C     'p':'x'       XLATE     'pqqr'        QL.V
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
      * PF: MOVE 'f' over the right of QD.W and SUBST 'ff' over the
      * start of QD.V of the program, then returns 7 (literal factors,
      * as in PA)
     PPF               B
     DPF               PI             5  0
     C                   MOVE      'f'           QD.W
     C                   SUBST     'ff'          QD.V
     C                   RETURN    7
     PPF               E
     PNOP              B
     DNOP              PI
     PNOP              E
