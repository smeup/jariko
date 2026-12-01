     D MSG             S             60A
     D XV              S             10A

     C/EXEC SQL
     C+ SET OPTION CLOSQLCSR = *ENDACTGRP
     C/END-EXEC
     C/EXEC SQL
     C+ DECLARE C1 CURSOR FOR SELECT V FROM SQLEMB07T
     C/END-EXEC
     C/EXEC SQL
     C+ OPEN C1
     C/END-EXEC
     C                   EVAL      MSG = 'ENDACTGRP OPEN ' + %CHAR(SQLCODE)
     C     MSG           DSPLY
     C                   SETON                                          LR
