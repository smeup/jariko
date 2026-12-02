      * Minimal program: one SELECT INTO, then the SQLCODE is displayed. Its
      * table does not exist on purpose. Used to check the cases where the SQL
      * is not executed: flag off or no Reload configuration (SQLCODE 100, the
      * old mock behaviour) and a connection which is not JDBC (SQLCODE
      * -30080).
      * See SQLEMB01.rpgle for notes on reading RPG.

     D MSG             S             50A
     D XCON            S             10A

     C                   EVAL      MSG = 'START'
     C/EXEC SQL
     C+ SELECT CON INTO :XCON FROM SQLEMB02T
     C/END-EXEC
     C                   EVAL      MSG = 'CODE ' + %CHAR(SQLCODE)
     C     MSG           DSPLY
     C                   SETON                                          LR
