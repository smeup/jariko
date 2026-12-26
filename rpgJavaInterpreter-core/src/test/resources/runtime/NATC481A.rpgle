      * NATC481A: called by NATIVE481 and NATIVE482 (NativeRuntimeTest.
      * callsWithEveryFormOfParm, failuresOfCallsWithEveryFormOfParm). It
      * adds 1 to its first parameter and 10 to the second.
      * RPG notes: see NATIVE473. *ENTRY PLIST lists the parameters the
      * program receives, by reference; %PARMS = how many were passed.
     D X               S              7  0
     D Y               S              7  0
     C     *ENTRY        PLIST
     C                   PARM                    X
     C                   PARM                    Y
     C                   EVAL      X = X + 1
     C                   IF        %PARMS > 1
     C                   EVAL      Y = Y + 10
     C                   ENDIF
     C                   SETON                                        LR
