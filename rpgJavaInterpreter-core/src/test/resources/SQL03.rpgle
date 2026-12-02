      * Parser and serialization test, never executed: EXEC SQL in the main
      * body, outside any subroutine. The statements must be in the AST, with
      * their text, and survive JSON and binary serialization
      * (ExecSqlStmtTest).
      * See db/SQLEMB01.rpgle for notes on reading RPG.

     D XCON            S             10A

     C/EXEC SQL
     C+ DECLARE C1 CURSOR FOR S1
     C/END-EXEC
     C                   EVAL      XCON = 'A'
     C/EXEC SQL
     C+ SELECT CON INTO :XCON FROM T
     C/END-EXEC
     C                   SETON                                          LR
