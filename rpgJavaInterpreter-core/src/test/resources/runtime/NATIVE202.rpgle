      * NATIVE202: MOVE and MOVEL, inside a procedure P2 called by a
      * procedure P1 that declares locals X and S, into the variables X
      * and S of the program (P2 declares no X nor S). The name must
      * reach the program's variables, not the locals of the caller
      * (the old runtime resolves some names, as RESET does, in the
      * caller first: issue #923). Run by NativeRuntimeTest.
      * moveInCalledProcedureIntoProgramVariables, which expects the
      * same output on both runtimes (values in the test) and no
      * statement of the main program left to the old runtime.
      *
      * RPG notes: see NATIVE143 (procedures) and NATIVE194 (MOVE). MOVE:
      * the digits or characters of factor 2 written over the right end
      * of the result, the rest of it kept; MOVEL: over its left end.
     DX                S              7  2 INZ(-12.34)
     DS                S              8    INZ('ABCDEFGH')
     DR                S            100    VARYING
     DP1               PR           100    VARYING
     DP2               PR           100    VARYING
     DpN                              7  2 VALUE
     C                   EVAL      R = P1()
     C     R             DSPLY
      * X and S of the program after the calls, shown by the program
     C                   EVAL      R = %CHAR(X) + ' ' + S
     C     R             DSPLY
     C                   SETON                                        LR
      * P1: locals X and S, set, then P2 called twice; it returns what
      * P2 returned and its own X and S afterwards (unchanged: 5.55 and
      * 'LOCAL   ')
     PP1               B
     DP1               PI           100    VARYING
     DX                S              7  2 INZ(5.55)
     DS                S              8    INZ('LOCAL')
     DOUT              S            100    VARYING
     C                   EVAL      X = 5.55
     C                   EVAL      OUT = P2(-1.5) + ' | ' + P2(321.98)
     C                   EVAL      OUT = OUT + ' | ' + %CHAR(X) + ' ' + S
     C                   RETURN    OUT
     PP1               E
      * P2(n): MOVE of n into the program's X (its right digits: the
      * left digits of X kept), MOVEL of n into the program's S (its
      * left characters: the rest of S kept); returns X and S read
      * after each move
     PP2               B
     DP2               PI           100    VARYING
     DpN                              7  2 VALUE
     DT                S              3  0 INZ(7)
     C                   MOVE      pN            X
     C                   MOVEL     pN            S
     C                   MOVE      T             X
     C                   RETURN    %CHAR(X) + ' ' + S
     PP2               E
