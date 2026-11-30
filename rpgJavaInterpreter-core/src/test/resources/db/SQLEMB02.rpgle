     D MSG             S             50A
     D XCON            S             10A

     C                   EVAL      MSG = 'START'
     C/EXEC SQL
     C+ SELECT CON INTO :XCON FROM SQLEMB02T
     C/END-EXEC
     C                   EVAL      MSG = 'CODE ' + %CHAR(SQLCODE)
     C     MSG           DSPLY
     C                   SETON                                          LR
