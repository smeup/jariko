      * NATIVE206: MOVE of a character that gives no digit, inside a
      * procedure, from a string of the program into a number of the
      * program, both held by the old runtime. N and S are named by a
      * statement left to the old runtime in the loop (the one with
      * %SQRT, which NativeRuntimeTest.
      * moveInProcedureOfLettersIntoANumberTheOldRuntimeHolds keeps
      * there), so the native runtime keeps no copy of them. The first
      * call moves 'A.' into N: the test checks that both runtimes fail
      * with the same error.
      *
      * RPG notes: see NATIVE143 (procedures) and NATIVE192 (MOVE).
     DN                S              7  2 INZ(1)
     DS                S              2    INZ('A.')
     DK                S              9  0
     DR                S             80    VARYING
     DMV               PR
     C     1             DO        2             K
     C                   CALLP     MV()
     C                   EVAL      R = %CHAR(N)
     C     R             DSPLY
      * Left to the old runtime by the test: it names N and S
     C                   EVAL      N = %SQRT(N * N) + %LEN(S) * 0
     C                   ENDDO
     C                   SETON                                        LR
      * MV: MOVE of the string S ('A.') into the number N
     PMV               B
     DMV               PI
     C                   MOVE      S             N
     PMV               E
