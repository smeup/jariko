      * NATIVE335: runs of plain copies, EVAL X = Y between numbers with
      * the same decimals, which the native runtime runs as one statement
      * (CopyRun) when two or more follow each other in a block. Run by
      * NativeRuntimeTest.copyRuns, which expects the same output on both
      * runtimes (values in the comments), and by copyRunWithADelegatedCopy,
      * with the copies into DLG (part 6) left to the old runtime, which read
      * what the runs of copies before them wrote. The jumps come last: after
      * a GOTO, the rest of the main body runs one statement at a time.
      *
      * RPG notes: fixed format; D = declarations (S = standalone variable,
      * 10I 0 = integer, 7 2 = 7 digits with 2 decimals, 5 0 = 5 digits
      * without decimals, 20 = a string of 20 characters, VARYING = of
      * variable length); C = code. EVAL = assignment; %CHAR = number as
      * text; DO n = loop n times (n read again at each pass); DOU cond =
      * loop until cond, tested after each pass; FOR i = a TO b = counted
      * loop (b read again at each pass); IF/ENDIF = if; LEAVE = break;
      * ITER = continue; TAG = a label, GOTO label = jump there, CABLT a b
      * label = jump when a < b; EXSR/BEGSR...ENDSR = subroutine call and
      * definition; DSPLY = the output the test asserts on; SETON LR = end
      * of program.
     D X               S             10I 0
     D A               S             10I 0
     D B               S             10I 0
     D C               S             10I 0
     D E               S             10I 0
     D F               S             10I 0
     D T               S             10I 0
     D N               S             10I 0
     D LIM             S             10I 0
     D M               S             10I 0
     D I               S             10I 0
     D DLG             S             10I 0
     D DX              S              7  2
     D D1              S              7  2
     D D2              S              7  2
     D D3              S              7  2
     D P               S              5  0
     D Q               S             10I 0
     D S               S             20
     D R               S             60    VARYING
      * 1. 1000 passes of a loop: X counts, A, B and C copy it, a
      * string assignment splits the run, E and F copy C; DX grows by 1.25,
      * D1, D2 copy it, then (after another string assignment) D3 copies D2
      * and D1 copies D3 (a copy reading the one before it).
      * Expected: 1000 1000 1000 1000 1000 1000 (X, A, B, C, E, F) and
      * 1250.00 1250.00 1250.00 (D1, D2, D3)
     C                   EVAL      X = 0
     C                   EVAL      DX = 0
     C                   DOU       X = 1000
     C                   EVAL      X = X + 1
     C                   EVAL      A = X
     C                   EVAL      B = X
     C                   EVAL      C = X
     C                   EVAL      S = 'COPIES'
     C                   EVAL      E = C
     C                   EVAL      F = C
     C                   EVAL      DX = DX + 1.25
     C                   EVAL      D1 = DX
     C                   EVAL      D2 = DX
     C                   EVAL      S = 'DECIMALS'
     C                   EVAL      D3 = D2
     C                   EVAL      D1 = D3
     C                   ENDDO
     C                   EVAL      R = %CHAR(X)
     C                   EVAL      R = R + ' ' + %CHAR(A)
     C                   EVAL      R = R + ' ' + %CHAR(B)
     C                   EVAL      R = R + ' ' + %CHAR(C)
     C                   EVAL      R = R + ' ' + %CHAR(E)
     C                   EVAL      R = R + ' ' + %CHAR(F)
     C     R             DSPLY
     C                   EVAL      R = %CHAR(D1)
     C                   EVAL      R = R + ' ' + %CHAR(D2)
     C                   EVAL      R = R + ' ' + %CHAR(D3)
     C     R             DSPLY
      * 2. A swap through T, then a chain of copies: each copy reads what
      * the one before it wrote. A = 1, B = 2: after the swap A = 2, B = 1;
      * then C = A, E = C, F = E. Expected: 2 1 2 2 2
     C                   EVAL      A = 1
     C                   EVAL      B = 2
     C                   EVAL      T = A
     C                   EVAL      A = B
     C                   EVAL      B = T
     C                   EVAL      C = A
     C                   EVAL      E = C
     C                   EVAL      F = E
     C                   EVAL      R = %CHAR(A)
     C                   EVAL      R = R + ' ' + %CHAR(B)
     C                   EVAL      R = R + ' ' + %CHAR(C)
     C                   EVAL      R = R + ' ' + %CHAR(E)
     C                   EVAL      R = R + ' ' + %CHAR(F)
     C     R             DSPLY
      * 3. A packed number copied into integers, and an integer into a
      * decimal one (7 2 is not the same decimals: not a plain copy).
      * Expected: 123 123 123.00
     C                   EVAL      P = 123
     C                   EVAL      Q = P
     C                   EVAL      I = Q
     C                   EVAL      D1 = I
     C                   EVAL      R = %CHAR(Q)
     C                   EVAL      R = R + ' ' + %CHAR(I)
     C                   EVAL      R = R + ' ' + %CHAR(D1)
     C     R             DSPLY
      * 4. ITER and LEAVE between runs of copies in a DO of 10 passes: the
      * copies before the ITER run at every pass, those after it from the
      * 4th pass, those after the LEAVE until the 5th. Expected: 6 6 6 6 5 5
     C                   EVAL      N = 0
     C                   EVAL      A = 0
     C                   EVAL      B = 0
     C                   EVAL      C = 0
     C                   EVAL      E = 0
     C                   EVAL      F = 0
     C                   EVAL      T = 0
     C                   DO        10
     C                   EVAL      N = N + 1
     C                   EVAL      A = N
     C                   EVAL      B = N
     C                   IF        N < 4
     C                   ITER
     C                   ENDIF
     C                   EVAL      C = N
     C                   EVAL      T = N
     C                   IF        N = 6
     C                   LEAVE
     C                   ENDIF
     C                   EVAL      E = N
     C                   EVAL      F = N
     C                   ENDDO
     C                   EVAL      R = %CHAR(A)
     C                   EVAL      R = R + ' ' + %CHAR(B)
     C                   EVAL      R = R + ' ' + %CHAR(C)
     C                   EVAL      R = R + ' ' + %CHAR(T)
     C                   EVAL      R = R + ' ' + %CHAR(E)
     C                   EVAL      R = R + ' ' + %CHAR(F)
     C     R             DSPLY
      * 5. A subroutine call between two runs: SUB1 copies A into B and C
      * with a run of its own, the main body then copies C into E and F.
      * Expected: 7 7 7 7 7
     C                   EVAL      X = 7
     C                   EVAL      A = X
     C                   EVAL      T = X
     C                   EXSR      SUB1
     C                   EVAL      E = C
     C                   EVAL      F = C
     C                   EVAL      R = %CHAR(A)
     C                   EVAL      R = R + ' ' + %CHAR(B)
     C                   EVAL      R = R + ' ' + %CHAR(C)
     C                   EVAL      R = R + ' ' + %CHAR(E)
     C                   EVAL      R = R + ' ' + %CHAR(F)
     C     R             DSPLY
      * 6. Straight-line runs, outside any loop. DLG copies B and E first:
      * with the copies into DLG left to the old runtime, B and E are then
      * written to it, and a copy has to mark them changed again. A and B
      * copy X (all from the same variable), DLG copies B, C copies DLG and
      * E copies C (each from the one before), DLG copies E.
      * Expected: 5 5 5 5 5
     C                   EVAL      X = 5
     C                   EVAL      DLG = B
     C                   EVAL      DLG = E
     C                   EVAL      A = X
     C                   EVAL      B = X
     C                   EVAL      DLG = B
     C                   EVAL      C = DLG
     C                   EVAL      E = C
     C                   EVAL      DLG = E
     C                   EVAL      R = %CHAR(A)
     C                   EVAL      R = R + ' ' + %CHAR(B)
     C                   EVAL      R = R + ' ' + %CHAR(C)
     C                   EVAL      R = R + ' ' + %CHAR(E)
     C                   EVAL      R = R + ' ' + %CHAR(DLG)
     C     R             DSPLY
      * 7. Loops whose limit a copy changes in their body. DO LIM: LIM = 5,
      * then the body copies M = 3 into LIM: 3 passes. Expected: 3
     C                   EVAL      LIM = 5
     C                   EVAL      M = 3
     C                   EVAL      N = 0
     C                   DO        LIM
     C                   EVAL      N = N + 1
     C                   EVAL      LIM = M
     C                   EVAL      T = M
     C                   ENDDO
     C                   EVAL      R = %CHAR(N)
     C     R             DSPLY
      * FOR I = 1 TO LIM: the body copies I + 2 (through T, at most 10)
      * into LIM, so the limit moves with I up to 10: 10 passes, I ends at
      * 11. Expected: 10 11 10 10
     C                   EVAL      LIM = 1
     C                   EVAL      N = 0
     C                   FOR       I = 1 TO LIM
     C                   EVAL      N = N + 1
     C                   EVAL      T = I + 2
     C                   IF        T > 10
     C                   EVAL      T = 10
     C                   ENDIF
     C                   EVAL      LIM = T
     C                   EVAL      M = T
     C                   ENDFOR
     C                   EVAL      R = %CHAR(N)
     C                   EVAL      R = R + ' ' + %CHAR(I)
     C                   EVAL      R = R + ' ' + %CHAR(LIM)
     C                   EVAL      R = R + ' ' + %CHAR(M)
     C     R             DSPLY
      * DOU A = LIM: A copies N, which counts, and C copies A, until A
      * reaches 4. Expected: 4 4 4
     C                   EVAL      N = 0
     C                   EVAL      LIM = 4
     C                   DOU       A = LIM
     C                   EVAL      N = N + 1
     C                   EVAL      A = N
     C                   EVAL      C = A
     C                   ENDDO
     C                   EVAL      R = %CHAR(N)
     C                   EVAL      R = R + ' ' + %CHAR(A)
     C                   EVAL      R = R + ' ' + %CHAR(C)
     C     R             DSPLY
      * 8. A loop made of a TAG and a CABLT back to it, a run of copies in
      * it: N counts to 3, A, B, C copy it. Expected: 3 3 3 3
     C                   EVAL      N = 0
     C     AGAIN         TAG
     C                   EVAL      N = N + 1
     C                   EVAL      A = N
     C                   EVAL      B = A
     C                   EVAL      C = B
     C     N             CABLT     3             AGAIN
     C                   EVAL      R = %CHAR(N)
     C                   EVAL      R = R + ' ' + %CHAR(A)
     C                   EVAL      R = R + ' ' + %CHAR(B)
     C                   EVAL      R = R + ' ' + %CHAR(C)
     C     R             DSPLY
      * 9. GOTO to a TAG in the middle of a run of copies in a DO body: the
      * rest of the body runs once (C, E copy X), the copies before the TAG
      * do not (A, B stay 0), then what follows the ENDDO. Expected:
      * 0 0 9 9
     C                   EVAL      X = 9
     C                   EVAL      A = 0
     C                   EVAL      B = 0
     C                   EVAL      C = 0
     C                   EVAL      E = 0
     C                   GOTO      INSIDE
     C                   DO        3
     C                   EVAL      A = X
     C                   EVAL      B = X
     C     INSIDE        TAG
     C                   EVAL      C = X
     C                   EVAL      E = C
     C                   ENDDO
     C                   EVAL      R = %CHAR(A)
     C                   EVAL      R = R + ' ' + %CHAR(B)
     C                   EVAL      R = R + ' ' + %CHAR(C)
     C                   EVAL      R = R + ' ' + %CHAR(E)
     C     R             DSPLY
     C                   SETON                                        LR
      * SUB1: a run of two copies, B and C get A.
     C     SUB1          BEGSR
     C                   EVAL      B = A
     C                   EVAL      C = A
     C                   ENDSR
