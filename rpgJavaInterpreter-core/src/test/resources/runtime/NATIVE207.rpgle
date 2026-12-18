      * NATIVE207: EVAL, %CHAR, IF and DSPLY inside procedures reading
      * and assigning numbers and strings of the program that the old
      * runtime holds, natively. N, I, S and T are named by a statement
      * left to the old runtime in the loop of the main program (the
      * one with %SQRT, which NativeRuntimeTest.
      * evalInProceduresOfDataTheOldRuntimeHolds keeps there), so the
      * native runtime keeps no copy of them. The main program calls
      * P1, which declares locals N and S and calls P2: P2 must read and
      * write the program's N and S, not the locals of P1 (the old
      * runtime resolves some names, as RESET does, in the caller
      * first: issue #923). N is negative with decimals at first, then
      * positive; the test checks the same output on both runtimes and
      * that no statement is handed to the old runtime but the one with
      * %SQRT (values in the test).
      *
      * RPG notes: see NATIVE143 (procedures), NATIVE168 and NATIVE205.
      * %CHAR(x): the text of a number; %TRIM(s): s without leading and
      * trailing blanks; X += n: X = X + n.
     DN                S              7  2 INZ(-12.34)
     DI                S              5  0 INZ(17)
     DS                S             10    INZ('ABCDE')
     DT                S             20    VARYING
     DK                S              9  0
     DR                S            100    VARYING
     DP1               PR           100    VARYING
     DP2               PR           100    VARYING
     C     1             DO        2             K
     C                   EVAL      R = P1()
     C     R             DSPLY
      * N, I, S and T of the program after the calls
     C                   EVAL      R = %CHAR(N) + ' ' + %CHAR(I) + ' '
     C                             + S + '|' + T
     C     R             DSPLY
      * Left to the old runtime by the test: it names N, I, S and T
     C                   EVAL      I = %SQRT(I*I) + N*0 + %LEN(S)*0
     C                             + %LEN(T)*0
     C                   ENDDO
     C                   SETON                                        LR
      * P1: locals N and S, set, then P2 called; it returns what P2
      * returned and its own N and S afterwards (unchanged: 5.55 and
      * 'LOCAL     ')
     PP1               B
     DP1               PI           100    VARYING
     DN                S              7  2 INZ(5.55)
     DS                S             10    INZ('LOCAL')
     DOUT              S            100    VARYING
     C                   EVAL      OUT = P2()
     C                   EVAL      OUT = OUT + ' | ' + %CHAR(N) + ' ' + S
     C                   RETURN    OUT
     PP1               E
      * P2: computes on the program's N and I, sets its S and T, shows
      * N, then returns a local string L built from them
     PP2               B
     DP2               PI           100    VARYING
     DL                S            100    VARYING
      * N: twice N plus I (first -7.68, then 3.64)
     C                   EVAL      N = N * 2 + I
      * I: increased by 3, the old runtime's own increment
     C                   EVAL      I += 3
     C                   EVAL      N -= 0.5
      * S: 'NEG' and N when N is negative, else 'POS' and I
     C                   IF        N < 0
     C                   EVAL      S = 'NEG' + %CHAR(N)
     C                   ELSE
     C                   EVAL      S = 'POS' + %CHAR(I)
     C                   ENDIF
      * T: S without blanks, '-' and I
     C                   EVAL      T = %TRIM(S) + '-' + %CHAR(I)
     C     N             DSPLY
     C                   EVAL      L = %CHAR(N) + ' ' + %CHAR(I) + ' '
     C                             + S + '|' + T
     C                   RETURN    L
     PP2               E
