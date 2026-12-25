      * NATIVE210: ADD inside a procedure into an integer of the program
      * that the old runtime holds, of a result too large for it: the
      * same error on both runtimes (NativeRuntimeTest.
      * addInProcedureTooLargeForAnIntegerTheOldRuntimeHolds). An
      * integer refuses a result it cannot hold (other numbers lose the
      * high digits). Q is named by a statement left to the old runtime
      * in the loop of the main program (the one with %SQRT), so the
      * native runtime keeps no copy of it; P1 adds 20 to Q, an integer
      * of 3 digits (up to 127): 100, 120, then 140 fails.
      *
      * RPG notes: see NATIVE143 (procedures) and NATIVE209 (ADD).
      * 3I 0 declares an integer of 1 byte.
     DQ                S              3I 0 INZ(100)
     DK                S              9  0
     DP1               PR
     DpD                              9  0 VALUE
     C     1             DO        2             K
     C                   CALLP     P1(20)
     C     Q             DSPLY
      * Left to the old runtime by the test: it names Q
     C                   EVAL      Q = %SQRT(Q*Q)
     C                   ENDDO
     C                   SETON                                        LR
      * P1(d): d added to Q
     PP1               B
     DP1               PI
     DpD                              9  0 VALUE
     C                   ADD       pD            Q
     PP1               E
