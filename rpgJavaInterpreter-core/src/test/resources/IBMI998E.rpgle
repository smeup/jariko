      * jariko #998: a data structure parameter. Called by IBMI998M.
      * Returns what it received in Info, then changes the structure
      * RPG notes: see IBMI998M. *ENTRY PLIST = the parameters of the program.
     DDSP              DS
     D  A                             5
     D  B                             6
     DInfo             S             40
     DV                S             40    VARYING
     C     *ENTRY        PLIST
     C                   PARM                    DSP
     C                   PARM                    Info
     C                   EVAL      V = DSP
     C                   EVAL      Info = %CHAR(%LEN(V)) + ' [' + V + ']'
     C                   EVAL      DSP = 'new'
     C                   SETON                                        LR
