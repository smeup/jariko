      * NATIVE182: conditions and comparisons that read numbers the old
      * runtime holds, natively. P, N, Q and I are named by a statement left
      * to the old runtime in the loop (the one with %SQRT, which NativeRun-
      * timeTest.conditionsOnNumbersTheOldRuntimeHolds keeps there), so the
      * native runtime keeps no copy of them and reads them where the old
      * runtime keeps them. They are compared by IF, SELECT/WHEN, IFxx with
      * ANDxx, COMP, CABxx, DOWxx and DOU, with decimals and negative
      * values. Each test that holds adds a letter to R; the test checks the
      * same output on both runtimes and that no statement is handed to the
      * old runtime but the one with %SQRT (values in the test).
      *
      * RPG notes: see NATIVE168; 10I 0: integer; IFGE/ANDLT: IF with the
      * factors compared (GE: >=, LT: <); COMP sets indicator 50 when factor
      * 1 is higher, 51 when lower, 52 when equal; CABGT jumps to the label
      * in its result when factor 1 is higher; DOWLT loops while factor 1 is
      * lower; *INxx is indicator xx; EXSR runs a subroutine (BEGSR to
      * ENDSR). = compares a number with decimals and an integer by value
      * (issue #895), so I = P below is false: 7 is not 7.50.
     DP                S              7  2 INZ(7.50)
     DN                S             10I 0 INZ(-4)
     DQ                S              5  3 INZ(-0.375)
     DI                S              9  0 INZ(7)
     DJ                S              9  0
     DK                S              9  0
     DR                S             80    VARYING
     C     1             DO        3             K
     C                   EVAL      R = %CHAR(K) + ':'
      * A: a number with decimals greater than an integer
     C                   IF        P > I
     C                   EVAL      R = R + 'A'
     C                   ENDIF
      * B: equal integer parts, not equal values (see the RPG notes)
     C                   IF        I = P
     C                   EVAL      R = R + 'B'
     C                   ENDIF
      * C: different from a negative literal and below zero
     C                   IF        N <> -4 AND Q < 0
     C                   EVAL      R = R + 'C'
     C                   ENDIF
      * D: an expression of numbers the old runtime holds
     C                   IF        P * 2 + N >= I
     C                   EVAL      R = R + 'D'
     C                   ENDIF
      * E when N * -1 <= K, else F
     C                   SELECT
     C                   WHEN      N * -1 <= K
     C                   EVAL      R = R + 'E'
     C                   OTHER
     C                   EVAL      R = R + 'F'
     C                   ENDSL
      * G: P >= I and Q < 0, in fixed format
     C     P             IFGE      I
     C     Q             ANDLT     0
     C                   EVAL      R = R + 'G'
     C                   ENDIF
      * H, L or E: N compared to K by COMP (indicators 50, 51, 52)
     C     N             COMP      K                                  505152
     C                   IF        *IN50
     C                   EVAL      R = R + 'H'
     C                   ENDIF
     C                   IF        *IN51
     C                   EVAL      R = R + 'L'
     C                   ENDIF
     C                   IF        *IN52
     C                   EVAL      R = R + 'E'
     C                   ENDIF
      * X unless Q > N (see subroutine CHKQ)
     C                   EXSR      CHKQ
      * J counted by 2 while below I, then by 3 until it reaches P
     C                   EVAL      J = 0
     C     J             DOWLT     I
     C                   EVAL      J += 2
     C                   ENDDO
     C                   DOU       J >= P
     C                   EVAL      J += 3
     C                   ENDDO
     C                   EVAL      R = R + ',' + %CHAR(J)
     C     R             DSPLY
      * P lowered by 0.25, N raised by K, Q doubled and negated
     C                   EVAL      P -= 0.25
     C                   EVAL      N += K
     C                   EVAL      Q *= -2
      * Left to the old runtime by the test: it names P, N, Q and I
     C                   EVAL      I = %SQRT(I * I) + N * 0 + Q * 0 + P * 0
     C                   ENDDO
     C                   SETON                                        LR
      * CHKQ: adds X to R unless Q > N, where CABGT jumps to the label of
      * ENDSR, which ends the subroutine
     C     CHKQ          BEGSR
     C     Q             CABGT     N             CHKQE
     C                   EVAL      R = R + 'X'
     C     CHKQE         ENDSR
