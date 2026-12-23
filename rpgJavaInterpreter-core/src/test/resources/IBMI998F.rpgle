      * jariko #998: shorter parameters, called by IBMI998N. Mode R: reads them,
      * W: changes them.
      * RPG notes: see IBMI998M and IBMI998N. %SUBST = a part of a string.
     DMode             S              1
     DDSP              DS
     D  A                             5
     D  B                             6
     DChr              S              4
     DV                S             40    VARYING
      * W changes the parameters, I returns the length of the structure
     C     *ENTRY        PLIST
     C                   PARM                    Mode
     C                   PARM                    DSP
     C                   PARM                    Chr
     C                   IF        Mode = 'W'
     C                   EVAL      DSP = 'new'
     C                   EVAL      Chr = 'zz'
     C                   ENDIF
     C                   IF        Mode = 'I'
     C                   EVAL      V = DSP
     C                   EVAL      Chr = %CHAR(%LEN(V))
     C                   ENDIF
     C                   SETON                                        LR
