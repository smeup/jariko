      * NATIVE203: EVAL into elements of string arrays (fixed-length and
      * VARYING) whose index reads numbers the old runtime holds, or has
      * decimals, natively. P, N, Q and I are named by a statement left
      * to the old runtime in the loop (the one with %SQRT, which
      * NativeRuntimeTest.stringElementEvalWithIndexOfOldNumbers keeps
      * there), so the native runtime keeps no copy of them and reads
      * them where the old runtime keeps them. The old runtime reads an
      * index by its integer part (3.75 is 3, -1.5 is -1), as it does D,
      * a number with decimals the native runtime holds, and L, a local
      * of the procedure PR. The test checks the same output on both
      * runtimes and that no statement is handed to the old runtime but
      * the one with %SQRT (values in the test).
      *
      * RPG notes: see NATIVE168 and NATIVE183; DIM(8): an array of 8
      * elements, S(I) its element I (from 1); VARYING: a string whose
      * length changes; PR is a procedure (see NATIVE143).
     DP                S              7  2 INZ(3.75)
     DN                S             10I 0 INZ(-2)
     DQ                S              5  3 INZ(-1.5)
     DI                S              9  0 INZ(1)
     DD                S              5  2 INZ(1.60)
     DS                S              4    DIM(8)
     DV                S              6    DIM(8) VARYING
     DJ                S              9  0
     DK                S              9  0
     DR                S            200    VARYING
     DPR               PR
     DpN                              5  2 VALUE
     C     1             DO        2             K
      * S(I + 4) (index 5, then 6): 'I' and K; S(P) (3, then 4): 'P'
      * and K; S(N * -1) (2, then 3): 'N' and K; S(D) (1): 'D', cut to
      * 4 characters; V(Q * -1 + 4) (5, then 2): 'Q' and K; V(I + 2)
      * (3, then 4): a value longer than 6 characters, cut
     C                   EVAL      S(I + 4) = 'I' + %CHAR(K)
     C                   EVAL      S(P) = 'P' + %CHAR(K)
     C                   EVAL      S(N * -1) = 'N' + %CHAR(K)
     C                   EVAL      S(D) = 'DDDDDD'
     C                   EVAL      V(Q * -1 + 4) = 'Q' + %CHAR(K)
     C                   EVAL      V(I + 2) = 'LONGER' + %CHAR(K)
      * PR writes S(7) and V(7), then S(8) and V(8): its indexes have
      * decimals
     C                   CALLP     PR(K + 5.99)
     C                   EVAL      R = %CHAR(K) + ':'
     C     1             DO        8             J
     C                   EVAL      R = R + S(J) + '/' + V(J) + ','
     C                   ENDDO
     C     R             DSPLY
      * P raised by 0.5, N lowered by 1, Q negated
     C                   EVAL      P += 0.5
     C                   EVAL      N -= 1
     C                   EVAL      Q *= -1
      * Left to the old runtime by the test: it names P, N, Q and I
     C                   EVAL      I = %SQRT(I * I) + 1 + N * 0 + Q * 0 + P * 0
     C                   ENDDO
     C                   SETON                                        LR
      * PR(n): element n (its integer part) of S and of V set to 'L'
      * and the index read in the local L, n + 0.5
     PPR               B
     DPR               PI
     DpN                              5  2 VALUE
     DL                S              5  2
     C                   EVAL      L = pN + 0.5
     C                   EVAL      S(pN) = 'L' + %CHAR(L)
     C                   EVAL      V(L) = 'L' + %CHAR(L)
     PPR               E
