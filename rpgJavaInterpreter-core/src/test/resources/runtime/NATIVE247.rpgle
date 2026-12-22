      * NATIVE247: EVAL X += x, -= x, *= x and /= x into numbers, where x calls
      * a procedure and has a division, natively. Run by
      * NativeRuntimeTest.evalOpAssignDivisionsWithCalls, which checks the same
      * output on both runtimes and that no statement is handed to the old
      * runtime but one, below (and the CALLP of P3 with its test hook).
      * As in the old runtime, X op= x is the assignment of X op x: X
      * is read first, then x (its calls, then its division, computed
      * to 34 digits, issue #946), then the result is truncated to the
      * decimals of X, or rounded by EVAL(H) (issue #934). X /= x is
      * the division X / x, computed to 34 digits too.
      * CNT counts its calls in N and returns its parameter plus N.
      * Targets: variables (X, Y), a field of a data structure (F), a
      * field of a qualified data structure (DS2.Q) and array elements
      * (ARR). Values are negative with decimals at the first pass of
      * the loop, positive at the second.
      * X += 1 / C + CNT(1), at the end, stays on the old runtime: the
      * old runtime divides before the call (with C = 0 it would fail
      * before it).
      * The main program then calls P1, which declares locals Y and F and calls
      * P2 in an expression: P2 assigns the Y and F of the program, not the
      * locals of P1. P3 does the same through CALLP: P3 is native; the hook
      * keeps CALLP inside procedures on the old runtime, which then runs P3,
      * compiled alone with P2.
      *
      * RPG notes: fixed format, D = declarations (DS = data structure,
      * QUALIFIED = its fields are named DS2.Q; DIM(n) = array of n
      * elements; 7 2 = a number of 7 digits with 2 decimals; INZ =
      * initial value), C = code. DO n K ... ENDDO = loop with K from 1
      * to n; EVAL = assignment (EVAL(H) rounds); %CHAR = number as
      * text (without leading zeros, '-' when negative); DSPLY =
      * displayed output (what the test checks); SETON LR = end.
      * P ... B and P ... E = start and end of a procedure (PR = its
      * prototype, PI = its interface, VALUE = a parameter passed by
      * value, RETURN = its value; its D lines are its own data);
      * CALLP = call of a procedure.
     D DS1             DS
     D  F                             7  2
     D DS2             DS                  QUALIFIED
     D  Q                             7  2
     DA                S              7  2 INZ(-10.15)
     DC                S              5  0 INZ(3)
     DX                S              7  2 INZ(1)
     DY                S              7  3 INZ(2)
     DN                S              5  0
     DK                S              5  0
     DJ                S              5  0
     DARR              S              7  2 DIM(2) INZ(4.5)
     DR                S            200    VARYING
     DCNT              PR             7  2
     DpV                              7  2 VALUE
     DP1               PR             5  0
     DP2               PR             5  0
     DP3               PR
     C     1             DO        2             K
      * Into variables
     C                   EVAL      X += CNT(A) / C
     C                   EVAL(H)   Y -= A * CNT(0.5) / C
     C                   EVAL      R = %CHAR(X) + ' ' + %CHAR(Y)
     C                   EVAL      X /= CNT(A)
     C                   EVAL(H)   Y *= 2 + CNT(A) / 7
     C                   EVAL      R = R + ' ' + %CHAR(X) + ' '
     C                             + %CHAR(Y)
      * Into fields of data structures
     C                   EVAL      F += CNT(A) / C
     C                   EVAL(H)   F *= CNT(-1) / C
     C                   EVAL      DS2.Q -= (A + CNT(2)) / C * 2
     C                   EVAL      R = R + ' ' + %CHAR(F) + ' '
     C                             + %CHAR(DS2.Q)
      * Into array elements
     C                   EVAL      ARR(K) += CNT(A) * 2 / C
     C                   EVAL(H)   ARR(K) /= CNT(1)
     C                   EVAL      ARR(3 - K) -= CNT(A) / C
     C                   EVAL      R = R + ' ' + %CHAR(ARR(1)) + ' '
     C                             + %CHAR(ARR(2))
     C                   EVAL      R = R + ' ' + %CHAR(N)
     C     R             DSPLY
      * P1 and P3 add CNT(1) / C to Y and F through P2
     C                   EVAL      J = P1()
     C                   CALLP     P3()
     C                   EVAL      R = %CHAR(Y) + ' ' + %CHAR(F) + ' '
     C                             + %CHAR(N)
     C     R             DSPLY
     C                   EVAL      A = A * -1 + 0.01
     C                   ENDDO
      * The division comes before the call: on the old runtime (out of
      * the loop, so that the variables it names stay native)
     C                   EVAL      X += 1 / C + CNT(1)
     C                   DSPLY                   X
     C                   SETON                                        LR
      * CNT: counts the call, returns pV plus the count
     PCNT              B
     DCNT              PI             7  2
     DpV                              7  2 VALUE
     C                   EVAL      N = N + 1
     C                   RETURN    pV + N
     PCNT              E
      * P1: locals Y and F, then P2 called in an expression
     PP1               B
     DP1               PI             5  0
     DY                S              7  3 INZ(1)
     DF                S              7  2 INZ(1)
     C                   EVAL      J = P2()
     C                   RETURN    Y + F
     PP1               E
      * P3: as P1, but P2 called by CALLP
     PP3               B
     DP3               PI
     DY                S              7  3 INZ(1)
     DF                S              7  2 INZ(1)
     C                   CALLP     P2()
     PP3               E
      * P2: adds CNT(1) / C to Y and F of the program, returns 0
     PP2               B
     DP2               PI             5  0
     C                   EVAL      Y += CNT(1) / C
     C                   EVAL      F -= CNT(1) / C
     C                   RETURN    0
     PP2               E
