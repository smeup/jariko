      * NATIVE205: MOVE and MOVEL inside procedures into and from numbers
      * and strings of the program that the old runtime holds, natively.
      * N, I, S and T are named by a statement left to the old runtime
      * in the loop of the main program (the one with %SQRT, which
      * NativeRuntimeTest.moveInProceduresOfDataTheOldRuntimeHolds keeps
      * there), so the native runtime keeps no copy of them. The main
      * program calls P1, which declares locals N and S and calls P2:
      * the moves of P2 must reach the program's N and S, not the
      * locals of P1 (the old runtime resolves some names, as RESET
      * does, in the caller first: issue #923). The moves go from a
      * negative number with decimals, an integer, a literal and a
      * string; the test checks the same output on both runtimes and
      * that no statement is handed to the old runtime but the one with
      * %SQRT (values in the test).
      *
      * RPG notes: see NATIVE143 (procedures), NATIVE168 and NATIVE190.
      * MOVE: the digits or characters of factor 2 written over the
      * right end of the result; MOVEL: over its left end; (P): the
      * result cleared first (blanks or zeros).
     DN                S              7  2 INZ(-12.34)
     DI                S              5  0 INZ(98765)
     DS                S             10    INZ('ABCDEFGHIJ')
     DT                S              5    INZ('VWXYZ')
     DV                S              9  2
     DK                S              9  0
     DR                S            100    VARYING
     DP1               PR           100    VARYING
     DP2               PR           100    VARYING
     DpV                              9  2 VALUE
     C     1             DO        2             K
     C                   EVAL      V = K * -1012.75
     C                   EVAL      R = P1()
     C     R             DSPLY
      * N, I, S and T of the program after the calls
     C                   EVAL      R = %CHAR(N) + ' ' + %CHAR(I) + ' '
     C                             + S + ' ' + T
     C     R             DSPLY
      * Left to the old runtime by the test: it names N, I, S and T
     C                   EVAL      I = %SQRT(I*I) + N*0 + %LEN(S)*0
     C                             + %LEN(T)*0
     C                   ENDDO
     C                   SETON                                        LR
      * P1: locals N and S, set, then P2 called with V; it returns
      * what P2 returned and its own N and S afterwards (unchanged:
      * 5.55 and 'LOCAL     ')
     PP1               B
     DP1               PI           100    VARYING
     DN                S              7  2 INZ(5.55)
     DS                S             10    INZ('LOCAL')
     DOUT              S            100    VARYING
     C                   EVAL      OUT = P2(V)
     C                   EVAL      OUT = OUT + ' | ' + %CHAR(N) + ' ' + S
     C                   RETURN    OUT
     PP1               E
      * P2(v): moves into and from the program's N, I, S and T, then
      * returns a local string L built from them
     PP2               B
     DP2               PI           100    VARYING
     DpV                              9  2 VALUE
     DL                S             12    INZ('------------')
     DM                S              9  2
      * I: the right digits of N (negative, with decimals)
     C                   MOVE      N             I
      * S: the digits of N on its left
     C                   MOVEL     N             S
      * T cleared, then 'ab' on its right
     C                   MOVE(P)   'ab'          T
      * N: the left digits of v, then 7 as its last digit
     C                   MOVEL     pV            N
     C                   MOVE      7             N
      * L (a local): S over its left end, then T over its right end
     C                   MOVEL     S             L
     C                   MOVE      T             L
      * M (a local): the digits of N
     C                   MOVE      N             M
     C                   RETURN    L + ' ' + %CHAR(M)
     PP2               E
