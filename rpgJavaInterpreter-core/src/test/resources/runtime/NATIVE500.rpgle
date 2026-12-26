      * NATIVE500: a STATIC variable of a procedure passed by reference to
      * another procedure, run by NativeRuntimeTest.staticDataByReference,
      * which expects the same output and the same error on both runtimes.
      * MODE chooses the procedure that passes it: 1 USE, 2 LOOPS, which has a
      * loop, so that the native runtime compiles it although the old one runs
      * it.
      *
      * RPG notes: see NATIVE498. STATIC = the variable keeps its value from
      * call to call. MODE is the parameter of the program (*ENTRY PLIST).
     DMODE             S              1  0
     DR                S             30    VARYING
     DKEEP             PR
     D pN                             5  0
     DADD1             PR
     D pN                             5  0
     DUSE              PR
     DLOOPS            PR
     C     *ENTRY        PLIST
     C                   PARM                    MODE
     C                   IF        MODE = 1
     C                   CALLP     USE()
     C                   ELSE
     C                   CALLP     LOOPS()
     C                   ENDIF
     C                   SETON                                        LR
      * KEEP: only reads its parameter
     PKEEP             B
     DKEEP             PI
     D pN                             5  0
     C                   EVAL      R = %CHAR(pN)
     PKEEP             E
      * ADD1: 1 added to its parameter
     PADD1             B
     DADD1             PI
     D pN                             5  0
     C                   EVAL      pN = pN + 1
     PADD1             E
      * USE: KEEP leaves S as it is, nothing goes back (7 is shown); ADD1
      * changes its copy, and the old runtime fails: it does not find S to
      * give the value back to (IBM i gives 8 back)
     PUSE              B
     DUSE              PI
     DS                S              5  0 STATIC INZ(7)
     C                   CALLP     KEEP(S)
     C     R             DSPLY
     C                   CALLP     ADD1(S)
     C                   EVAL      R = %CHAR(S)
     C     R             DSPLY
     PUSE              E
      * LOOPS: the same in a loop
     PLOOPS            B
     DLOOPS            PI
     DS                S              5  0 STATIC INZ(7)
     DK                S              5  0
     C                   FOR       K = 1 TO 3
     C                   CALLP     KEEP(S)
     C                   EVAL      R = R + %CHAR(K)
     C     R             DSPLY
     C                   ENDFOR
     C                   CALLP     ADD1(S)
     C                   EVAL      R = %CHAR(S)
     C     R             DSPLY
     PLOOPS            E
