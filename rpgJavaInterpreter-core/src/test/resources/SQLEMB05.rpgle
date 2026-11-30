     D MSG             S             60A
     D XCON            S             10A

     C/EXEC SQL
     C+ DECLARE C1 CURSOR FOR
     C+ SELECT CON FROM SQLEMB04T ORDER BY UTE DESC
     C/END-EXEC
     C/EXEC SQL
     C+ OPEN C1
     C/END-EXEC
     C                   EVAL      MSG = 'INNEROPEN ' + %CHAR(SQLCODE)
     C     MSG           DSPLY
     C/EXEC SQL
     C+ FETCH C1 INTO :XCON
     C/END-EXEC
     C                   EVAL      MSG = 'INNER ' + %TRIM(XCON)
     C     MSG           DSPLY
     C/EXEC SQL
     C+ CLOSE C1
     C/END-EXEC
     C                   SETON                                          LR
