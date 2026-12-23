      * jariko #1016: adds 1 to each parameter. Called by IBMI1016M.
      * RPG notes: see IBMI1016M. %PARMS = number of parameters passed.
     DV                S              5  0
     DW                S              5  0
      * Adds 1 to what it receives
     C     *ENTRY        PLIST
     C                   PARM                    V
     C                   PARM                    W
     C                   EVAL      V = V + 1
     C                   IF        %PARMS > 1
     C                   EVAL      W = W + 1
     C                   ENDIF
     C                   SETON                                        LR
