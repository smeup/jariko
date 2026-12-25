      * NATIVE245: EVAL ARR(I) += x, -= x and *= x into elements of numeric
      * arrays, where x calls procedures, natively. Run by
      * NativeRuntimeTest.evalOpAssignWithCallsIntoNumberElements, which checks
      * the same output on both runtimes and that no statement is handed to the
      * old runtime but BUMP's (and, with its test hook, the CALLP of P3).
      * As in the old runtime, ARR(I) += x is the assignment of
      * ARR(I) + x: the element is read first, then x (its calls), then
      * the result is assigned to the element (cut to its decimals).
      * CNT counts its calls in N and returns its parameter plus N.
      * BUMP changes I: the old runtime reads IA(I) before the call and
      * assigns IA(I) after it, so the sum of IA(1) goes to IA(2); that
      * statement stays on the old runtime.
      * PADD does PA(I) += x from a procedure; P1 has a local I and calls PADD
      * in an expression (PADD still adds to PA(I) of the program, I = 2), P3
      * the same through CALLP (native; on the old runtime when the hook keeps
      * CALLP inside procedures there). IA(K) += CNT(2) / 4 divides with 34
      * digits after += (issue #946), natively too.
      *
      * RPG notes: fixed format, D = declarations (DIM(n) = array of n
      * elements; 7 2 = a number of 7 digits, 2 of them decimals; INZ =
      * initial value of every element), C = code. DO n K ... ENDDO =
      * loop with K from 1 to n; EVAL = assignment; %CHAR = number as
      * text; DSPLY = displayed output (what the test checks); EXSR =
      * call of a subroutine (BEGSR ... ENDSR); SETON LR = end.
      * P ... B and P ... E = start and end of a procedure (PR = its
      * prototype, PI = its interface, VALUE = a parameter passed by
      * value, RETURN = its value; its D lines are its own data);
      * CALLP = call of a procedure.
     DPA               S              7  2 DIM(3) INZ(1.25)
     DIA               S              5  0 DIM(3) INZ(10)
     DK                S              5  0
     DN                S              5  0
     DI                S              5  0 INZ(1)
     DJ                S              5  0
     DCNT              PR             7  2
     DpV                              7  2 VALUE
     DBUMP             PR             5  0
     DPADD             PR             5  0
     DP1               PR
     DP3               PR
      * Expected (old runtime): see NativeRuntimeTest
     C     1             DO        3             K
     C                   EVAL      PA(K) += CNT(-3.5)
     C                   EVAL      PA(K) -= CNT(0.75) * 2
     C                   EVAL      IA(K) *= CNT(-1.5)
     C                   EVAL      IA(K) += CNT(2) / 4
     C                   ENDDO
     C                   EXSR      SHOW
     C     N             DSPLY
      * BUMP: on the old runtime, IA(2) = IA(1) + 1 (not delegated
      * would give IA(2) + 1)
     C                   EVAL      IA(I) += BUMP()
     C                   EXSR      SHOW
      * PADD from the main program, from P1 and from P3: PA(2) += 0.5
      * plus the count, three times, from 0
     C                   EVAL      PA(2) = 0
     C                   EVAL      J = PADD()
     C                   CALLP     P1()
     C                   CALLP     P3()
     C                   EXSR      SHOW
     C                   SETON                                        LR
      * SHOW: the elements of PA and IA
     C     SHOW          BEGSR
     C     1             DO        3             K
     C                   DSPLY                   PA(K)
     C                   DSPLY                   IA(K)
     C                   ENDDO
     C                   ENDSR
      * CNT: counts the call, returns pV plus the count
     PCNT              B
     DCNT              PI             7  2
     DpV                              7  2 VALUE
     C                   EVAL      N = N + 1
     C                   RETURN    pV + N
     PCNT              E
      * BUMP: changes I of the program
     PBUMP             B
     DBUMP             PI             5  0
     C                   EVAL      I = I + 1
     C                   RETURN    1
     PBUMP             E
      * PADD: PA(I) += a count, I of the program
     PPADD             B
     DPADD             PI             5  0
     C                   EVAL      PA(I) += CNT(0.5)
     C                   RETURN    0
     PPADD             E
      * P1: a local I, then PADD called in an expression
     PP1               B
     DP1               PI
     DI                S              5  0 INZ(3)
     C                   EVAL      J = PADD()
     PP1               E
      * P3: as P1, but PADD called by CALLP
     PP3               B
     DP3               PI
     DI                S              5  0 INZ(3)
     C                   CALLP     PADD()
     PP3               E
