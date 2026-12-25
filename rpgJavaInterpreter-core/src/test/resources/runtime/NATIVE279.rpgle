      * NATIVE279: MOVEA in procedures, into and from fields of a data structure
      * of the program, run by NativeRuntimeTest.moveaOfFieldsInProcedures,
      * which expects the same output on both runtimes and checks that no
      * statement of the main program runs on the old runtime (but CALLP RP,
      * when the test keeps CALLP inside procedures there).
      *
      * RPG notes: see NATIVE278. Here DS is a data
      * structure (DS on the D line): its fields F1 (6
      * characters), FA (an array field of 3 elements of 2
      * characters) and FN (an array field of 2 numbers of
      * 5 digits, 2 decimal) follow each other in its
      * storage.
     DDS               DS
     DF1                              6
     DFA                              2    DIM(3)
     DFN                              5  2 DIM(2)
     DAR               S              3    DIM(4)
     DNB               S              5  2 DIM(2)
     DS                S             12
     DR                S            200    VARYING
     DI                S              5  0
     DJ                S              5  0
     DPF               PR             5  0
     DNC               PR             5  0
     DRP               PR
     DPA               PR
     DNOP              PR
      * PF, called in an expression (natively), moves S into F1, 'xy'
      * into FA, FA into AR, S into FA from FA(I), I = 2, NB into FN,
      * then *BLANKS into F1 when I is 3. S is written by the main
      * program just before, F1, FA, FN and AR are read after.
     C                   EXSR      SET
     C                   EVAL      I = 2
     C                   EVAL      J = PF()
     C                   EVAL      R = %CHAR(J) + '/'
     C                   EXSR      SHOW
     C     R             DSPLY
      * NC, which has its own F1 and I (strings and numbers, not
      * arrays: an array a procedure declares would keep NC on the
      * old runtime), calls PF in an expression; PF reaches F1 and I
      * of the program, I = 3. R gets NC's F1 and I first.
     C                   EXSR      SET
     C                   EVAL      I = 3
     C                   EVAL      J = NC()
     C                   EVAL      R = R + '/' + %CHAR(J) + '/'
     C                   EXSR      SHOW
     C     R             DSPLY
      * RP, which has its own DS and F1, calls PA (natively, or from the old
      * runtime with the test hook), which moves S into FA, then FA into F1 of
      * the program. R gets RP's DS and F1 first.
     C                   EXSR      SET
     C                   CALLP     RP()
     C                   EVAL      R = R + '/'
     C                   EXSR      SHOW
     C     R             DSPLY
     C                   SETON                                        LR
      * SET: S gets 'ABCDEFGHIJKL', F1 'f1', FA 'a' 'b' 'c', FN 0,
      * AR blank, NB 1.25 2.50
     C     SET           BEGSR
     C                   EVAL      S = 'ABCDEFGHIJKL'
     C                   EVAL      F1 = 'f1'
     C                   EVAL      FA(1) = 'a'
     C                   EVAL      FA(2) = 'b'
     C                   EVAL      FA(3) = 'c'
     C                   EVAL      FN(1) = 0
     C                   EVAL      FN(2) = 0
     C                   EVAL      AR(1) = ' '
     C                   EVAL      AR(2) = ' '
     C                   EVAL      AR(3) = ' '
     C                   EVAL      AR(4) = ' '
     C                   EVAL      NB(1) = 1.25
     C                   EVAL      NB(2) = 2.5
     C                   ENDSR
      * SHOW: R gets F1, FA and AR between [ ] and the elements of FN
     C     SHOW          BEGSR
     C                   EVAL      R = R + F1 + '[' + FA(1) + '|' + FA(2)
     C                             + '|' + FA(3) + '][' + AR(1) + '|'
     C                             + AR(2) + '|' + AR(3) + '|' + AR(4)
     C                             + '] ' + %CHAR(FN(1)) + ' '
     C                             + %CHAR(FN(2))
     C                   ENDSR
      * PF: MOVEA in a loop (a procedure without loops runs on the
      * old runtime) into and from fields of DS, then returns the
      * number of passes
     PPF               B
     DPF               PI             5  0
     DK                S              5  0
     C                   DO        2             K
     C                   MOVEA     S             F1
     C                   MOVEA     'xy'          FA
     C                   MOVEA     FA            AR
     C                   MOVEA     S             FA(I)
     C                   MOVEA     NB            FN
     C                   ENDDO
     C     I             IFEQ      3
     C                   MOVEA     *BLANKS       F1
     C                   ENDIF
     C                   RETURN    K
     PPF               E
      * NC: its own F1 and I, then PF in an expression; R gets NC's
      * F1 and I
     PNC               B
     DNC               PI             5  0
     DF1               S              6    INZ('nc')
     DI                S              5  0 INZ(1)
     DX                S              5  0
     DK                S              5  0
     C                   DO        1             K
     C                   EVAL      X = PF()
     C                   ENDDO
     C                   EVAL      R = F1 + ' ' + %CHAR(I)
     C                   RETURN    X
     PNC               E
      * RP: its own DS and F1, then PA; R gets RP's DS and F1. NOP (by CALLP)
      * does nothing; RP runs on the old runtime only with the test hook
     PRP               B
     DRP               PI
     DDS               S              4    INZ('rpds')
     DF1               S              3    INZ('rp1')
     C                   CALLP     PA()
     C                   EVAL      R = DS + ' ' + F1
     C                   CALLP     NOP()
     PRP               E
      * PA: S moved into FA, then FA into the program's F1
     PPA               B
     DPA               PI
     DK                S              5  0
     C                   DO        2             K
     C                   MOVEA     S             FA
     C                   MOVEA     FA            F1
     C                   ENDDO
     PPA               E
     PNOP              B
     DNOP              PI
     PNOP              E
