      * Driver of EmbeddedSqlTestBase.cursorsAreClosedAtTheEndOfTheProgramOnly
      * WithEndMod: calls SQLEMB07 (cursors closed at program end) twice, then
      * SQLEMB08 (cursors kept until the context ends) twice. Each call
      * displays the SQLCODE of its OPEN.
      * See SQLEMB01.rpgle for notes on reading RPG.

     C                   CALL      'SQLEMB07'
     C                   CALL      'SQLEMB07'
     C                   CALL      'SQLEMB08'
     C                   CALL      'SQLEMB08'
     C                   SETON                                          LR
