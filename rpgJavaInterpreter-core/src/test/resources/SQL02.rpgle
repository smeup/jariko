      * Parser test, never executed: EXEC SQL inside a subroutine, with a
      * PREPARE and a SELECT written on several lines. The AST must keep the
      * text of each statement (ExecSqlStmtTest).
      * See db/SQLEMB01.rpgle for notes on reading RPG.

     D SQL_DAT         DS
     D XUTX                          10A
     D XCON                          10A
     D §SQL            S            200A

     C                   EXSR      EXEC_SQL
     C                   SETON                                          LR

     C     EXEC_SQL      BEGSR
     C/EXEC SQL
     C+ DECLARE C1 CURSOR FOR S1
     C/END-EXEC
     C/EXEC SQL
     C+ PREPARE S1 FROM :§SQL
     C/END-EXEC
     C/EXEC SQL
     C+ SELECT UTE, CON
     C+   INTO :XUTX, :XCON
     C+   FROM MYTABLE WHERE UTE = 'A'
     C/END-EXEC
     C                   ENDSR
