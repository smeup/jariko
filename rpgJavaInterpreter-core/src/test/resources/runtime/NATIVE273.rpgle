      * NATIVE273: MOVE and MOVEL of figurative constants (*BLANKS,
      * *ZEROS, *HIVAL, *LOVAL, *ALL'x') into variables, fields of
      * data structures and fields of QUALIFIED data structures
      * (DS.FIELD), run by NativeRuntimeTest.figurativeConstantsMoved,
      * which expects the same output on both runtimes and checks that
      * no statement of the main program runs on the old runtime but
      * the CALLP of RP.
      * MOVE and MOVEL of a figurative constant ignore their kind
      * (right or left) and (P): the target gets the constant as EVAL
      * gives it (*BLANKS: blanks or zero, *ZEROS: zeros, *HIVAL: the
      * highest value, *LOVAL: the lowest number, blanks for a string,
      * *ALL'x': x repeated), but *ZEROS into a VARYING string gives
      * as many zeros as its current length (a VARYING field of a data
      * structure reads as its characters up to the last one that is
      * not a blank, at least one).
      *
      * RPG notes: fixed format, D = declarations (S = standalone
      * variable; 6 = a string of 6 characters, 7 2 = a number of 7
      * digits, 2 of them decimal; VARYING = a string whose length
      * changes; DS = data structure, the lines under it its fields;
      * QUALIFIED = its fields are named DS.FIELD), C = code. EVAL =
      * assignment; MOVE = factor 2 written over the right of the
      * result, MOVEL over its left; (P) = blanks first. + of strings
      * joins them; %CHAR = number as text (no leading zeros: .00);
      * %LEN = length; DO = counted loop; DSPLY = displayed output
      * (what the test checks); SETON LR = end. P ... B and P ... E =
      * start and end of a procedure (PR = its prototype, PI = its
      * interface; CALLP = call; RETURN = the value of the procedure).
     DS                S              6
     DV                S              6    VARYING
     DN                S              7  2
     DI                S              5  0
     DDF               DS
     D  F                             4
     D  FN                            5  2
     D  FV                            5    VARYING
     DQD               DS                  QUALIFIED
     D  S                             4
     D  N                             5  2
     D  V                             6    VARYING
     DR                S             80    VARYING
     DJ                S              5  0
     DPA               PR
     DRP               PR
     DNC               PR             5  0
     DPF               PR             5  0
     DPL               PR
     DNOP              PR
      * In a loop (the second pass gives the same results), into the
      * variables: MOVE *BLANKS into S 'abc': 6 blanks; MOVEL(P)
      * *ALL'ab' into S: 'ababab'; *ZEROS into V 'abc': '000', into V
      * '': ''; *HIVAL into I: 99999; *ALL'k' into V 'ab': 'kkkkkk'
      * (only *ZEROS keeps the length); *ALL'1' into N: 11111.11;
      * *BLANKS into N: .00; *LOVAL into I: -99999. Expected:
      * [      ][ababab][000][]99999[kkkkkk] 11111.11 .00 -99999
     C                   DO        2
     C                   EVAL      S = 'abc'
     C                   EVAL      V = 'abc'
     C                   EVAL      N = 1.5
     C                   EVAL      I = 3
     C                   MOVE      *BLANKS       S
     C                   EVAL      R = '[' + S + ']'
     C                   MOVEL(P)  *ALL'ab'      S
     C                   MOVE      *ZEROS        V
     C                   EVAL      R = R + '[' + S + '][' + V + ']'
     C                   EVAL      V = ''
     C                   MOVEL     *ZEROS        V
     C                   MOVEL     *HIVAL        I
     C                   EVAL      R = R + '[' + V + ']' + %CHAR(I)
     C                   EVAL      V = 'ab'
     C                   MOVE      *ALL'k'       V
     C                   EVAL      R = R + '[' + V + ']'
     C                   MOVE      *ALL'1'       N
     C                   EVAL      R = R + ' ' + %CHAR(N)
     C                   MOVEL     *BLANKS       N
     C                   EVAL      R = R + ' ' + %CHAR(N)
     C                   MOVE(P)   *LOVAL        I
     C                   EVAL      R = R + ' ' + %CHAR(I)
     C                   ENDDO
     C     R             DSPLY
      * Into the fields of DF: *ZEROS into F: '0000'; *ZEROS into FV
      * '': it reads as 1 character, '0'; into FV 'ab  ': '00';
      * *HIVAL into FN: 999.99; *LOVAL into FN: -999.99; *ALL'x' into
      * F: 'xxxx'. Expected: [0000][0][00]999.99 -999.99 [xxxx]
     C                   EVAL      FV = ''
     C                   MOVE      *ZEROS        F
     C                   MOVE      *ZEROS        FV
     C                   EVAL      R = '[' + F + '][' + FV + ']'
     C                   EVAL      FV = 'ab  '
     C                   MOVEL     *ZEROS        FV
     C                   MOVE      *HIVAL        FN
     C                   EVAL      R = R + '[' + FV + ']' + %CHAR(FN)
     C                   MOVEL(P)  *LOVAL        FN
     C                   MOVE      *ALL'x'       F
     C                   EVAL      R = R + ' ' + %CHAR(FN) + ' [' + F + ']'
     C     R             DSPLY
      * Into the fields of QD: *ZEROS into QD.S: '0000', into QD.N:
      * .00, into QD.V 'abcd': '0000'; *BLANKS into QD.V: 6 blanks
      * (reads as 1); *HIVAL into QD.N: 999.99; *LOVAL into QD.S:
      * 4 blanks; MOVEL(P) *ALL'qr' into QD.V: 'qrqrqr'. Expected:
      * [0000].00[0000][ ]999.99[    ][qrqrqr]
     C                   EVAL      QD.N = 7
     C                   EVAL      QD.V = 'abcd'
     C                   MOVE      *ZEROS        QD.S
     C                   MOVEL     *ZEROS        QD.N
     C                   MOVE      *ZEROS        QD.V
     C                   EVAL      R = '[' + QD.S + ']' + %CHAR(QD.N)
     C                             + '[' + QD.V + ']'
     C                   MOVE      *BLANKS       QD.V
     C                   MOVE      *HIVAL        QD.N
     C                   MOVEL     *LOVAL        QD.S
     C                   EVAL      R = R + '[' + QD.V + ']' + %CHAR(QD.N)
     C                             + '[' + QD.S + ']'
     C                   MOVEL(P)  *ALL'qr'      QD.V
     C                   EVAL      R = R + '[' + QD.V + ']'
     C     R             DSPLY
      * PA, called from the main program, writes the variables and
      * fields of the program: S 'pa' gets *BLANKS, V 'pa' *ZEROS
      * ('00'), N *HIVAL (99999.99), F *ALL'z' ('zzzz'), QD.N *LOVAL
      * (-999.99). Expected: [      ][00]99999.99[zzzz]-999.99
     C                   EVAL      S = 'pa'
     C                   EVAL      V = 'pa'
     C                   CALLP     PA()
     C                   EXSR      SH
     C     R             DSPLY
      * RP, which has its own S, V and N, calls PA: PA still writes the
      * variables of the program (V set to 'rpv' first: '000'); R gets
      * RP's own S, V and N. Expected:
      * rp |rp|1.0/[      ][000]99999.99[zzzz]-999.99
     C                   EVAL      V = 'rpv'
     C                   CALLP     RP()
     C                   EVAL      J = 0
     C                   EXSR      SH2
     C     R             DSPLY
      * NC, which has its own S, V and N too, calls PF (in an
      * expression): PF writes *ALL'n' into S ('nnnnnn'), *ZEROS into
      * V ('000' from 'ncv') and *LOVAL into N (-99999.99), then
      * returns 7; NC returns 7. Expected:
      * nc |nc|2.0/7/[nnnnnn][000]-99999.99[zzzz]-999.99
     C                   EVAL      V = 'ncv'
     C                   EVAL      J = NC()
     C                   EXSR      SH2
     C     R             DSPLY
      * PL: into its own locals. Expected: [   ][0000]99.9[kkk]
     C                   CALLP     PL()
     C     R             DSPLY
     C                   SETON                                        LR
      * SH: R gets S, V between [ ], N, F between [ ] and QD.N
     C     SH            BEGSR
     C                   EVAL      R = '[' + S + '][' + V + ']' + %CHAR(N)
     C                             + '[' + F + ']' + %CHAR(QD.N)
     C                   ENDSR
      * SH2: what the procedure left in R, a /, J and a / when J is
      * not 0, then SH's text (a blank added at the end of R would be
      * lost: the old runtime drops it from a VARYING, issue #896)
     C     SH2           BEGSR
     C                   EVAL      R = R + '/'
     C                   IF        J <> 0
     C                   EVAL      R = R + %CHAR(J) + '/'
     C                   ENDIF
     C                   EVAL      R = R + '[' + S + '][' + V + ']'
     C                             + %CHAR(N) + '[' + F + ']' + %CHAR(QD.N)
     C                   ENDSR
      * PA: MOVE and MOVEL of figurative constants into S, V, N, F and
      * QD.N of the program
     PPA               B
     DPA               PI
     C                   MOVE      *BLANKS       S
     C                   MOVEL     *ZEROS        V
     C                   MOVE      *HIVAL        N
     C                   MOVE(P)   *ALL'z'       F
     C                   MOVEL     *LOVAL        QD.N
     PPA               E
      * RP: its own S, V and N, then PA; R gets RP's S, V and N. NOP,
      * called by CALLP, only makes RP run on the old runtime
     PRP               B
     DRP               PI
     DS                S              3    INZ('rp')
     DV                S              4    VARYING INZ('rp')
     DN                S              3  1 INZ(1)
     C                   CALLP     PA()
     C                   EVAL      R = S + '|' + V + '|' + %CHAR(N)
     C                   CALLP     NOP()
     PRP               E
      * NC: its own S, V and N, then PF in an expression; R gets NC's
      * S, V and N
     PNC               B
     DNC               PI             5  0
     DS                S              3    INZ('nc')
     DV                S              4    VARYING INZ('nc')
     DN                S              3  1 INZ(2)
     DX                S              5  0
     C                   EVAL      X = PF()
     C                   EVAL      R = S + '|' + V + '|' + %CHAR(N)
     C                   RETURN    X
     PNC               E
      * PF: figurative constants into S, V and N of the program, then
      * returns 7
     PPF               B
     DPF               PI             5  0
     C                   MOVEL     *ALL'n'       S
     C                   MOVE      *ZEROS        V
     C                   MOVE      *LOVAL        N
     C                   RETURN    7
     PPF               E
      * PL: figurative constants into its own S (3), V (4, VARYING,
      * 'abcd') and N (3 1): *BLANKS, *ZEROS ('0000'), *HIVAL (99.9),
      * then *ALL'k' into S; R gets them
     PPL               B
     DPL               PI
     DS                S              3
     DV                S              4    VARYING
     DN                S              3  1
     C                   EVAL      V = 'abcd'
     C                   MOVE      *BLANKS       S
     C                   MOVE      *ZEROS        V
     C                   MOVEL     *HIVAL        N
     C                   EVAL      R = '[' + S + '][' + V + ']' + %CHAR(N)
     C                   MOVEL(P)  *ALL'k'       S
     C                   EVAL      R = R + '[' + S + ']'
     PPL               E
     PNOP              B
     DNOP              PI
     PNOP              E
