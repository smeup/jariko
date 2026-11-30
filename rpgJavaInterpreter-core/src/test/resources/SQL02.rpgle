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
