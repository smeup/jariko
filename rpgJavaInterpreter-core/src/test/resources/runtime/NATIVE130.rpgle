      * NATIVE130: ITER in DOWxx, DOUxx and DOW loops, run natively as
      * the old runtime runs it. Run by NativeRuntimeTest.iterInCompareLoops,
      * which expects the same output on both runtimes (expected values
      * in the comments) and checks that no statement goes to the old
      * runtime.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable; 3 0 = number of 3 digits; 30 VARYING = string of at
      * most 30 characters); C = code. A DOWxx F2 ... ENDDO loop (factor
      * 1 in columns 12-25) runs while "factor 1 xx factor 2" holds;
      * DOUxx runs its body at least once, then until it holds. xx is EQ,
      * NE, GT, GE, LT or LE. DO N J runs its body N times with J = 1..N;
      * FOR J = A TO B likewise; DOW COND runs while COND holds. ITER =
      * continue, LEAVE = break. In the old runtime an ITER in a DOWxx,
      * DOUxx, DOW or DOU loop goes on with that loop, as on IBM i: the
      * rest of the pass is skipped and its condition tested again.
      * EVAL = assignment, %CHAR = number as text, DSPLY = the output the
      * test asserts on, SETON LR = end of program.
     DI                S              3  0
     DJ                S              3  0
     DK                S              3  0
     DR                S             30    VARYING
      * 1. DOWLT in a DO: at I = 2 the ITER skips the rest of the pass,
      * so each J adds "1345". Expected: A1345B1345C1345
     C                   EVAL      R = ''
     C                   DO        3             J
     C                   EVAL      R = R + %SUBST('ABC':J:1)
     C                   EVAL      I = 0
     C     I             DOWLT     5
     C                   EVAL      I = I + 1
     C                   IF        I = 2
     C                   ITER
     C                   ENDIF
     C                   EVAL      R = R + %CHAR(I)
     C                   ENDDO
     C                   ENDDO
     C     R             DSPLY
      * 2. DOUGE in a FOR: the ITER at I = 3 skips the rest of the pass,
      * then the condition is tested. Expected: A1245B1245
     C                   EVAL      R = ''
     C                   FOR       J = 1 TO 2
     C                   EVAL      R = R + %SUBST('AB':J:1)
     C                   EVAL      I = 0
     C     I             DOUGE     5
     C                   EVAL      I = I + 1
     C                   IF        I = 3
     C                   ITER
     C                   ENDIF
     C                   EVAL      R = R + %CHAR(I)
     C                   ENDDO
     C                   ENDFOR
     C     R             DSPLY
      * 3. An ITER of a DO inside the DOWEQ is for that DO: the DOWEQ
      * goes on. K skips 2: each pass adds "13", then sets I to stop.
      * Expected: 1313
     C                   EVAL      R = ''
     C                   DO        2             J
     C                   EVAL      I = 0
     C     I             DOWEQ     0
     C                   DO        3             K
     C                   IF        K = 2
     C                   ITER
     C                   ENDIF
     C                   EVAL      R = R + %CHAR(K)
     C                   ENDDO
     C                   EVAL      I = 1
     C                   ENDDO
     C                   ENDDO
     C     R             DSPLY
      * 4. A DOUGE in a DOWLE in a DO: the ITER goes on with the DOUGE,
      * which ends when I reaches 2; then the DOWLE adds I and LEAVE
      * ends it. Expected: x2 x2 x2
     C                   EVAL      R = ''
     C                   DO        3             J
     C                   EVAL      R = R + ' x'
     C                   EVAL      I = 0
     C     I             DOWLE     9
     C     I             DOUGE     2
     C                   EVAL      I = I + 1
     C                   ITER
     C                   ENDDO
     C                   EVAL      R = R + %CHAR(I)
     C                   LEAVE
     C                   ENDDO
     C                   ENDDO
     C     R             DSPLY
      * 5. DOW (a free-form condition) behaves the same: the ITER at
      * I = 2 skips the rest of the pass. Expected: A1345B1345C1345
     C                   EVAL      R = ''
     C                   DO        3             J
     C                   EVAL      R = R + %SUBST('ABC':J:1)
     C                   EVAL      I = 0
     C                   DOW       I < 5
     C                   EVAL      I = I + 1
     C                   IF        I = 2
     C                   ITER
     C                   ENDIF
     C                   EVAL      R = R + %CHAR(I)
     C                   ENDDO
     C                   ENDDO
     C     R             DSPLY
     C                   SETON                                        LR
