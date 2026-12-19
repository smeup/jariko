      * NATIVE183: DO limits and array indexes that read numbers the old
      * runtime holds, natively. P, N, Q and I are named by a statement left
      * to the old runtime in the loop (the one with %SQRT, which NativeRun-
      * timeTest.doLimitsAndIndexesOfNumbersTheOldRuntimeHolds keeps there),
      * so the native runtime keeps no copy of them and reads them where the
      * old runtime keeps them. The old runtime reads a DO limit and an
      * array index by their integer part (3.75 is 3, -1.5 is -1): the
      * counts of the DO loops and the elements read show it, with decimals
      * and negative values. A DO limited by D, a number with decimals the
      * native runtime holds, is read the same way. The test checks the same
      * output on both runtimes and that no statement is handed to the old
      * runtime but the one with %SQRT (values in the test).
      *
      * RPG notes: see NATIVE168; DIM(6): an array of 6 elements, A(I) its
      * element I (from 1); DO: factor 1 is the start (1 when empty),
      * factor 2 the limit (inclusive), the result the index variable, if
      * any.
     DP                S              7  2 INZ(3.75)
     DN                S             10I 0 INZ(-2)
     DQ                S              5  3 INZ(-1.5)
     DI                S              9  0 INZ(2)
     DD                S              5  2 INZ(2.60)
     DA                S              5  2 DIM(6)
     DS                S              3    DIM(6)
     DC                S              9  0
     DJ                S              9  0
     DK                S              9  0
     DR                S             80    VARYING
      * The arrays: A(J) = J * 1.25, S(J) = 'S' and J
     C     1             DO        6             J
     C                   EVAL      A(J) = J * 1.25
     C                   EVAL      S(J) = 'S' + %CHAR(J)
     C                   ENDDO
     C     1             DO        2             K
     C                   EVAL      R = %CHAR(K) + ':'
      * C counts the passes of a DO from Q to P (their integer parts)
     C                   EVAL      C = 0
     C     Q             DO        P
     C                   EVAL      C += 1
     C                   ENDDO
     C                   EVAL      R = R + %CHAR(C) + ','
      * The elements of S from 1 to I, by a DO with index J
     C     1             DO        I             J
     C                   EVAL      R = R + S(J)
     C                   ENDDO
      * Passes of a DO up to D (2.60: 2 passes) and up to N (none)
     C                   DO        D
     C                   EVAL      R = R + 'D'
     C                   ENDDO
     C                   DO        N
     C                   EVAL      R = R + 'N'
     C                   ENDDO
      * Elements whose index reads I, N, P and Q
     C                   EVAL      R = R + ',' + S(I + 1) + S(N * -1)
     C                   EVAL      R = R + ',' + %CHAR(A(I))
     C                   EVAL      R = R + ',' + %CHAR(A(P) + A(Q + 3))
     C                   EVAL      A(I) = A(N * -1) + P
     C                   EVAL      R = R + ',' + %CHAR(A(I))
     C     R             DSPLY
      * P raised by 0.5, N lowered by 1, Q negated
     C                   EVAL      P += 0.5
     C                   EVAL      N -= 1
     C                   EVAL      Q *= -1
      * Left to the old runtime by the test: it names P, N, Q and I
     C                   EVAL      I = %SQRT(I * I) + 1 + N * 0 + Q * 0 + P * 0
     C                   ENDDO
     C                   SETON                                        LR
