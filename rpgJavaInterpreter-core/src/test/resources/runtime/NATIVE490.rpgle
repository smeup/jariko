      * NATIVE490: calls NATC490, or NATC491 when MODE is above 50, two
      * programs that call themselves, with MODE (which case they run) and
      * LEV (how many calls of it are active, 0 here). Then it shows the
      * LEV it got back, when the program has not failed. Run by
      * NativeRuntimeTest.programsThatCallThemselves.
      * RPG notes: see NATIVE473.
     D MODE            S              3  0
     D LEV             S              3  0
     D PGM             S             10    INZ('NATC490')
     C     *ENTRY        PLIST
     C                   PARM                    MODE
     C                   IF        MODE > 50
     C                   EVAL      PGM = 'NATC491'
     C                   ENDIF
     C                   CALL      PGM
     C                   PARM                    MODE
     C                   PARM                    LEV
     C     LEV           DSPLY
     C                   SETON                                        LR
