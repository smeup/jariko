      * NATIVE460: the indicators of the program at the end of the
      * procedures it calls, run by NativeRuntimeTest.indicatorsAfter
      * Procedures, which expects the same output on both runtimes and
      * no statement left to the old runtime. As on IBM i (jariko issue
      * 1007), RETURN in a procedure does not set RT on, whatever it
      * returns (a number, a string, an indicator or nothing), and the
      * end of a procedure leaves every indicator as it is: RT and OF
      * set on before the call, and LR set on by the procedure, stay on.
      *
      * RPG notes: see NATIVE347 and NATIVE352. *INRT, *INLR, *INOF =
      * the RT, LR and OF (overflow) indicators; SETON / SETOFF = set
      * the indicators of the last columns on / off; *INxx used as a
      * string gives '1' or '0'. N gives the native runtime a number of
      * its own.
     DPNUM             PR             5  0
     DPSTR             PR            10
     DPIND             PR              N
     DPVOID            PR
     DPLR              PR
     DN                S              5  0
     DS                S             10
     DB                S               N
     DR                S             60    VARYING
      * Values returned, RT stays off after each call. Expected:
      * 7 0 abc 0 1 0
     C                   SETOFF                                       RTLR
     C                   EVAL      N = PNUM()
     C                   EVAL      R = %CHAR(N) + ' ' + *INRT
     C                   EVAL      S = PSTR()
     C                   EVAL      R = R + ' ' + %TRIM(S) + ' ' + *INRT
     C                   EVAL      B = PIND()
     C                   EVAL      R = R + ' ' + B + ' ' + *INRT
     C     R             DSPLY
      * RT and OF set on before the call stay on after a RETURN
      * without a value; LR set on by PLR stays on. Expected:
      * RT=1 OF=1 LR=0, LR=1
     C                   SETON                                        RTOF
     C                   CALLP     PVOID()
     C                   EVAL      R = 'RT=' + *INRT + ' OF=' + *INOF
     C                             + ' LR=' + *INLR
     C                   SETOFF                                       RTOF
     C                   CALLP     PLR()
     C                   EVAL      R = R + ', LR=' + *INLR
     C     R             DSPLY
     C                   SETON                                        LR
      * PNUM returns 7
     PPNUM             B
     DPNUM             PI             5  0
     C                   RETURN    7
     PPNUM             E
      * PSTR returns 'abc'
     PPSTR             B
     DPSTR             PI            10
     C                   RETURN    'abc'
     PPSTR             E
      * PIND returns *ON
     PPIND             B
     DPIND             PI              N
     C                   RETURN    *ON
     PPIND             E
      * PVOID returns without a value
     PPVOID            B
     DPVOID            PI
     C                   RETURN
     PPVOID            E
      * PLR sets LR on and ends
     PPLR              B
     DPLR              PI
     C                   SETON                                        LR
     PPLR              E
