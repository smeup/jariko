      * NATIVE275: MOVE and MOVEL of figurative constants (*BLANKS,
      * *ZEROS, *HIVAL, *LOVAL, *ALL'x') into whole arrays and into
      * array elements, run by
      * NativeRuntimeTest.figurativeConstantsMovedIntoArrays, which
      * expects the same output on both runtimes and checks that no
      * statement of the main program runs on the old runtime (the
      * CALLP of RP does when the test keeps RP's CALLP of NOP there).
      * The old runtime assigns the constant to a whole array as it
      * is (every element gets it) and to an element as EVAL does, but
      * into a VARYING element a constant fills only the current
      * length of the element (jariko issue 1001).
      *
      * RPG notes: fixed format, D = declarations (S = standalone
      * variable; DIM(3) = an array of 3 elements, ARR(I) its element
      * I, from 1; 4 = a string of 4 characters, 5 2 = a number of 5
      * digits, 2 of them decimal; VARYING = a string whose length
      * changes; DS = data structure, the lines under it its fields),
      * C = code. EVAL = assignment; MOVE = factor 2 written over the
      * right of the result, MOVEL over its left; (P) = blanks first.
      * + of strings joins them; %CHAR = number as text (no leading
      * zeros: .00); DO = counted loop; EXSR = run a subroutine
      * (BEGSR ... ENDSR); DSPLY = displayed output (what the test
      * checks); SETON LR = end. P ... B and P ... E = start and end
      * of a procedure (PR = its prototype, PI = its interface;
      * CALLP = call; RETURN = the value of the procedure).
     DSA               S              4    DIM(3)
     DNA               S              5  2 DIM(3)
     DVA               S              6    VARYING DIM(3)
     DDF               DS
     D  DS                            3    DIM(3)
     D  DN                            3  1 DIM(3)
     DR                S            200    VARYING
     DI                S              5  0
     DJ                S              5  0
     DRP               PR
     DNC               PR             5  0
     DPF               PR             5  0
     DPA               PR
     DNOP              PR
      * In a loop (the second pass gives the same results): the
      * arrays get values (SET), then MOVE *BLANKS into SA: blanks,
      * into NA: .00; *ALL'xy' into SA(1) and SA(3): 'xyxy'; *HIVAL
      * into NA: 999.99; *ZEROS into VA(I), I = 2, 'abc': '000';
      * *ALL'k' into VA(1) 'a': 'k' (the element keeps its
      * length); *LOVAL into NA(3): -999.99; *BLANKS into SA(I):
      * blanks; *ZEROS into VA(3) '': ''. Expected (on one line):
      * [a|abc|][    |    |    ] .00 .00 .00/[a|abc|][xyxy|    |xyxy]
      * 999.99 999.99 999.99/[k|000|][xyxy|    |xyxy] 999.99
      * 999.99 -999.99
     C                   DO        2
     C                   EVAL      R = ''
     C                   EXSR      SET
     C                   MOVE      *BLANKS       SA
     C                   MOVE      *BLANKS       NA
     C                   EXSR      SHOW
     C                   EVAL      R = R + '/'
     C                   MOVE      *ALL'xy'      SA(1)
     C                   MOVEL(P)  *ALL'xy'      SA(3)
     C                   MOVEL     *HIVAL        NA
     C                   EXSR      SHOW
     C                   EVAL      R = R + '/'
     C                   EVAL      I = 2
     C                   MOVE      *ZEROS        VA(I)
     C                   MOVEL     *ALL'k'       VA(1)
     C                   MOVE(P)   *LOVAL        NA(3)
     C                   MOVE      *BLANKS       SA(I)
     C                   MOVE      *ZEROS        VA(3)
     C                   EXSR      SHOW
     C                   ENDDO
     C     R             DSPLY
      * Whole arrays: *HIVAL into SA (compared with *HIVAL, its
      * characters are not shown), *LOVAL into NA: -999.99 each.
      * Expected: H -999.99 -999.99
     C                   EXSR      SET
     C                   MOVE      *HIVAL        SA
     C                   EVAL      R = ''
     C                   IF        SA(2) = *HIVAL
     C                   EVAL      R = 'H'
     C                   ENDIF
     C                   MOVEL     *LOVAL        NA
     C                   EVAL      R = R + ' ' + %CHAR(NA(1)) + ' '
     C                             + %CHAR(NA(3))
     C     R             DSPLY
      * The array fields of DF: *HIVAL into DN: 99.9 each; *ZEROS
      * into DS(1) and DS(3): '000'; *BLANKS into DS(2): blanks;
      * *ALL'7' into DN(I), I = 1: 77.7; *LOVAL into DN(3): -99.9.
      * Expected:
      * [000|   |000] 77.7 99.9 -99.9
     C                   MOVEL     *HIVAL        DN
     C                   MOVE      *ZEROS        DS(1)
     C                   MOVEL     *ZEROS        DS(3)
     C                   MOVE      *BLANKS       DS(2)
     C                   EVAL      I = 1
     C                   MOVE      *ALL'7'       DN(I)
     C                   MOVE      *LOVAL        DN(3)
     C                   EXSR      SHOWDF
     C     R             DSPLY
      * RP, which has its own SA and I, calls PA (natively, or from
      * the old runtime in the test that keeps RP there): PA writes in
      * arrays of the program (*BLANKS into SA, *ZEROS into VA(I), I = 2,
      * 'abc': '000', *HIVAL into NA(I)). R gets RP's own SA(1) and I
      * first. Expected:
      * rp 3/[a|000|][    |    |    ] 1.00 999.99 3.00
     C                   EXSR      SET
     C                   EVAL      I = 2
     C                   CALLP     RP()
     C                   EVAL      R = R + '/'
     C                   EXSR      SHOW
     C     R             DSPLY
      * NC, which has its own SA (a string) and I too, calls PF (in an
      * expression, so natively): PF moves *ALL'n' into SA(I) of the
      * program, I = 2, and *ZEROS into VA(I), 'abc': '000', then
      * returns 7. Expected:
      * nc 1/7/[a|000|][abcd|nnnn|ijkl] 1.00 2.00 3.00
     C                   EXSR      SET
     C                   EVAL      I = 2
     C                   EVAL      J = NC()
     C                   EVAL      R = R + '/' + %CHAR(J) + '/'
     C                   EXSR      SHOW
     C     R             DSPLY
     C                   SETON                                        LR
      * SET: the arrays get values: SA 'abcd' 'efgh' 'ijkl', NA 1 2 3,
      * VA 'a' 'abc' ''
     C     SET           BEGSR
     C                   EVAL      SA(1) = 'abcd'
     C                   EVAL      SA(2) = 'efgh'
     C                   EVAL      SA(3) = 'ijkl'
     C                   EVAL      NA(1) = 1
     C                   EVAL      NA(2) = 2
     C                   EVAL      NA(3) = 3
     C                   EVAL      VA(1) = 'a'
     C                   EVAL      VA(2) = 'abc'
     C                   EVAL      VA(3) = ''
     C                   ENDSR
      * SHOW: R gets VA and SA between [ ] and the elements of NA
     C     SHOW          BEGSR
     C                   EVAL      R = R + '[' + VA(1) + '|' + VA(2)
     C                             + '|' + VA(3) + ']'
     C                   EVAL      R = R + '[' + SA(1) + '|' + SA(2)
     C                             + '|' + SA(3) + '] ' + %CHAR(NA(1))
     C                             + ' ' + %CHAR(NA(2)) + ' '
     C                             + %CHAR(NA(3))
     C                   ENDSR
      * SHOWDF: R gets DS between [ ] and the elements of DN
     C     SHOWDF        BEGSR
     C                   EVAL      R = '[' + DS(1) + '|' + DS(2) + '|'
     C                             + DS(3) + '] ' + %CHAR(DN(1)) + ' '
     C                             + %CHAR(DN(2)) + ' ' + %CHAR(DN(3))
     C                   ENDSR
      * PA: figurative constants into SA, VA(I) and NA(I) of the
      * program
     PPA               B
     DPA               PI
     C                   MOVE      *BLANKS       SA
     C                   MOVEL     *ZEROS        VA(I)
     C                   MOVE      *HIVAL        NA(I)
     PPA               E
      * RP: its own SA and I, then PA; R gets RP's SA(1) and I. RP runs
      * natively (an array with INZ), on the old runtime if NOP is kept
     PRP               B
     DRP               PI
     DSA               S              2    DIM(3) INZ('rp')
     DI                S              5  0 INZ(3)
     C                   CALLP     PA()
     C                   EVAL      R = SA(1) + ' ' + %CHAR(I)
     C                   CALLP     NOP()
     PRP               E
      * NC: its own SA (a string, not an array: an array a procedure
      * declares would keep NC on the old runtime) and I, then PF in
      * an expression; R gets NC's SA and I
     PNC               B
     DNC               PI             5  0
     DSA               S              2    INZ('nc')
     DI                S              5  0 INZ(1)
     DX                S              5  0
     C                   EVAL      X = PF()
     C                   EVAL      R = SA + ' ' + %CHAR(I)
     C                   RETURN    X
     PNC               E
      * PF: figurative constants into SA(I) and VA(I) of the program,
      * then returns 7
     PPF               B
     DPF               PI             5  0
     C                   MOVEL     *ALL'n'       SA(I)
     C                   MOVE      *ZEROS        VA(I)
     C                   RETURN    7
     PPF               E
     PNOP              B
     DNOP              PI
     PNOP              E
