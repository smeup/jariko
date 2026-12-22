      * NATIVE278: MOVEA in procedures, into arrays and strings of the program,
      * run by NativeRuntimeTest.moveaInProcedures, which expects the same
      * output on both runtimes and checks that no statement of the main program
      * runs on the old runtime (but CALLP RP, when the test keeps CALLP inside
      * procedures there).
      *
      * RPG notes: fixed format, D = declarations (S = standalone
      * variable; DIM(4) = an array of 4 elements, AR(I) its element
      * I, from 1; 3 = a string of 3 characters, 5 2 = a number of 5
      * digits, 2 of them decimal; VARYING = a string whose length
      * changes), C = code. EVAL = assignment; MOVEA = factor 2 moved
      * over the result as one sequence of characters (or of
      * numbers), from the element given on; (P) = blanks first; + of
      * strings joins them; %CHAR = number as text; DO = counted
      * loop; EXSR = run a subroutine (BEGSR ... ENDSR); DSPLY =
      * displayed output (what the test checks); SETON LR = end. P
      * ... B and P ... E = start and end of a procedure (PR = its
      * prototype, PI = its interface; CALLP = call; RETURN = the
      * value of the procedure).
     DAR               S              3    DIM(4)
     DNA               S              5  2 DIM(3)
     DNB               S              5  2 DIM(3)
     DS                S             12
     DR                S            200    VARYING
     DI                S              5  0
     DJ                S              5  0
     DPF               PR             5  0
     DNC               PR             5  0
     DRP               PR
     DPA               PR
     DNOP              PR
      * PF, called in an expression (natively), moves S into AR, 'xy'
      * into AR from AR(I), I = 2, AR back into S, NB into NA, then
      * *BLANKS from AR(I) (only AR(I) on, issue #962). S is written
      * by the main program just before, AR, NA and S are read after.
     C                   EXSR      SET
     C                   EVAL      I = 2
     C                   EVAL      J = PF()
     C                   EVAL      R = %CHAR(J) + '/'
     C                   EXSR      SHOW
     C     R             DSPLY
      * NC, which has its own AR (a string, not an array: an array a
      * procedure declares would keep NC on the old runtime) and I,
      * calls PF in an expression; PF reaches AR and I of the
      * program, I = 3. R gets NC's AR and I first.
     C                   EXSR      SET
     C                   EVAL      I = 3
     C                   EVAL      J = NC()
     C                   EVAL      R = R + '/' + %CHAR(J) + '/'
     C                   EXSR      SHOW
     C     R             DSPLY
      * RP, which has its own AR and I, calls PA (natively, or from the old
      * runtime with the test hook), which moves S into AR of the program from
      * AR(I), I = 2. R gets RP's AR and I first.
     C                   EXSR      SET
     C                   EVAL      I = 2
     C                   CALLP     RP()
     C                   EVAL      R = R + '/'
     C                   EXSR      SHOW
     C     R             DSPLY
     C                   SETON                                        LR
      * SET: S gets 'ABCDEFGHIJKL', AR 'a' 'b' 'c' 'd', NB 1.25 2.50
      * 3.75, NA 0
     C     SET           BEGSR
     C                   EVAL      S = 'ABCDEFGHIJKL'
     C                   EVAL      AR(1) = 'a'
     C                   EVAL      AR(2) = 'b'
     C                   EVAL      AR(3) = 'c'
     C                   EVAL      AR(4) = 'd'
     C                   EVAL      NB(1) = 1.25
     C                   EVAL      NB(2) = 2.5
     C                   EVAL      NB(3) = 3.75
     C                   EVAL      NA(1) = 0
     C                   EVAL      NA(2) = 0
     C                   EVAL      NA(3) = 0
     C                   ENDSR
      * SHOW: R gets S, AR between [ ] and the elements of NA
     C     SHOW          BEGSR
     C                   EVAL      R = R + S + '[' + AR(1) + '|' + AR(2)
     C                             + '|' + AR(3) + '|' + AR(4) + '] '
     C                             + %CHAR(NA(1)) + ' ' + %CHAR(NA(2))
     C                             + ' ' + %CHAR(NA(3))
     C                   ENDSR
      * PF: MOVEA in a loop (a procedure without loops runs on the
      * old runtime) between arrays and strings of the program, then
      * returns the number of passes
     PPF               B
     DPF               PI             5  0
     DK                S              5  0
     C                   DO        2             K
     C                   MOVEA     S             AR
     C                   MOVEA     'xy'          AR(I)
     C                   MOVEA     AR            S
     C                   MOVEA     NB            NA
     C                   ENDDO
     C                   MOVEA     *BLANKS       AR(I)
     C                   RETURN    K
     PPF               E
      * NC: its own AR and I, then PF in an expression; R gets NC's
      * AR and I
     PNC               B
     DNC               PI             5  0
     DAR               S              3    INZ('nc')
     DI                S              5  0 INZ(1)
     DX                S              5  0
     DK                S              5  0
     C                   DO        1             K
     C                   EVAL      X = PF()
     C                   ENDDO
     C                   EVAL      R = AR + ' ' + %CHAR(I)
     C                   RETURN    X
     PNC               E
      * RP: its own AR and I, then PA; R gets RP's AR and I. NOP (by CALLP) does
      * nothing; RP runs on the old runtime only with the test hook
     PRP               B
     DRP               PI
     DAR               S              3    INZ('rp')
     DI                S              5  0 INZ(4)
     C                   CALLP     PA()
     C                   EVAL      R = AR + ' ' + %CHAR(I)
     C                   CALLP     NOP()
     PRP               E
      * PA: S moved into AR of the program from AR(I) of the program
     PPA               B
     DPA               PI
     DK                S              5  0
     C                   DO        2             K
     C                   MOVEA     S             AR(I)
     C                   ENDDO
     PPA               E
     PNOP              B
     DNOP              PI
     PNOP              E
