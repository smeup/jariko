      * NATIVE415: RETURN with calls of procedures and with numbers of
      * the program, in procedures that the old runtime runs. Run by
      * NativeRuntimeTest.returnOfCallsAndProgramNumbersInProceduresTh
      * eOldRuntimeRuns, which keeps the statements with KEPT (the
      * calls) on the old runtime: the procedures then run on the old
      * runtime's procedure interpreter, which hands their statements
      * to the native runtime (compiled alone, as a program, because
      * they have a loop). Their RETURN gives the sum of a variable
      * of the program and of a call (PA), a variable of the program
      * alone (PC) and a string of the program (PS), a number with
      * decimals of the program times a parameter (PD): natively, the
      * calls first, the variables of the program read in its symbol
      * table as the old runtime reads them, the EVAL into a variable
      * of the program (PA, PC) written there. Left to the old
      * runtime: the RETURN with a recursive call (RF) and the RETURN
      * reading G before calling PG, which changes G (PO). The test
      * expects the same output on both runtimes, and those statements
      * only left to the old runtime.
      *
      * RPG notes: fixed format; D = declarations (PR = prototype of a
      * procedure, PI = its interface; VALUE = parameter passed by
      * value; S = standalone variable; VARYING = string of varying
      * length; INZ = initial value); C = code; P ... B / P ... E =
      * start and end of a procedure. EVAL = assignment; DO = loop with
      * an index; IF = condition; RETURN = the value of the procedure;
      * %CHAR = the number as a string (its decimals as the value has
      * them); DSPLY = the output the test asserts on; SETON LR = end
      * of program.
     DG                S              5  0 INZ(10)
     DD                S              7  2 INZ(1.25)
     DKEPT1            S              7  0
     DKEPT2            S              7  0
     DKEPT3            S              7  0
     DKEPTR            S             40    VARYING
     DKEPT4            S              7  0
     DR                S             80    VARYING
     DS                S             10    INZ('hello')
     DKEPTS            S             20    VARYING
     DRF               PR             7  0
     DpN                              5  0 VALUE
     DPQ               PR             7  0
     DpN                              5  0 VALUE
     DPA               PR             7  0
     DpN                              5  0 VALUE
     DPC               PR             7  0
     DPD               PR             9  2
     DpN                              5  0 VALUE
     DPO               PR             7  0
     DPG               PR             7  0
     DpN                              5  0 VALUE
     DPS               PR            10
      * Expected: 120 25 21 [3.75] 33 22 [hello     ]
     C                   EVAL      KEPT1 = RF(5)
     C                   EVAL      KEPT2 = PA(5)
     C                   EVAL      KEPT3 = PC()
     C                   EVAL      KEPTR = '[' + %CHAR(PD(3)) + ']'
     C                   EVAL      KEPT4 = PO()
     C                   EVAL      KEPTS = PS()
     C                   EVAL      R = %CHAR(KEPT1) + ' ' + %CHAR(KEPT2)
     C                             + ' ' + %CHAR(KEPT3) + ' ' + KEPTR
     C                             + ' ' + %CHAR(KEPT4) + ' ' + %CHAR(G)
     C                             + ' [' + KEPTS + ']'
     C     R             DSPLY
     C                   SETON                                        LR
      * RF: factorial, RETURN of a product with a recursive call (left
      * to the old runtime: the native call would share the data of
      * RF compiled alone)
     PRF               B
     DRF               PI             7  0
     DpN                              5  0 VALUE
     DI                S              3  0
     C     1             DO        2             I
     C                   ENDDO
     C                   IF        pN <= 1
     C                   RETURN    1
     C                   ENDIF
     C                   RETURN    pN * RF(pN - 1)
     PRF               E
      * PQ: twice its parameter (no loop: the native runtime runs it)
     PPQ               B
     DPQ               PI             7  0
     DpN                              5  0 VALUE
     C                   RETURN    pN * 2
     PPQ               E
      * PA: G (10) + 5, then G + PQ(5): 15 + 10 = 25
     PPA               B
     DPA               PI             7  0
     DpN                              5  0 VALUE
     DI                S              3  0
     C     1             DO        2             I
     C                   ENDDO
     C                   EVAL      G = G + pN
     C                   RETURN    G + PQ(pN)
     PPA               E
      * PC: G + 6 = 21, then G alone
     PPC               B
     DPC               PI             7  0
     DI                S              3  0
     C     1             DO        2             I
     C                   ENDDO
     C                   EVAL      G = G + 6
     C                   RETURN    G
     PPC               E
      * PD: D (1.25) times 3, as the old runtime computes it: 3.75
     PPD               B
     DPD               PI             9  2
     DpN                              5  0 VALUE
     DI                S              3  0
     C     1             DO        2             I
     C                   ENDDO
     C                   RETURN    D * pN
     PPD               E
      * PO: G (21) read before PG(1), which makes G 22 and returns 12:
      * 21 + 12 = 33 (left to the old runtime: the call changes G)
     PPO               B
     DPO               PI             7  0
     DI                S              3  0
     C     1             DO        2             I
     C                   ENDDO
     C                   RETURN    G + PG(1)
     PPO               E
      * PG: G + pN, then pN + 11
     PPG               B
     DPG               PI             7  0
     DpN                              5  0 VALUE
     C                   EVAL      G = G + pN
     C                   RETURN    pN + 11
     PPG               E
      * PS: S, a string of the program, alone
     PPS               B
     DPS               PI            10
     DI                S              3  0
     C     1             DO        2             I
     C                   ENDDO
     C                   RETURN    S
     PPS               E
