      * NATC475A: called by NATIVE475 (NativeRuntimeTest.
      * callsChangingTheCaller) with one parameter, the count of its runs:
      * it changes nothing else in its caller. It ends with RETURN (RT):
      * RUNS is kept for the next call.
      * RPG notes: see NATIVE473. *ENTRY PLIST lists the parameters the
      * program receives, by reference.
     D X               S              5  0
     D RUNS            S              5  0
     C     *ENTRY        PLIST
     C                   PARM                    X
     C                   EVAL      RUNS = RUNS + 1
     C                   EVAL      X = RUNS
     C                   RETURN
