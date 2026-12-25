      * NATIVE185: DO loops whose index is a number the old runtime holds,
      * natively. P, N, Q, I and X are named by a statement left to the old
      * runtime in the loop (the one with %SQRT, which NativeRuntimeTest.-
      * doIndexOfANumberTheOldRuntimeHolds keeps there), so the native
      * runtime keeps no copy of them. As the old runtime does, the start
      * is assigned to the index (converted to its type: 3.75 into I is 3),
      * the index is compared with the limit by its integer part (X = 3.75
      * is 3, X = -0.5 is 0) and grows by 1 after each pass, ITER and LEAVE
      * included. The test checks the same output on both runtimes and
      * that no statement is handed to the old runtime but the one with
      * %SQRT (values in the test).
      *
      * RPG notes: see NATIVE168 and NATIVE183; IF/ENDIF: condition; ITER:
      * goes on with the next pass of the loop; LEAVE: leaves the loop.
     DP                S              7  2 INZ(3.75)
     DN                S             10I 0 INZ(-2)
     DQ                S              5  3 INZ(-1.5)
     DI                S              9  0
     DX                S              5  2
     DS                S              3    DIM(6)
     DC                S              9  0
     DJ                S              9  0
     DK                S              9  0
     DR                S             80    VARYING
      * The array: S(J) = 'S' and J
     C     1             DO        6             J
     C                   EVAL      S(J) = 'S' + %CHAR(J)
     C                   ENDDO
     C     1             DO        2             K
     C                   EVAL      R = %CHAR(K) + ':'
      * I from 2 to 5, the pass with I = 3 skipped by ITER
     C     2             DO        5             I
     C                   IF        I = 3
     C                   ITER
     C                   ENDIF
     C                   EVAL      R = R + S(I)
     C                   ENDDO
      * After the loop I is 6 (the first value beyond the limit)
     C                   IF        I = 6
     C                   EVAL      R = R + '=6'
     C                   ENDIF
      * X cleared: a statement the native runtime runs names X, so the
      * native runtime would keep a copy of it, but for the statement with
      * %SQRT (a DO index with decimals alone gives X no copy)
     C                   EVAL      X = 0
      * X from P (3.75, then 4.25) to 6, left by LEAVE beyond 5
     C     P             DO        6             X
     C                   IF        X > 5
     C                   LEAVE
     C                   ENDIF
     C                   EVAL      R = R + ',' + S(X)
     C                   ENDDO
      * X from Q (-1.5, then 1.5) to 1: C counts the passes
     C                   EVAL      C = 0
     C     Q             DO        1             X
     C                   EVAL      C += 1
     C                   ENDDO
     C                   EVAL      R = R + ',' + %CHAR(C)
      * I from P (3.75 is 3, then 4) to 4, and from N (-2, then -3) to 0
     C     P             DO        4             I
     C                   EVAL      R = R + ',' + S(I)
     C                   ENDDO
      * After the loop I is 5: P was converted to an integer
     C                   IF        I = 5
     C                   EVAL      R = R + '=5'
     C                   ENDIF
     C     N             DO        0             I
     C                   EVAL      R = R + '/' + S(I + 4)
     C                   ENDDO
     C     R             DSPLY
      * P raised by 0.5, N lowered by 1, Q negated
     C                   EVAL      P += 0.5
     C                   EVAL      N -= 1
     C                   EVAL      Q *= -1
      * Left to the old runtime by the test: it names P, N, Q, I and X
     C                   EVAL      I = %SQRT(I*I) + N*0 + Q*0 + P*0 + X*0
     C                   ENDDO
     C                   SETON                                        LR
