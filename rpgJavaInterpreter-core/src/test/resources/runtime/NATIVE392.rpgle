      * NATIVE392: procedures that call themselves before their RETURN
      * statement (recursion). Run by NativeRuntimeTest.recursionBefore-
      * Return, which expects the same output on both runtimes (the old
      * runtime's) and checks which statements run on the old runtime.
      * FAC returns a variable of 2 decimals: it runs natively. MIX
      * returns variables of different decimals (2 and 0): it stays on
      * the old runtime, with the statement that calls it.
      *
      * RPG notes: fixed format; D = declarations (S = standalone
      * variable; 9 2 = a number of 9 digits, 2 of them decimals); C =
      * code. P ... B and P ... E = start and end of a procedure (PR = its
      * prototype, PI = its interface, a parameter line below them: VALUE
      * = passed by value). EVAL = assignment; IF ... ENDIF = condition;
      * RETURN = the value of the procedure; %CHAR = number as text; 'A'
      * + B = text A followed by B; DSPLY = the output the test asserts
      * on; SETON LR = end of program.
     DFAC              PR             9  2
     DpK                              5  0 VALUE
     DMIX              PR             9  2
     DpK                              5  0 VALUE
     DR                S             40    VARYING
      * FAC(4) = 1.50 * 2 * 3 * 4; FAC(1) alone.
      * Expected: 36.00 1.50
     C                   EVAL      R = %CHAR(FAC(4)) + ' ' + %CHAR(FAC(1))
     C     R             DSPLY
      * MIX(3): 3 calls of itself down to MIX(0), which returns W (0
      * decimals), then V = 2.50 + the inner value.
      * Expected: 7.50
     C                   EVAL      R = %CHAR(MIX(3))
     C     R             DSPLY
     C                   SETON                                        LR
      * FAC(K): 1.50 for K = 1, else FAC(K - 1) * K
     PFAC              B
     DFAC              PI             9  2
     DpK                              5  0 VALUE
     DV                S              9  2
     C                   EVAL      V = 1.5
     C                   IF        pK > 1
     C                   EVAL      V = FAC(pK - 1) * pK
     C                   ENDIF
     C                   RETURN    V
     PFAC              E
      * MIX(K): W (0) for K = 0, else 2.50 + MIX(K - 1)
     PMIX              B
     DMIX              PI             9  2
     DpK                              5  0 VALUE
     DV                S              9  2
     DW                S              5  0
     C                   IF        pK > 0
     C                   EVAL      V = 2.5 + MIX(pK - 1)
     C                   RETURN    V
     C                   ENDIF
     C                   RETURN    W
     PMIX              E
