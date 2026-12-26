      * NATC493A: called by NATIVE491, or run by the host, in
      * interpreter/ProgramActivationTest. It gives in OUT how many times
      * it ran since its variables were set; MODE says how it ends: LR, FB
      * (it fails), FI (its *INZSR fails), RC and RL (it calls itself) or
      * anything else, RT.
      * RPG notes: see NATIVE491. *INZSR = the subroutine run by itself at
      * the first activation; *IN50 = an indicator, a boolean of the
      * program.
     D MODE            S              2
     D OUT             S             40
     D RUNS            S              3  0 INZ(10)
     D INITS           S              3  0
     D ZERO            S              3  0
     D INNER           S              2
     D OUT2            S             40
     C     *ENTRY        PLIST
     C                   PARM                    MODE
     C                   PARM                    OUT
      * What the host finds in the variables: how many runs and how many
      * *INZSR since the variables were set, indicator 50 of the run before
     C                   EVAL      RUNS = RUNS + 1
     C                   EVAL      OUT = MODE + ' RUNS=' + %CHAR(RUNS) +
     C                                   ' INZSR=' + %CHAR(INITS) +
     C                                   ' 50=' + *IN50
     C                   SETON                                        50
      * FB: the program fails
     C                   IF        MODE = 'FB'
     C                   EVAL      ZERO = RUNS / ZERO
     C                   ENDIF
      * RC and RL: it calls itself, and the inner run ends with RT or LR
     C                   IF        MODE = 'RC' OR MODE = 'RL'
     C                   EVAL      INNER = 'RT'
     C                   IF        MODE = 'RL'
     C                   EVAL      INNER = 'LR'
     C                   ENDIF
     C                   CALL      'NATC493A'
     C                   PARM                    INNER
     C                   PARM                    OUT2
     C                   ENDIF
     C                   IF        MODE = 'LR'
     C                   SETON                                        LR
     C                   ENDIF
     C                   RETURN
      * *INZSR runs by itself before the first run, the parameters already
      * received. FI: it fails
     C     *INZSR        BEGSR
     C                   EVAL      INITS = INITS + 1
     C                   IF        MODE = 'FI'
     C                   EVAL      ZERO = 1 / ZERO
     C                   ENDIF
     C                   ENDSR
