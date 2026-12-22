      * NATIVE280: EVAL of figurative constants (*BLANKS, *ZEROS,
      * *HIVAL, *LOVAL, *ALL'x') into array elements, run by
      * NativeRuntimeTest.figurativeConstantsEvaluatedIntoElements,
      * which expects the same output on both runtimes and checks that
      * no statement of the main program runs on the old runtime (the
      * CALLP of RP does when the test keeps RP's CALLP of NOP there).
      * The old runtime coerces the constant to the element: unlike
      * MOVE, *ZEROS into a VARYING element does not keep the current
      * length of the element. *LOVAL into a string gives x'00' in
      * every position (issue #959, as on IBM i).
      *
      * RPG notes: fixed format, D = declarations (S = standalone
      * variable; DIM(3) = an array of 3 elements, ARR(I) its element
      * I, from 1; 4 = a string of 4 characters, 5 2 = a number of 5
      * digits, 2 of them decimal; VARYING = a string whose length
      * changes; DS = data structure, the lines under it its fields),
      * C = code. EVAL = assignment ((H) = rounded, which changes
      * nothing here). + of strings joins them; %CHAR = number as
      * text (no leading zeros: .00); %LEN = length; DO = counted
      * loop; EXSR = run a subroutine (BEGSR ... ENDSR); DSPLY =
      * displayed output (what the test checks); SETON LR = end.
      * P ... B and P ... E = start and end of a procedure (PR = its
      * prototype, PI = its interface; CALLP = call; RETURN = the
      * value of the procedure).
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
      * arrays get values (SET), then *BLANKS into SA(1) and NA(1),
      * *ALL'xy' into SA(3), *HIVAL into NA(2), *ZEROS into VA(I),
      * I = 2, and NA(3), *ALL'k' into VA(1), *LOVAL into SA(2) and
      * VA(3) (x'00'); VA is shown with the length of its elements.
     C                   DO        2
     C                   EVAL      R = ''
     C                   EXSR      SET
     C                   EVAL      SA(1) = *BLANKS
     C                   EVAL      NA(1) = *BLANKS
     C                   EVAL      SA(3) = *ALL'xy'
     C                   EVAL(H)   NA(2) = *HIVAL
     C                   EVAL      I = 2
     C                   EVAL      VA(I) = *ZEROS
     C                   EVAL      NA(3) = *ZEROS
     C                   EVAL      VA(1) = *ALL'k'
     C                   EVAL      SA(2) = *LOVAL
     C                   EVAL      VA(3) = *LOVAL
     C                   EXSR      SHOW
     C                   ENDDO
     C     R             DSPLY
      * *LOVAL into NA(I), I = 1, *HIVAL into SA(3) (compared with
      * *HIVAL, its characters are not shown), *ALL'5' into NA(2),
      * *BLANKS into VA(2).
     C                   EXSR      SET
     C                   EVAL      I = 1
     C                   EVAL      NA(I) = *LOVAL
     C                   EVAL      SA(3) = *HIVAL
     C                   EVAL      NA(2) = *ALL'5'
     C                   EVAL      VA(2) = *BLANKS
     C                   EVAL      R = ''
     C                   IF        SA(3) = *HIVAL
     C                   EVAL      R = 'H'
     C                   ENDIF
     C                   EVAL      R = R + ' ' + %CHAR(NA(1)) + ' '
     C                             + %CHAR(NA(2)) + ' '
     C                             + %CHAR(%LEN(VA(2)))
     C     R             DSPLY
      * The array fields of DF: *HIVAL into DN(1), *ZEROS into DS(1)
      * and DN(2), *BLANKS into DS(2), *ALL'ab' into DS(I), I = 3,
      * *LOVAL into DN(I).
     C                   EVAL      DS(2) = 'qqq'
     C                   EVAL      DN(I) = 1
     C                   EVAL      DN(1) = *HIVAL
     C                   EVAL      DS(1) = *ZEROS
     C                   EVAL      DN(2) = *ZEROS
     C                   EVAL      DS(2) = *BLANKS
     C                   EVAL      I = 3
     C                   EVAL      DS(I) = *ALL'ab'
     C                   EVAL      DN(I) = *LOVAL
     C                   EXSR      SHOWDF
     C     R             DSPLY
      * RP, which has its own SA and I, calls PA (natively, or from
      * the old runtime in the test that keeps RP there): PA writes in
      * arrays of the program (*BLANKS into SA(1), *ZEROS into VA(I), I = 2,
      * *HIVAL into NA(I)). R gets RP's own SA(1) and I first.
     C                   EXSR      SET
     C                   EVAL      I = 2
     C                   CALLP     RP()
     C                   EVAL      R = R + '/'
     C                   EXSR      SHOW
     C     R             DSPLY
      * NC, which has its own SA (a string) and I too, calls PF (in an
      * expression, so natively): PF evaluates *ALL'n' into SA(I) of
      * the program, I = 2, *ZEROS into VA(I) and *LOVAL into DN(I),
      * then returns 7.
     C                   EXSR      SET
     C                   EVAL      I = 2
     C                   EVAL      J = NC()
     C                   EVAL      R = R + '/' + %CHAR(J) + '/'
     C                   EXSR      SHOW
     C                   EVAL      R = R + ' ' + %CHAR(DN(2))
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
      * SHOW: R gets VA and SA between [ ], the lengths of VA and the
      * elements of NA
     C     SHOW          BEGSR
     C                   EVAL      R = R + '[' + VA(1) + '|' + VA(2)
     C                             + '|' + VA(3) + ']'
     C                   EVAL      R = R + %CHAR(%LEN(VA(1))) + ' '
     C                             + %CHAR(%LEN(VA(2))) + ' '
     C                             + %CHAR(%LEN(VA(3)))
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
      * PA: figurative constants into SA(1), VA(I) and NA(I) of the
      * program
     PPA               B
     DPA               PI
     C                   EVAL      SA(1) = *BLANKS
     C                   EVAL      VA(I) = *ZEROS
     C                   EVAL      NA(I) = *HIVAL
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
      * PF: figurative constants into SA(I), VA(I) and DN(I) of the
      * program, then returns 7
     PPF               B
     DPF               PI             5  0
     C                   EVAL      SA(I) = *ALL'n'
     C                   EVAL      VA(I) = *ZEROS
     C                   EVAL      DN(I) = *LOVAL
     C                   RETURN    7
     PPF               E
     PNOP              B
     DNOP              PI
     PNOP              E
