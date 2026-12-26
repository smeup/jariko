      * NATC493E: what an activation keeps, run by the host in
      * interpreter/ProgramActivationTest (resetAndStaticOfAProgramKept).
      * RPG notes: see NATIVE491. RESET = back to the value the variable
      * had when the program was activated; STATIC = a variable of a
      * procedure kept from one call to the next, as in Java.
     D RECEIVED        S              5
     D RESULT          S              5
     D OUT             S             40
     D COUNT           PR             3  0
     C     *ENTRY        PLIST
      * The host passes RESULT, and the program receives it in RECEIVED
     C     RECEIVED      PARM                    RESULT
     C                   PARM                    OUT
     C                   EVAL      RECEIVED = 'XX'
      * RECEIVED is again what the host passed, not blanks
     C                   RESET                   RECEIVED
     C                   EVAL      OUT = RECEIVED + ' ' + %CHAR(COUNT())
     C                   SETON                                        LR
      * COUNT: how many times it was called, from 5
     P COUNT           B
     D COUNT           PI             3  0
     D CALLS           S              3  0 INZ(5) STATIC
     C                   EVAL      CALLS = CALLS + 1
     C                   RETURN    CALLS
     P COUNT           E
