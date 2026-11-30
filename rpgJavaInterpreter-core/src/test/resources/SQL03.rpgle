     D XCON            S             10A

     C/EXEC SQL
     C+ DECLARE C1 CURSOR FOR S1
     C/END-EXEC
     C                   EVAL      XCON = 'A'
     C/EXEC SQL
     C+ SELECT CON INTO :XCON FROM T
     C/END-EXEC
     C                   SETON                                          LR
