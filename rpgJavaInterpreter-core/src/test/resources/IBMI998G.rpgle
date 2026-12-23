      * jariko #998: an 8 bytes parameter. Mode W changes it.
      * Called by IBMI998Q. RPG notes: see IBMI998M.
     DMode             S              1
     DChr              S              8
      * W changes the 8 bytes parameter
     C     *ENTRY        PLIST
     C                   PARM                    Mode
     C                   PARM                    Chr
     C                   IF        Mode = 'W'
     C                   EVAL      Chr = 'zz'
     C                   ENDIF
     C                   SETON                                        LR
