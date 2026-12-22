      * NATIVE311: statements on data structures local to a
      * procedure that the native runtime leaves to the old one,
      * with the whole procedure (MOVEL into the structure, a STATIC
      * structure): the results stay those of the old runtime. CLEAR
      * and RESET of a local structure (CLR) run natively since
      * NATIVE312, a field named without its structure (UNQ) NATIVE380.
      * Run by NativeRuntimeTest.localStructuresOnOldRuntime,
      * which expects the same output on both runtimes.
      *
      * RPG notes: see NATIVE309; MOVEL = copy a value into the left
      * of a variable; CLEAR = blanks and zeros; RESET = back to the
      * initial value; STATIC = kept from call to call.
     DMVL              PR             7  0
     DCLR              PR             7  0
     DUNQ              PR             7  0
     DSTA              PR             7  0
     DN                S              7  0
     DM                S              7  0
     DR                S             80    VARYING
      * MVL: '00042' moved into the left of its structure: 42.
      * CLR: CLEAR then RESET of its structure (INZ(5)): 0 + 5.
      * Expected: 42 5
     C                   EVAL      N = MVL()
     C                   EVAL      M = CLR()
     C                   EVAL      R = %CHAR(N) + ' ' + %CHAR(M)
     C     R             DSPLY
      * UNQ: a field of a structure that is not QUALIFIED, 3 + 1 at
      * every call. STA: a STATIC structure, 1 more at each call on
      * IBM i (1 2); the old runtime gives it its INZ again at every
      * call. Expected: 4 4 1 1
     C                   EVAL      N = UNQ()
     C                   EVAL      M = UNQ()
     C                   EVAL      R = %CHAR(N) + ' ' + %CHAR(M)
     C                   EVAL      N = STA()
     C                   EVAL      M = STA()
     C                   EVAL      R = R + ' ' + %CHAR(N) + ' ' + %CHAR(M)
     C     R             DSPLY
     C                   SETON                                        LR
      * MVL: MOVEL of a literal into its LM, returns LM.V
     PMVL              B
     DMVL              PI             7  0
     DLM               DS                  QUALIFIED
     D  V                             5  0
     C                   MOVEL     '00042'       LM
     C                   RETURN    LM.V
     PMVL              E
      * CLR: CLEAR then RESET of its LC; returns the two values added
     PCLR              B
     DCLR              PI             7  0
     DLC               DS                  QUALIFIED
     D  V                             5  0 INZ(5)
     DW                S              7  0
     C                   CLEAR                   LC
     C                   EVAL      W = LC.V
     C                   RESET                   LC
     C                   EVAL      W = W + LC.V
     C                   RETURN    W
     PCLR              E
      * UNQ: U of its structure LU (not QUALIFIED), INZ(3), plus 1
     PUNQ              B
     DUNQ              PI             7  0
     DLU               DS
     D  U                             5  0 INZ(3)
     C                   EVAL      U = U + 1
     C                   RETURN    U
     PUNQ              E
      * STA: S of its STATIC structure LS, plus 1 at every call
     PSTA              B
     DSTA              PI             7  0
     DLS               DS                  QUALIFIED STATIC
     D  S                             5  0 INZ(0)
     C                   EVAL      LS.S = LS.S + 1
     C                   RETURN    LS.S
     PSTA              E
