      * NATC473A: called by NATIVE473 (NativeRuntimeTest.callsOfLiteralNames)
      * with three parameters; it adds 1 to the first, puts 'CHANGED' in
      * the second and gives in the third how many times it ran. It
      * ends with RETURN (RT): its variables, the counter RUNS too, are kept
      * for the next call.
      * RPG notes: see NATIVE473. *ENTRY PLIST lists the parameters the
      * program receives, by reference.
     D X               S              7  0
     D Y               S             10
     D K               S              5  0
     D RUNS            S              5  0
     C     *ENTRY        PLIST
     C                   PARM                    X
     C                   PARM                    Y
     C                   PARM                    K
     C                   EVAL      RUNS = RUNS + 1
     C                   EVAL      X = X + 1
     C                   EVAL      Y = 'CHANGED'
     C                   EVAL      K = RUNS
     C                   RETURN
