      * NATC473D: called by NATIVE473 (NativeRuntimeTest.callsOfLiteralNames)
      * with three parameters and with one: it receives two and doubles
      * the first; the second is not read, so it may be not passed.
      * RPG notes: see NATIVE473. *ENTRY PLIST lists the parameters the
      * program receives, by reference.
     D X               S              7  0
     D Y               S             10
     C     *ENTRY        PLIST
     C                   PARM                    X
     C                   PARM                    Y
     C                   EVAL      X = X * 2
     C                   SETON                                        LR
