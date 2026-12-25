      * NATIVE208: EVAL inside a procedure into a number of the program
      * that the old runtime holds, of a value too large for it: the
      * same error on both runtimes (NativeRuntimeTest.
      * evalInProcedureOfATooLargeNumberTheOldRuntimeHolds). N is named
      * by a statement left to the old runtime in the loop of the main
      * program (the one with %SQRT), so the native runtime keeps no
      * copy of it; P1 multiplies it by 100000 at the second call
      * (-1234000.00 has 7 integer digits, N holds 5).
      *
      * RPG notes: see NATIVE143 (procedures) and NATIVE207.
     DN                S              7  2 INZ(-12.34)
     DK                S              9  0
     DP1               PR
     DpM                              9  0 VALUE
     C     1             DO        2             K
     C                   CALLP     P1(K)
     C     N             DSPLY
      * Left to the old runtime by the test: it names N
     C                   EVAL      N = %SQRT(N*N) * -1
     C                   ENDDO
     C                   SETON                                        LR
      * P1(m): N multiplied by 1 at the first call, by 100000 next
     PP1               B
     DP1               PI
     DpM                              9  0 VALUE
     C                   IF        pM = 1
     C                   EVAL      N = N * pM
     C                   ELSE
     C                   EVAL      N = N * 100000
     C                   ENDIF
     PP1               E
