      * Mixes statements the native runtime runs (EVAL of integers, DO,
      * IF, SELECT, ITER, LEAVE, EXSR) with statements it leaves to
      * the old runtime (an IF on %REM, LEAVESR), on the same variables.
      * Run by NativeRuntimeTest, with the native runtime off and on: the
      * output must be the same, and is 25, 3, 15, 63.
      * RPG notes: fixed format, D = declarations (S = standalone, 9 0 =
      * 9 digits without decimals), C = code, EXSR/BEGSR = subroutine
      * call/definition, LEAVESR = leave the subroutine, ITER/LEAVE =
      * continue/break, DSPLY = displayed output (what the test checks),
      * SETON LR = end of program.
     D I               S              9  0
     D X               S              9  0
     D N               S              9  0
     D K               S              9  0
      * Calls ADDX 5 times: X ends at 25, N at 3 (see ADDX)
     C                   DO        5             I
     C                   EXSR      ADDX
     C                   ENDDO
     C     X             DSPLY
     C     N             DSPLY
      * Counts K from 1 to 100: skips 1 to 9 with ITER, stops at 15 with
      * LEAVE and adds 10 to 14 to N, which ends at 63. (A DO loop: the
      * old runtime does not support ITER in DOW and DOU loops.)
     C                   DO        100           K
     C                   IF        K < 10
     C                   ITER
     C                   ENDIF
     C                   SELECT
     C                   WHEN      K = 15
     C                   LEAVE
     C                   OTHER
     C                   EVAL      N = N + K
     C                   ENDSL
     C                   ENDDO
     C     K             DSPLY
     C     N             DSPLY
     C                   SETON                                        LR
      * Adds 1 to X. When X becomes even, adds 10 more and leaves at once
      * with LEAVESR (the old runtime runs this IF, as %REM is not native)
      * else adds 1 to N. X: 1, 12, 13, 24, 25; N: 1, 2, 3
     C     ADDX          BEGSR
     C                   EVAL      X = X + 1
     C                   IF        %REM(X:2) = 0
     C                   EVAL      X = X + 10
     C                   LEAVESR
     C                   ENDIF
     C                   EVAL      N = N + 1
     C                   ENDSR
